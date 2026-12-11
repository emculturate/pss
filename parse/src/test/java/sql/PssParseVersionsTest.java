package sql;

import org.junit.Assert;
import org.junit.Test;

public class PssParseVersionsTest {

	@Test
	public void apiVersionMatchesMavenPropertyAndResource() {
		String expected = System.getProperty("pss.parse.api.version");
		Assert.assertNotNull(
				"pss.parse.api.version must be set by Maven Surefire (parse/pom.xml)",
				expected);
		Assert.assertEquals(expected, PssParseVersions.API_VERSION);
		Assert.assertTrue(
				"API version should look like major.minor.patch: " + PssParseVersions.API_VERSION,
				PssParseVersions.API_VERSION.matches("\\d+\\.\\d+\\.\\d+"));
	}
}