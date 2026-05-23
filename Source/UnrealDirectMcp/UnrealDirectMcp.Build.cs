using UnrealBuildTool;

public class UnrealDirectMcp : ModuleRules
{
    public UnrealDirectMcp(ReadOnlyTargetRules Target) : base(Target)
    {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;

        PublicDependencyModuleNames.AddRange(new[]
        {
            "Core",
            "CoreUObject",
            "Engine"
        });

        PrivateDependencyModuleNames.AddRange(new[]
        {
            "HTTPServer",
            "Json",
            "JsonUtilities",
            "AIModule",
            "AssetTools",
            "AssetRegistry",
            "BlueprintGraph",
            "EngineSettings",
            "Foliage",
            "Landscape",
            "LevelSequence",
            "MovieScene",
            "MovieSceneTracks",
            "NavigationSystem",
            "Slate",
            "SlateCore",
            "UMG",
            "UMGEditor",
            "UnrealEd",
            "Niagara",
            "NiagaraEditor",
            "IKRig",
            "PoseSearch",
            "Projects",
            "GameplayAbilities",
            "GameplayTasks",
            "AnimGraph",
            "BehaviorTreeEditor",
            "HTTP"
        });
    }
}
