// Views rendered into docs/design/generated/ for the Design document.
// Per SysML2Tools syntax, 'expose' is only valid inside a named 'view' usage
// (not a 'view def' definition), and it - not 'render' - is what scopes the
// rendered diagram content.
package TestResultsDesignViews {
    private import StandardViewDefinitions::*;
    private import TestResultsLibrary::*;

    view SoftwareStructureView : InterconnectionView {
        expose TestResultsLibrary::TestResultsLibrarySystem;
    }

    view TestResultsLibraryView {
        expose TestResultsLibrarySystem;
    }

    view IOView {
        expose IOSubsystem;
    }

    view ToolchainView : InterconnectionView {
        expose OtsTools::Toolchain;
        filter not (@SysML::Documentation);
    }
}