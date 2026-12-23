import "./main.tsp";
import "@azure-tools/typespec-client-generator-core";

using Azure.ClientGenerator.Core;
using Microsoft.Migrate;

// Shared service enum names otherwise become ambiguous public C# names when
// multiple management namespaces are imported; keep their wire values unchanged.
@@clientName(
  AssessmentSizingCriterion,
  "HeterogeneousAssessmentSizingCriterion",
  "csharp"
);
@@clientName(AssessmentStatus, "HeterogeneousAssessmentStatus", "csharp");
@@clientName(MigrationType, "HeterogeneousAssessmentMigrationType", "csharp");
@@clientName(
  MigrationPlatform,
  "HeterogeneousAssessmentMigrationPlatform",
  "csharp"
);
@@clientName(SummaryType, "HeterogeneousAssessmentSummaryType", "csharp");
@@clientName(
  ProvisioningState,
  "HeterogeneousAssessmentProvisioningState",
  "csharp"
);
@@clientName(
  CloudSuitabilityCommon,
  "HeterogeneousAssessmentReadiness",
  "csharp"
);

// Each service model is one migration path, not a collection; the default
// plural schema name would make the generated list read like a list of lists.
@@clientName(
  MigrationTypeSummaries,
  "HeterogeneousAssessmentMigrationPathSummary",
  "csharp"
);

// Match the sibling Migrate SDK's readiness-count terminology without renaming
// the service's readinessSummary JSON members.
@@clientName(
  HeterogeneousAssessmentSummaryProperties.readinessSummary,
  "readinessCounts",
  "csharp"
);
@@clientName(
  MigrationTypeSummaries.readinessSummary,
  "readinessCounts",
  "csharp"
);

// The service acronym spelling would otherwise leak into public C# identifiers,
// unlike the sibling SDK's Pascal-cased members; serialization keeps IaaS/PaaS/SaaS.
@@clientName(MigrationPlatform.IaaS, "Iaas", "csharp");
@@clientName(MigrationPlatform.PaaS, "Paas", "csharp");
@@clientName(MigrationPlatform.SaaS, "Saas", "csharp");

// These service descriptions were copied from different models. Replace only
// C# SDK documentation rather than propagating misleading assessment/cost text.
@@clientDoc(
  MigrationTypeSummaries,
  "Readiness counts for a migration type and target platform.",
  DocumentationMode.replace,
  "csharp"
);
@@clientDoc(
  SavingComponent,
  "A component of the savings estimated for a migration.",
  DocumentationMode.replace,
  "csharp"
);

// The schema uses a singular JSON member for a collection; pluralize only the
// C# property and factory argument so the generated API reflects its cardinality.
@@clientName(
  HeterogeneousAssessmentSummaryProperties.savingComponent,
  "savingComponents",
  "csharp"
);

// These strings represent ARM identifiers in the service contract. Without the
// alternate type, C# callers lose ResourceIdentifier parsing and composition.
@@alternateType(
  HeterogeneousAssessmentProperties.assessmentArmIds,
  Azure.Core.armResourceIdentifier[],
  "csharp"
);

// The service represents an Azure region as a string. Preserve optionality while
// exposing the standard AzureLocation value type instead of an untyped C# string.
@@alternateType(
  HeterogeneousAssessmentProperties.azureLocation,
  Azure.Core.azureLocation,
  "csharp"
);
