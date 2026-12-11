package sql;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

/**
 * Public API version string for parser outputs and RMCP metadata.
 * Value is injected at build time from {@code pss.parse.api.version} in the root
 * {@code pom.xml} into {@code META-INF/pss-parse-api.version}.
 */
public final class PssParseVersions {

	private static final String RESOURCE_PATH = "META-INF/pss-parse-api.version";

	public static final String API_VERSION = loadApiVersion();

	private PssParseVersions() {
	}

	private static String loadApiVersion() {
		ClassLoader loader = PssParseVersions.class.getClassLoader();
		if (loader == null) {
			throw new ExceptionInInitializerError("No class loader for " + PssParseVersions.class.getName());
		}
		try (InputStream in = loader.getResourceAsStream(RESOURCE_PATH)) {
			if (in == null) {
				throw new ExceptionInInitializerError("Missing classpath resource: " + RESOURCE_PATH);
			}
			String version = new String(in.readAllBytes(), StandardCharsets.UTF_8).trim();
			if (version.isEmpty()) {
				throw new ExceptionInInitializerError(RESOURCE_PATH + " is empty");
			}
			if (version.contains("${")) {
				throw new ExceptionInInitializerError(
						RESOURCE_PATH + " was not filtered at build time (unresolved Maven property)");
			}
			return version;
		} catch (IOException e) {
			throw new ExceptionInInitializerError(e);
		}
	}
}