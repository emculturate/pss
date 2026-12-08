package sql.walker;

import org.junit.Assert;
import org.junit.Test;

import access.SqlParserAccess;
import sql.SQLSelectParserParser;

public class SqlEventWalkerQuotedDatetimePartTests extends AbstractSqlParseEventWalkerTest {

	@Test
	public void quotedDdAcrossDiffFamilyHasFullOutputsAndNoPhysicalArtifact() {
		final String query = "select datediff(\"dd\", a.created_at, a.updated_at) as d1, timediff(\"dd\", a.created_at, a.updated_at) as d2, timestampdiff(\"dd\", a.created_at, a.updated_at) as d3 from events a";
		final SQLSelectParserParser parser = parse(query);
		SqlParseEventWalker extractor = runParsertest(query, parser);
		assertNoWalkerDiagnostics(extractor);

		Assert.assertEquals("AST is wrong", "{SQL={select={1={alias=d1, datetime_function={function_name=datediff, level={canonical=DAY, text=dd, form=QUOTED_IDENTIFIER}, left={column={name=created_at, table_ref=a}}, right={column={name=updated_at, table_ref=a}}}}, 2={alias=d2, datetime_function={function_name=timediff, level={canonical=DAY, text=dd, form=QUOTED_IDENTIFIER}, left={column={name=created_at, table_ref=a}}, right={column={name=updated_at, table_ref=a}}}}, 3={alias=d3, datetime_function={function_name=timestampdiff, level={canonical=DAY, text=dd, form=QUOTED_IDENTIFIER}, left={column={name=created_at, table_ref=a}}, right={column={name=updated_at, table_ref=a}}}}}, from={table={alias=a, table=events}}}}", extractor.getAsTree().toString());
		Assert.assertEquals("Interface is wrong", "[d1, d2, d3]", extractor.getInterface().toString());
		Assert.assertEquals("Substitution List is wrong", "{}", extractor.getSubstitutionsMap().toString());
		Assert.assertEquals("Table Dictionary is wrong", "{events={updated_at=[[@9,36:36='a',<459>,1:36], [@24,86:86='a',<459>,1:86], [@39,141:141='a',<459>,1:141]], created_at=[[@5,22:22='a',<459>,1:22], [@20,72:72='a',<459>,1:72], [@35,127:127='a',<459>,1:127]]}}", extractor.getTableColumnDictionaryMap().toString());
		Assert.assertEquals("Query Column Dictionary is wrong", "{query0={d1=[[@14,53:54='d1',<459>,1:53]], d2=[[@29,103:104='d2',<459>,1:103]], d3=[[@44,158:159='d3',<459>,1:158]]}}", extractor.getQueryColumnDictionaryMap().toString());
		Assert.assertEquals("Symbol Table is wrong", "{def_query0={query_dictionary={d1=[[@14,53:54='d1',<459>,1:53]], d2=[[@29,103:104='d2',<459>,1:103]], d3=[[@44,158:159='d3',<459>,1:158]]}, table_dictionary={events={updated_at=[[@9,36:36='a',<459>,1:36], [@24,86:86='a',<459>,1:86], [@39,141:141='a',<459>,1:141]], created_at=[[@5,22:22='a',<459>,1:22], [@20,72:72='a',<459>,1:72], [@35,127:127='a',<459>,1:127]]}}, interface={d1=[{name=created_at, table_ref=a}, {name=updated_at, table_ref=a}], d2=[{name=created_at, table_ref=a}, {name=updated_at, table_ref=a}], d3=[{name=created_at, table_ref=a}, {name=updated_at, table_ref=a}]}, table_alias={a=events}}}", extractor.getSymbolTable().toString());
		Assert.assertFalse(extractor.getTableColumnDictionaryMap().toString().contains("\"dd\""));
		Assert.assertFalse(extractor.getSymbolTable().toString().contains("\"dd\""));
	}

	@Test
	public void quotedPartsAcrossOtherDatetimeFamiliesRetainTheirAuthoredForm() {
		final String query = "select dateadd(\"dd\", 1, a.ts) as a1, date_trunc(\"dd\", a.ts) as t1, date_part(\"dd\", a.ts) as p1, time_slice(a.ts, 1, \"dd\") as s1, last_day(a.ts, \"month\") as l1 from events a";
		final SQLSelectParserParser parser = parse(query);
		SqlParseEventWalker extractor = runParsertest(query, parser);
		assertNoWalkerDiagnostics(extractor);

		Assert.assertEquals("AST is wrong", "{SQL={select={1={alias=a1, datetime_function={function_name=dateadd, level={canonical=DAY, text=dd, form=QUOTED_IDENTIFIER}, increment={literal=1}, value={column={name=ts, table_ref=a}}}}, 2={alias=t1, datetime_function={function_name=date_trunc, level={canonical=DAY, text=dd, form=QUOTED_IDENTIFIER}, value={column={name=ts, table_ref=a}}}}, 3={alias=p1, datetime_function={function_name=date_part, part_form=QUOTED_IDENTIFIER, part=dd, source={column={name=ts, table_ref=a}}}}, 4={alias=s1, datetime_function={function_name=time_slice, value={column={name=ts, table_ref=a}}, slice_length={literal=1}, level={canonical=DAY, text=dd, form=QUOTED_IDENTIFIER}}}, 5={alias=l1, datetime_function={function_name=last_day, value={column={name=ts, table_ref=a}}, level={canonical=MONTH, text=month, form=QUOTED_IDENTIFIER}}}}, from={table={alias=a, table=events}}}}", extractor.getAsTree().toString());
		Assert.assertFalse(extractor.getTableColumnDictionaryMap().toString().contains("\"dd\""));
	}

	@Test
	public void quotedUnknownPartReportsExactFatalAtQuotedToken() {
		String query = "select datediff(\"notapart\", a.created_at, a.updated_at) as delta from events a";
		SqlParserAccess parser = new SqlParserAccess(false, false, false);
		parser.executeTheParse(query, "SQL");

		Assert.assertEquals(0, parser.getParser().getNumberOfSyntaxErrors());
		assertFatalDiagnosticAtPositionWithFullMessage(
				parser.getSnippet(),
				"INVALID_DATETIME_PART",
				"Invalid date/time part \"notapart\" for DATEDIFF at (l:1 c:16).",
				"\"notapart\"",
				1,
				16);
		Assert.assertTrue(parser.getSnippet().getSqlAbstractTree().toString()
				.contains("level={canonical=NOTAPART, text=notapart, form=QUOTED_IDENTIFIER}"));
	}

	@Test
	public void schemaQualifiedSameNameFunctionRemainsGeneric() {
		final String query = "select custom.datediff(\"dd\", a.created_at, a.updated_at) as delta from events a";
		final SQLSelectParserParser parser = parse(query);
		SqlParseEventWalker extractor = runParsertest(query, parser);

		Assert.assertEquals("AST is wrong", "{SQL={select={1={function={schema=custom, parameters={1={column={name=\"dd\", table_ref=null}}, 2={column={name=created_at, table_ref=a}}, 3={column={name=updated_at, table_ref=a}}}, function_name=datediff}, alias=delta}}, from={table={alias=a, table=events}}}}", extractor.getAsTree().toString());
		Assert.assertFalse(extractor.getAsTree().toString().contains("datetime_function"));
	}

	@Test
	public void embeddedDoubleQuotePartIsRejectedByTheGrammar() {
		String query = "select datediff(\"d\"\"d\", a.created_at, a.updated_at) from events a";
		SqlParserAccess parser = new SqlParserAccess(false, false, false);
		parser.executeTheParse(query, "SQL");
		assertFatalDiagnosticAtPositionWithFullMessage(
				parser.getSnippet(),
				"REPORT_ERROR",
				"Line 1:19 - unexpected input: '\"d\"' in rule value_expression: " + query,
				"\"d\"",
				1,
				19);
	}
}
