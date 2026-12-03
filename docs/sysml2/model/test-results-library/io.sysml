package TestResultsLibrary_IOSubsystem {
    private import SoftwareItemMetadata::*;
    public import TestResultsLibrary_Serializer::*;
    public import TestResultsLibrary_SerializerHelpers::*;
    public import TestResultsLibrary_TrxSerializer::*;
    public import TestResultsLibrary_JUnitSerializer::*;

    part def IOSubsystem {
        doc /* Translates between the in-memory model and XML result formats. */

        metadata info : SoftwareInfo {
            testFiles = ("test/DemaConsulting.TestResults.Tests/IO/IOTests.cs");
            designFiles = ("docs/design/test-results-library/io.md");
            verificationFiles = ("docs/verification/test-results-library/io.md");
            requirementFiles = ("docs/reqstream/test-results-library/io.yaml");
        }

        part serializer : Serializer;
        part serializerHelpers : SerializerHelpers;
        part trxSerializer : TrxSerializer;
        part junitSerializer : JUnitSerializer;
    }
}
