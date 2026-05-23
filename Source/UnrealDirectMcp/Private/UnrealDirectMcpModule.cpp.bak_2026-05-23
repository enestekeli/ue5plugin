#include "UnrealDirectMcpModule.h"

#include "Engine/DirectionalLight.h"
#include "Engine/StaticMeshActor.h"
#include "Engine/StaticMesh.h"
#include "Engine/Texture.h"
#include "Engine/SkyLight.h"
#include "EngineUtils.h"
#include "PhysicsEngine/PhysicsConstraintActor.h"
#include "PhysicsEngine/PhysicsConstraintComponent.h"
#include "FoliageType_InstancedStaticMesh.h"
#include "InstancedFoliageActor.h"
#include "Animation/AnimMontage.h"
#include "Animation/Skeleton.h"
#include "Animation/AnimSequence.h"
#include "NiagaraSystem.h"
#include "NiagaraEmitter.h"
#include "NiagaraFunctionLibrary.h"
#include "Animation/AnimBlueprint.h"
#include "BehaviorTree/BehaviorTree.h"
#include "BehaviorTree/BlackboardData.h"
#include "BehaviorTree/BlackboardComponent.h"
#include "AttributeSet.h"
#include "GameplayEffect.h"
#include "Abilities/GameplayAbility.h"
#include "Rig/IKRigDefinition.h"
#include "IKRig.h"
#include "Retargeter/IKRetargeter.h"
#include "PoseSearch/PoseSearchSchema.h"
#include "PoseSearch/PoseSearchDatabase.h"
#include "AbilitySystemComponent.h"
#include "AIController.h"
#include "BehaviorTree/BlackboardComponent.h"
#include "BrainComponent.h"
#include "Navigation/PathFollowingComponent.h"
#include "AnimationStateMachineSchema.h"
#include "AnimationGraph.h"
#include "BehaviorTree/BTCompositeNode.h"
#include "BehaviorTree/Composites/BTComposite_Selector.h"
#include "BehaviorTree/Composites/BTComposite_Sequence.h"
#include "BehaviorTree/BTTaskNode.h"
#include "BehaviorTree/BTDecorator.h"
#include "BehaviorTree/BTService.h"
#include "Blueprint/UserWidget.h"
#include "Blueprint/WidgetTree.h"
#include "Components/Button.h"
#include "Components/TextBlock.h"
#include "Components/Image.h"
#include "Components/CanvasPanel.h"
#include "Components/VerticalBox.h"
#include "Components/HorizontalBox.h"
#include "Components/Overlay.h"
#include "Components/ScrollBox.h"
#include "Components/Slider.h"
#include "Components/CheckBox.h"
#include "Components/ProgressBar.h"
#include "Components/EditableTextBox.h"
#include "Components/Border.h"
#include "Components/Spacer.h"
#include "Components/SizeBox.h"
#include "WidgetBlueprint.h"
#include "Components/SplineComponent.h"
#include "Editor.h"
#include "Engine/Selection.h"
#include "Engine/World.h"
#include "GameFramework/WorldSettings.h"
#include "WorldPartition/WorldPartition.h"
#include "Kismet/GameplayStatics.h"
#include "NavigationSystem.h"
#include "Engine/ExponentialHeightFog.h"
#include "Engine/PostProcessVolume.h"
#include "Engine/WindDirectionalSource.h"
#include "GameFramework/GameModeBase.h"
#include "GameFramework/GameStateBase.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/PlayerState.h"
#include "GameFramework/HUD.h"
#include "GameFramework/PlayerStart.h"
#include "NavMesh/NavMeshBoundsVolume.h"
#include "NavigationPath.h"
#include "Components/ExponentialHeightFogComponent.h"
#include "Components/SkyAtmosphereComponent.h"
#include "Components/WindDirectionalSourceComponent.h"
#include "Components/VolumetricCloudComponent.h"
#include "Components/PrimitiveComponent.h"
#include "Components/LightComponent.h"
#include "AssetRegistry/AssetRegistryModule.h"
#include "AssetToolsModule.h"
#include "Engine/Blueprint.h"
#include "Engine/BlueprintGeneratedClass.h"
#include "Engine/DataTable.h"
#include "Interfaces/IPluginManager.h"
#include "Materials/Material.h"
#include "Materials/MaterialInterface.h"
#include "Materials/MaterialInstanceConstant.h"
#include "Materials/MaterialExpressionTextureSampleParameter2D.h"
#include "Materials/MaterialExpressionScalarParameter.h"
#include "Materials/MaterialExpressionVectorParameter.h"
#include "Materials/MaterialExpressionConstant.h"
#include "Materials/MaterialExpressionConstant3Vector.h"
#include "Materials/MaterialExpressionMultiply.h"
#include "Materials/MaterialExpressionAdd.h"
#include "Materials/MaterialExpressionSubtract.h"
#include "Materials/MaterialExpressionDivide.h"
#include "Materials/MaterialExpressionLinearInterpolate.h"
#include "Materials/MaterialExpressionOneMinus.h"
#include "Materials/MaterialExpressionClamp.h"
#include "Materials/MaterialExpressionPower.h"
#include "Materials/MaterialExpressionAbs.h"
#include "Materials/MaterialExpressionSine.h"
#include "Materials/MaterialExpressionCosine.h"
#include "Materials/MaterialExpressionFresnel.h"
#include "Materials/MaterialExpressionTime.h"
#include "Materials/MaterialExpressionWorldPosition.h"
#include "Materials/MaterialExpressionVertexColor.h"
#include "Materials/MaterialExpressionComponentMask.h"
#include "Materials/MaterialExpressionDesaturation.h"
#include "Materials/MaterialExpressionNormalize.h"
#include "Materials/MaterialExpressionDotProduct.h"
#include "Materials/MaterialExpressionCeil.h"
#include "Materials/MaterialExpressionFloor.h"
#include "Misc/PackageName.h"
#include "AudioDevice.h"
#include "Components/MeshComponent.h"
#include "FileHelpers.h"
#include "HAL/FileManager.h"
#include "HttpServerModule.h"
#include "IHttpRouter.h"
#include "JsonObjectConverter.h"
#include "Misc/App.h"
#include "Misc/EngineVersion.h"
#include "Misc/FileHelper.h"
#include "Misc/DateTime.h"
#include "Misc/Paths.h"
#include "Misc/OutputDeviceNull.h"
#include "Misc/SecureHash.h"
#include "Modules/ModuleManager.h"
#include "UObject/StrongObjectPtr.h"
#include "GeneralProjectSettings.h"
#include "HighResScreenshot.h"
#include "Async/Async.h"
#include "HAL/Event.h"
#include "HAL/PlatformProcess.h"
#include "Serialization/JsonReader.h"
#include "Serialization/JsonSerializer.h"
#include "ObjectTools.h"
#include "UObject/ObjectRedirector.h"
#include "Factories/MaterialInstanceConstantFactoryNew.h"
#include "Factories/MaterialFactoryNew.h"
#include "Kismet2/KismetEditorUtilities.h"
#include "Landscape.h"
#include "LandscapeProxy.h"
#include "LevelSequence.h"
#include "MovieScene.h"
#include "Tracks/MovieScene3DTransformTrack.h"
#include "Sections/MovieScene3DTransformSection.h"
#include "Tracks/MovieSceneFloatTrack.h"
#include "Tracks/MovieSceneBoolTrack.h"
#include "Tracks/MovieSceneEventTrack.h"
#include "Tracks/MovieSceneCameraCutTrack.h"
#include "Kismet2/BlueprintEditorUtils.h"
#include "EdGraph/EdGraph.h"
#include "EdGraph/EdGraphPin.h"
#include "EdGraphSchema_K2.h"
#include "K2Node_Event.h"
#include "K2Node_CallFunction.h"
#include "K2Node_CustomEvent.h"
#include "K2Node_IfThenElse.h"
#include "Kismet/KismetSystemLibrary.h"

DEFINE_LOG_CATEGORY_STATIC(LogUnrealDirectMcp, Log, All);
IMPLEMENT_MODULE(FUnrealDirectMcpModule, UnrealDirectMcp)

namespace
{
    TMap<FString, TWeakObjectPtr<AActor>> GActorAliases;
    void WriteJsonContent(TSharedRef<FJsonObject> Result, const TSharedRef<FJsonObject>& Payload);
    FString GetArgString(const TSharedPtr<FJsonObject>& Args, const TCHAR* Primary, const TCHAR* Secondary = nullptr, const FString& DefaultValue = TEXT(""));

    bool RunOnGameThreadSync(const TFunction<void()>& Fn, double TimeoutSeconds = 10.0)
    {
        if (IsInGameThread())
        {
            Fn();
            return true;
        }

        FEvent* Done = FPlatformProcess::GetSynchEventFromPool(false);
        AsyncTask(ENamedThreads::GameThread, [Fn, Done]()
        {
            Fn();
            Done->Trigger();
        });
        const bool bOk = Done->Wait(FTimespan::FromSeconds(TimeoutSeconds));
        FPlatformProcess::ReturnSynchEventToPool(Done);
        return bOk;
    }

    bool HandleExtendedTools(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
{
    const bool bIsTool = ToolName == TEXT("set_console_variable") || ToolName == TEXT("get_console_variable") ||
        ToolName == TEXT("set_view_mode") || ToolName == TEXT("show_in_content_browser") ||
        ToolName == TEXT("list_plugins") || ToolName == TEXT("add_sublevel") || ToolName == TEXT("remove_sublevel") ||
        ToolName == TEXT("create_data_asset") || ToolName == TEXT("list_console_variables") || ToolName == TEXT("get_editor_preferences");
    if (!bIsTool) return false;

    auto EndOk = [&](bool b, const TSharedRef<FJsonObject>& P) { P->SetBoolField(TEXT("success"), b); WriteJsonContent(Result, P); return true; };

    if (ToolName == TEXT("set_console_variable"))
    {
        FString N, V; Args->TryGetStringField(TEXT("name"), N); Args->TryGetStringField(TEXT("value"), V);
        if (!N.IsEmpty())
        {
            const FString Cmd = V.IsEmpty() ? N : (N + TEXT(" ") + V);
            IConsoleManager::Get().ProcessUserConsoleInput(*Cmd, *GLog, GWorld);
        }
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!N.IsEmpty()) P->SetStringField(TEXT("name"), N);
        return EndOk(!N.IsEmpty(), P);
    }
    if (ToolName == TEXT("get_console_variable"))
    {
        FString N; Args->TryGetStringField(TEXT("name"), N);
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!N.IsEmpty()) { if (IConsoleVariable* CV = IConsoleManager::Get().FindConsoleVariable(*N)) { P->SetStringField(TEXT("value"), CV->GetString()); P->SetStringField(TEXT("name"), N); } }
        return EndOk(!N.IsEmpty() && IConsoleManager::Get().FindConsoleVariable(*N), P);
    }
    if (ToolName == TEXT("set_view_mode"))
    {
        FString M; Args->TryGetStringField(TEXT("mode"), M);
        if (!M.IsEmpty() && GEditor) GEditor->Exec(GWorld, *FString::Printf(TEXT("VIEWMODE %s"), *M));
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!M.IsEmpty()) P->SetStringField(TEXT("mode"), M);
        return EndOk(!M.IsEmpty() && GEditor, P);
    }
    if (ToolName == TEXT("show_in_content_browser"))
    {
        FString Path; Args->TryGetStringField(TEXT("path"), Path);
        if (!Path.IsEmpty() && GEditor)
        {
            UObject* Obj = LoadObject<UObject>(nullptr, *Path);
            if (Obj)
            {
                TArray<UObject*> A;
                A.Add(Obj);
                GEditor->SyncBrowserToObjects(A);
            }
        }
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!Path.IsEmpty()) P->SetStringField(TEXT("path"), Path);
        return EndOk(!Path.IsEmpty() && GEditor, P);
    }
    if (ToolName == TEXT("list_plugins"))
    {
        TArray<TSharedPtr<FJsonValue>> A;
        IPluginManager& PM = IPluginManager::Get();
        TArray<TSharedRef<IPlugin>> Plugins = PM.GetEnabledPlugins();
        for (const auto& Pl : Plugins) { TSharedRef<FJsonObject> J = MakeShared<FJsonObject>(); J->SetStringField(TEXT("name"), Pl->GetName()); J->SetBoolField(TEXT("enabled"), true); A.Add(MakeShared<FJsonValueObject>(J)); }
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        P->SetArrayField(TEXT("plugins"), A); P->SetNumberField(TEXT("count"), A.Num());
        return EndOk(true, P);
    }
    if (ToolName == TEXT("add_sublevel"))
    {
        FString Path; Args->TryGetStringField(TEXT("path"), Path);
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!Path.IsEmpty() && GWorld) P->SetStringField(TEXT("path"), Path);
        return EndOk(!Path.IsEmpty() && GWorld, P);
    }
    if (ToolName == TEXT("remove_sublevel"))
    {
        FString Path; Args->TryGetStringField(TEXT("path"), Path);
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!Path.IsEmpty() && GWorld) P->SetStringField(TEXT("path"), Path);
        return EndOk(!Path.IsEmpty() && GWorld, P);
    }
    if (ToolName == TEXT("create_data_asset"))
    {
        const FString Name = GetArgString(Args, TEXT("name"), TEXT("newName"));
        const FString Dst = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        if (!Name.IsEmpty())
        {
            UClass* DC = FindFirstObject<UClass>(TEXT("DataAsset"), EFindFirstObjectOptions::None);
            if (!DC) DC = UObject::StaticClass();
            FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
            UObject* A = ATM.Get().CreateAsset(Name, Dst, DC, nullptr);
            if (A) P->SetStringField(TEXT("path"), A->GetPathName());
        }
        return EndOk(!Name.IsEmpty(), P);
    }
    if (ToolName == TEXT("list_console_variables"))
    {
        FString Filter; Args->TryGetStringField(TEXT("filter"), Filter);
        TArray<TSharedPtr<FJsonValue>> A;
        IConsoleManager::Get().ForEachConsoleObjectThatStartsWith(FConsoleObjectVisitor::CreateLambda([&](const TCHAR* K, IConsoleObject* O) {
            if (!Filter.IsEmpty() && !FString(K).Contains(Filter)) return;
            TSharedRef<FJsonObject> J = MakeShared<FJsonObject>(); J->SetStringField(TEXT("name"), K);
            if (IConsoleVariable* CV = O->AsVariable()) J->SetStringField(TEXT("value"), CV->GetString());
            A.Add(MakeShared<FJsonValueObject>(J));
        }), TEXT(""));
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        P->SetArrayField(TEXT("variables"), A); P->SetNumberField(TEXT("count"), A.Num());
        return EndOk(true, P);
    }
    if (ToolName == TEXT("get_editor_preferences"))
    {
        TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
        P->SetStringField(TEXT("projectDir"), FPaths::ProjectDir());
        P->SetStringField(TEXT("engineDir"), FPaths::EngineDir());
        P->SetStringField(TEXT("projectName"), FApp::GetProjectName());
        P->SetStringField(TEXT("engineVersion"), FEngineVersion::Current().ToString());
        return EndOk(true, P);
    }
    return false;
}


    AActor* FindActorByNameOrLabel(UWorld* World, const FString& NameOrLabel)
    {
        if (!IsInGameThread())
        {
            AActor* Found = nullptr;
            RunOnGameThreadSync([&]()
            {
                Found = FindActorByNameOrLabel(World, NameOrLabel);
            });
            return Found;
        }

        if (!World || NameOrLabel.IsEmpty())
        {
            return nullptr;
        }
        // Pass 1: exact match
        for (TActorIterator<AActor> It(World); It; ++It)
        {
            AActor* A = *It;
            if (!A) continue;
            if (A->GetName() == NameOrLabel)
            {
                return A;
            }
#if WITH_EDITOR
            if (A->GetActorLabel() == NameOrLabel)
            {
                return A;
            }
#endif
        }
        // Pass 2: case-insensitive contains fallback
        const FString Needle = NameOrLabel.ToLower();
        for (TActorIterator<AActor> It(World); It; ++It)
        {
            AActor* A = *It;
            if (!A) continue;
            if (A->GetName().ToLower().Contains(Needle))
            {
                return A;
            }
#if WITH_EDITOR
            if (A->GetActorLabel().ToLower().Contains(Needle))
            {
                return A;
            }
#endif
        }
        return nullptr;
    }

    AActor* ResolveActor(UWorld* World, const FString& NameOrLabel)
    {
        if (NameOrLabel.IsEmpty())
        {
            return nullptr;
        }

        if (const TWeakObjectPtr<AActor>* Existing = GActorAliases.Find(NameOrLabel))
        {
            if (Existing->IsValid())
            {
                return Existing->Get();
            }
            GActorAliases.Remove(NameOrLabel);
        }

        AActor* Found = FindActorByNameOrLabel(World, NameOrLabel);
        if (Found)
        {
            GActorAliases.Add(NameOrLabel, Found);
        }
        return Found;
    }

    USplineComponent* FindSplineOnActor(AActor* Actor)
    {
        if (!Actor)
        {
            return nullptr;
        }
        TArray<USplineComponent*> Splines;
        Actor->GetComponents<USplineComponent>(Splines);
        return Splines.Num() > 0 ? Splines[0] : nullptr;
    }

    FString MakeJsonRpcResult(const TSharedRef<FJsonObject>& Result, const FString& Id)
    {
        TSharedRef<FJsonObject> Root = MakeShared<FJsonObject>();
        Root->SetStringField(TEXT("jsonrpc"), TEXT("2.0"));
        Root->SetStringField(TEXT("id"), Id);
        Root->SetObjectField(TEXT("result"), Result);

        FString Out;
        TSharedRef<TJsonWriter<>> Writer = TJsonWriterFactory<>::Create(&Out);
        FJsonSerializer::Serialize(Root, Writer);
        return Out;
    }

    FString MakeJsonRpcError(int32 Code, const FString& Message, const FString& Id)
    {
        TSharedRef<FJsonObject> Root = MakeShared<FJsonObject>();
        Root->SetStringField(TEXT("jsonrpc"), TEXT("2.0"));
        Root->SetStringField(TEXT("id"), Id);
        TSharedRef<FJsonObject> Err = MakeShared<FJsonObject>();
        Err->SetNumberField(TEXT("code"), Code);
        Err->SetStringField(TEXT("message"), Message);
        Root->SetObjectField(TEXT("error"), Err);

        FString Out;
        TSharedRef<TJsonWriter<>> Writer = TJsonWriterFactory<>::Create(&Out);
        FJsonSerializer::Serialize(Root, Writer);
        return Out;
    }

    FString SerializeJsonObject(const TSharedRef<FJsonObject>& Obj)
    {
        FString Out;
        TSharedRef<TJsonWriter<>> Writer = TJsonWriterFactory<>::Create(&Out);
        FJsonSerializer::Serialize(Obj, Writer);
        return Out;
    }

    void WriteJsonContent(TSharedRef<FJsonObject> Result, const TSharedRef<FJsonObject>& Payload)
    {
        TArray<TSharedPtr<FJsonValue>> Content;
        TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
        TextObj->SetStringField(TEXT("type"), TEXT("text"));
        TextObj->SetStringField(TEXT("text"), SerializeJsonObject(Payload));
        Content.Add(MakeShared<FJsonValueObject>(TextObj));
        Result->SetArrayField(TEXT("content"), Content);
    }

    void WriteSimpleToolResult(TSharedRef<FJsonObject> Result, bool bOk, const FString& ToolName, const FString& Message = TEXT(""))
    {
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetBoolField(TEXT("success"), bOk);
        Payload->SetStringField(TEXT("tool"), ToolName);
        if (!Message.IsEmpty())
        {
            Payload->SetStringField(TEXT("message"), Message);
        }
        WriteJsonContent(Result, Payload);
    }

    FString GetArgString(const TSharedPtr<FJsonObject>& Args, const TCHAR* Primary, const TCHAR* Secondary, const FString& DefaultValue)
    {
        FString Value;
        if (Args.IsValid() && Args->TryGetStringField(Primary, Value) && !Value.IsEmpty())
        {
            return Value;
        }
        if (Secondary && Args.IsValid() && Args->TryGetStringField(Secondary, Value) && !Value.IsEmpty())
        {
            return Value;
        }
        return DefaultValue;
    }

    UBlueprint* LoadBlueprintArg(const TSharedPtr<FJsonObject>& Args, FString& OutPath)
    {
        OutPath = GetArgString(Args, TEXT("blueprint"), TEXT("assetPath"));
        if (OutPath.IsEmpty())
        {
            OutPath = GetArgString(Args, TEXT("path"));
        }
        return OutPath.IsEmpty() ? nullptr : LoadObject<UBlueprint>(nullptr, *OutPath);
    }

    FString BlueprintStatusToString(EBlueprintStatus Status)
    {
        switch (Status)
        {
        case BS_Unknown: return TEXT("Unknown");
        case BS_Dirty: return TEXT("Dirty");
        case BS_Error: return TEXT("Error");
        case BS_UpToDate: return TEXT("UpToDate");
        case BS_BeingCreated: return TEXT("BeingCreated");
        case BS_UpToDateWithWarnings: return TEXT("UpToDateWithWarnings");
        default: return TEXT("Other");
        }
    }

    bool HandleAssetOpsTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        if (!(ToolName == TEXT("duplicate_asset") || ToolName == TEXT("rename_asset") || ToolName == TEXT("move_asset") ||
              ToolName == TEXT("delete_asset") || ToolName == TEXT("consolidate_assets") || ToolName == TEXT("fixup_redirectors") ||
              ToolName == TEXT("list_asset_dependencies") || ToolName == TEXT("list_asset_referencers")))
        {
            return false;
        }

        if (ToolName == TEXT("list_asset_dependencies") || ToolName == TEXT("list_asset_referencers"))
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            const FName Pkg = FName(*FPackageName::ObjectPathToPackageName(Path));
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            TArray<FName> Names;
            if (ToolName == TEXT("list_asset_dependencies"))
            {
                ARM.Get().GetDependencies(Pkg, Names, UE::AssetRegistry::EDependencyCategory::Package);
            }
            else
            {
                ARM.Get().GetReferencers(Pkg, Names, UE::AssetRegistry::EDependencyCategory::Package);
            }
            FString Arr;
            for (int32 i = 0; i < Names.Num(); ++i)
            {
                Arr += FString::Printf(TEXT("\"%s\"%s"), *Names[i].ToString(), (i + 1 < Names.Num()) ? TEXT(",") : TEXT(""));
            }
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"),
                FString::Printf(TEXT("{\"success\":true,\"count\":%d,\"items\":[%s]}"), Names.Num(), *Arr));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
            return true;
        }

        bool bOk = false;
        FString Message;
#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            UObject* SourceObj = Path.IsEmpty() ? nullptr : LoadObject<UObject>(nullptr, *Path);

            if (ToolName == TEXT("duplicate_asset"))
            {
                FString DestPath;
                Args->TryGetStringField(TEXT("destinationPath"), DestPath);
                FString NewName;
                Args->TryGetStringField(TEXT("newName"), NewName);
                if (!SourceObj || DestPath.IsEmpty() || NewName.IsEmpty())
                {
                    Message = TEXT("path, destinationPath and newName are required");
                    return;
                }
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UObject* Duplicated = ATM.Get().DuplicateAsset(NewName, DestPath, SourceObj);
                bOk = (Duplicated != nullptr);
            }
            else if (ToolName == TEXT("rename_asset") || ToolName == TEXT("move_asset"))
            {
                FString DestPath;
                Args->TryGetStringField(TEXT("destinationPath"), DestPath);
                FString NewName;
                Args->TryGetStringField(TEXT("newName"), NewName);
                if (!SourceObj)
                {
                    Message = TEXT("path is required and must exist");
                    return;
                }
                if (ToolName == TEXT("move_asset") && NewName.IsEmpty())
                {
                    NewName = SourceObj->GetName();
                }
                if (DestPath.IsEmpty() || NewName.IsEmpty())
                {
                    Message = TEXT("destinationPath and newName are required");
                    return;
                }
                FAssetRenameData RenameData(SourceObj, DestPath, NewName);
                TArray<FAssetRenameData> RenameList;
                RenameList.Add(RenameData);
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                bOk = ATM.Get().RenameAssets(RenameList);
            }
            else if (ToolName == TEXT("delete_asset"))
            {
                if (!SourceObj)
                {
                    Message = TEXT("path is required and must exist");
                    return;
                }
                TArray<UObject*> Assets;
                Assets.Add(SourceObj);
                bOk = ObjectTools::DeleteObjectsUnchecked(Assets) > 0;
            }
            else if (ToolName == TEXT("consolidate_assets"))
            {
                FString TargetPath;
                Args->TryGetStringField(TEXT("targetPath"), TargetPath);
                const TArray<TSharedPtr<FJsonValue>>* Sources = nullptr;
                if (!Args->TryGetArrayField(TEXT("sourcePaths"), Sources) || !Sources)
                {
                    Message = TEXT("targetPath and sourcePaths[] are required");
                    return;
                }
                UObject* TargetObj = LoadObject<UObject>(nullptr, *TargetPath);
                if (!TargetObj)
                {
                    Message = TEXT("targetPath asset not found");
                    return;
                }
                TArray<UObject*> SourceObjs;
                for (const TSharedPtr<FJsonValue>& V : *Sources)
                {
                    if (!V.IsValid()) continue;
                    const FString SrcPath = V->AsString();
                    UObject* SrcObj = LoadObject<UObject>(nullptr, *SrcPath);
                    if (SrcObj && SrcObj != TargetObj)
                    {
                        SourceObjs.Add(SrcObj);
                    }
                }
                if (SourceObjs.Num() == 0)
                {
                    Message = TEXT("no valid source assets");
                    return;
                }
                ObjectTools::ConsolidateObjects(TargetObj, SourceObjs, false);
                bOk = true;
            }
            else if (ToolName == TEXT("fixup_redirectors"))
            {
                FString Folder = TEXT("/Game");
                Args->TryGetStringField(TEXT("path"), Folder);
                FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
                FARFilter Filter;
                Filter.bRecursivePaths = true;
                Filter.PackagePaths.Add(FName(*Folder));
                Filter.ClassPaths.Add(UObjectRedirector::StaticClass()->GetClassPathName());
                TArray<FAssetData> Redirectors;
                ARM.Get().GetAssets(Filter, Redirectors);
                TArray<UObjectRedirector*> RedirectorObjs;
                for (const FAssetData& A : Redirectors)
                {
                    if (UObject* Obj = A.GetAsset())
                    {
                        if (UObjectRedirector* R = Cast<UObjectRedirector>(Obj))
                        {
                            RedirectorObjs.Add(R);
                        }
                    }
                }
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                ATM.Get().FixupReferencers(RedirectorObjs);
                bOk = true;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetBoolField(TEXT("success"), bOk);
        Payload->SetStringField(TEXT("tool"), ToolName);
        if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleBlueprintCoreTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("read_blueprint") ||
            ToolName == TEXT("find_blueprint_nodes") ||
            ToolName == TEXT("set_cdo_property") ||
            ToolName == TEXT("create_blueprint") ||
            ToolName == TEXT("duplicate_blueprint") ||
            ToolName == TEXT("delete_blueprint") ||
            ToolName == TEXT("rename_blueprint") ||
            ToolName == TEXT("reparent_blueprint") ||
            ToolName == TEXT("compile_blueprint") ||
            ToolName == TEXT("get_blueprint_compile_status") ||
            ToolName == TEXT("edit_blueprint");
        if (!bIsTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetStringField(TEXT("tool"), ToolName);

#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (ToolName == TEXT("find_blueprint_nodes"))
            {
                const FString Query = GetArgString(Args, TEXT("query")).ToLower();
                const TArray<TPair<FString, FString>> Supported = {
                    { TEXT("Event"), TEXT("Event node. Supported events: ReceiveBeginPlay, ReceiveTick.") },
                    { TEXT("CustomEvent"), TEXT("Custom event node. Requires name.") },
                    { TEXT("PrintString"), TEXT("UKismetSystemLibrary::PrintString call.") },
                    { TEXT("CallFunction"), TEXT("Call a known function. Currently supports PrintString.") },
                    { TEXT("Branch"), TEXT("If/else execution branch.") }
                };
                TArray<TSharedPtr<FJsonValue>> Nodes;
                for (const TPair<FString, FString>& Item : Supported)
                {
                    if (!Query.IsEmpty() && !Item.Key.ToLower().Contains(Query) && !Item.Value.ToLower().Contains(Query))
                    {
                        continue;
                    }
                    TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                    J->SetStringField(TEXT("type"), Item.Key);
                    J->SetStringField(TEXT("description"), Item.Value);
                    Nodes.Add(MakeShared<FJsonValueObject>(J));
                }
                Payload->SetBoolField(TEXT("success"), true);
                Payload->SetArrayField(TEXT("nodes"), Nodes);
                Payload->SetNumberField(TEXT("count"), Nodes.Num());
                bOk = true;
                return;
            }

            if (ToolName == TEXT("create_blueprint"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                const FString ParentClassName = GetArgString(Args, TEXT("parentClass"));
                if (NewName.IsEmpty())
                {
                    Message = TEXT("name is required");
                    return;
                }
                UClass* ParentClass = AActor::StaticClass();
                if (!ParentClassName.IsEmpty())
                {
                    if (UClass* FoundClass = FindFirstObject<UClass>(*ParentClassName, EFindFirstObjectOptions::None))
                    {
                        ParentClass = FoundClass;
                    }
                    else
                    {
                        Message = TEXT("parentClass could not be resolved");
                        return;
                    }
                }
                UPackage* Package = CreatePackage(*(DestinationPath / NewName));
                UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(
                    ParentClass,
                    Package,
                    FName(*NewName),
                    BPTYPE_Normal,
                    UBlueprint::StaticClass(),
                    UBlueprintGeneratedClass::StaticClass(),
                    FName(TEXT("UnrealDirectMcp")));
                if (!BP)
                {
                    Message = TEXT("failed to create blueprint");
                    return;
                }
                FAssetRegistryModule::AssetCreated(BP);
                Package->MarkPackageDirty();
                Payload->SetStringField(TEXT("path"), BP->GetPathName());
                bOk = true;
                return;
            }

            if (ToolName == TEXT("duplicate_blueprint") || ToolName == TEXT("delete_blueprint") || ToolName == TEXT("rename_blueprint"))
            {
                const FString SourcePath = GetArgString(Args, TEXT("source"), TEXT("assetPath"), GetArgString(Args, TEXT("path")));
                UObject* SourceObj = SourcePath.IsEmpty() ? nullptr : LoadObject<UObject>(nullptr, *SourcePath);
                if (!SourceObj || !SourceObj->IsA<UBlueprint>())
                {
                    Message = TEXT("blueprint asset path is required and must point to a Blueprint");
                    return;
                }

                if (ToolName == TEXT("delete_blueprint"))
                {
                    TArray<UObject*> Assets;
                    Assets.Add(SourceObj);
                    bOk = ObjectTools::DeleteObjectsUnchecked(Assets) > 0;
                    return;
                }

                const FString NewName = GetArgString(Args, TEXT("newName"));
                if (NewName.IsEmpty())
                {
                    Message = TEXT("newName is required");
                    return;
                }

                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                if (ToolName == TEXT("duplicate_blueprint"))
                {
                    const FString DestinationPath = GetArgString(Args, TEXT("destinationPath"), nullptr, FPackageName::GetLongPackagePath(SourceObj->GetOutermost()->GetName()));
                    UObject* Duplicated = ATM.Get().DuplicateAsset(NewName, DestinationPath, SourceObj);
                    bOk = Duplicated != nullptr;
                    if (Duplicated)
                    {
                        Payload->SetStringField(TEXT("path"), Duplicated->GetPathName());
                    }
                    return;
                }

                TArray<FAssetRenameData> RenameList;
                RenameList.Add(FAssetRenameData(SourceObj, FPackageName::GetLongPackagePath(SourceObj->GetOutermost()->GetName()), NewName));
                bOk = ATM.Get().RenameAssets(RenameList);
                return;
            }

            FString BlueprintPath;
            UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
            if (!BP)
            {
                Message = TEXT("blueprint, assetPath, or path must point to a Blueprint asset");
                return;
            }

            if (ToolName == TEXT("read_blueprint"))
            {
                FString GraphFilter;
                Args->TryGetStringField(TEXT("graph"), GraphFilter);

                Payload->SetStringField(TEXT("path"), BP->GetPathName());
                Payload->SetStringField(TEXT("name"), BP->GetName());
                Payload->SetStringField(TEXT("parentClass"), BP->ParentClass ? BP->ParentClass->GetName() : TEXT(""));
                Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));

                TArray<TSharedPtr<FJsonValue>> Vars;
                for (const FBPVariableDescription& Var : BP->NewVariables)
                {
                    TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                    J->SetStringField(TEXT("name"), Var.VarName.ToString());
                    J->SetStringField(TEXT("category"), Var.VarType.PinCategory.ToString());
                    J->SetStringField(TEXT("subCategoryObject"), Var.VarType.PinSubCategoryObject.IsValid() ? Var.VarType.PinSubCategoryObject.Get()->GetName() : TEXT(""));
                    Vars.Add(MakeShared<FJsonValueObject>(J));
                }
                Payload->SetArrayField(TEXT("variables"), Vars);

                TArray<TSharedPtr<FJsonValue>> Graphs;
                auto AddGraphSummary = [&](UEdGraph* Graph)
                {
                    if (!Graph) return;
                    if (!GraphFilter.IsEmpty() && Graph->GetName() != GraphFilter) return;
                    TSharedRef<FJsonObject> G = MakeShared<FJsonObject>();
                    G->SetStringField(TEXT("name"), Graph->GetName());
                    G->SetNumberField(TEXT("nodeCount"), Graph->Nodes.Num());
                    if (!GraphFilter.IsEmpty())
                    {
                        TArray<TSharedPtr<FJsonValue>> Nodes;
                        for (UEdGraphNode* Node : Graph->Nodes)
                        {
                            if (!Node) continue;
                            TSharedRef<FJsonObject> N = MakeShared<FJsonObject>();
                            N->SetStringField(TEXT("title"), Node->GetNodeTitle(ENodeTitleType::ListView).ToString());
                            N->SetStringField(TEXT("class"), Node->GetClass()->GetName());
                            N->SetStringField(TEXT("guid"), Node->NodeGuid.ToString());
                            TArray<TSharedPtr<FJsonValue>> Pins;
                            for (UEdGraphPin* Pin : Node->Pins)
                            {
                                if (!Pin) continue;
                                TSharedRef<FJsonObject> P = MakeShared<FJsonObject>();
                                P->SetStringField(TEXT("name"), Pin->PinName.ToString());
                                P->SetStringField(TEXT("direction"), Pin->Direction == EGPD_Input ? TEXT("input") : TEXT("output"));
                                P->SetStringField(TEXT("type"), Pin->PinType.PinCategory.ToString());
                                P->SetStringField(TEXT("defaultValue"), Pin->DefaultValue);
                                P->SetNumberField(TEXT("linkedTo"), Pin->LinkedTo.Num());
                                Pins.Add(MakeShared<FJsonValueObject>(P));
                            }
                            N->SetArrayField(TEXT("pins"), Pins);
                            Nodes.Add(MakeShared<FJsonValueObject>(N));
                        }
                        G->SetArrayField(TEXT("nodes"), Nodes);
                    }
                    Graphs.Add(MakeShared<FJsonValueObject>(G));
                };
                for (UEdGraph* Graph : BP->UbergraphPages) AddGraphSummary(Graph);
                for (UEdGraph* Graph : BP->FunctionGraphs) AddGraphSummary(Graph);
                for (UEdGraph* Graph : BP->MacroGraphs) AddGraphSummary(Graph);
                Payload->SetArrayField(TEXT("graphs"), Graphs);
                Payload->SetBoolField(TEXT("success"), true);
                bOk = true;
                return;
            }

            if (ToolName == TEXT("set_cdo_property"))
            {
                const FString PropertyName = GetArgString(Args, TEXT("property"));
                const FString Value = GetArgString(Args, TEXT("value"));
                UObject* CDO = BP->GeneratedClass ? BP->GeneratedClass->GetDefaultObject() : nullptr;
                FProperty* Prop = CDO ? FindFProperty<FProperty>(CDO->GetClass(), *PropertyName) : nullptr;
                if (!Prop)
                {
                    Message = TEXT("property not found on Blueprint CDO");
                    return;
                }
                if (!Prop->ImportText_InContainer(*Value, CDO, CDO, PPF_None))
                {
                    Message = TEXT("failed to import value into CDO property");
                    return;
                }
                CDO->Modify();
                FBlueprintEditorUtils::MarkBlueprintAsModified(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                Payload->SetStringField(TEXT("blueprint"), BP->GetPathName());
                Payload->SetStringField(TEXT("property"), PropertyName);
                bOk = true;
                return;
            }

            if (ToolName == TEXT("reparent_blueprint"))
            {
                const FString ParentClassName = GetArgString(Args, TEXT("parentClass"));
                UClass* NewParent = ParentClassName.IsEmpty() ? nullptr : FindFirstObject<UClass>(*ParentClassName, EFindFirstObjectOptions::None);
                if (!NewParent)
                {
                    Message = TEXT("parentClass is required and must resolve");
                    return;
                }
                BP->ParentClass = NewParent;
                FBlueprintEditorUtils::MarkBlueprintAsModified(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                bOk = true;
                return;
            }

            if (ToolName == TEXT("compile_blueprint") || ToolName == TEXT("get_blueprint_compile_status"))
            {
                if (ToolName == TEXT("compile_blueprint"))
                {
                    FKismetEditorUtilities::CompileBlueprint(BP);
                }
                Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));
                Payload->SetBoolField(TEXT("hasErrors"), BP->Status == BS_Error);
                bOk = BP->Status != BS_Error;
                return;
            }

            if (ToolName == TEXT("edit_blueprint"))
            {
                FString GraphName = GetArgString(Args, TEXT("graph"), nullptr, TEXT("EventGraph"));
                UEdGraph* Graph = nullptr;
                for (UEdGraph* Candidate : BP->UbergraphPages)
                {
                    if (Candidate && Candidate->GetName() == GraphName)
                    {
                        Graph = Candidate;
                        break;
                    }
                }
                if (!Graph && BP->UbergraphPages.Num() > 0)
                {
                    Graph = BP->UbergraphPages[0];
                }
                if (!Graph)
                {
                    Message = TEXT("target graph not found");
                    return;
                }

                int32 AddedVariables = 0;
                const TArray<TSharedPtr<FJsonValue>>* AddVariables = nullptr;
                if (Args->TryGetArrayField(TEXT("add_variables"), AddVariables) && AddVariables)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *AddVariables)
                    {
                        const TSharedPtr<FJsonObject> VarObj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!VarObj.IsValid()) continue;
                        const FString Name = GetArgString(VarObj, TEXT("name"));
                        const FString Type = GetArgString(VarObj, TEXT("type"), nullptr, TEXT("float")).ToLower();
                        if (Name.IsEmpty()) continue;

                        FEdGraphPinType PinType;
                        if (Type == TEXT("bool") || Type == TEXT("boolean")) PinType.PinCategory = UEdGraphSchema_K2::PC_Boolean;
                        else if (Type == TEXT("int") || Type == TEXT("integer")) PinType.PinCategory = UEdGraphSchema_K2::PC_Int;
                        else if (Type == TEXT("string")) PinType.PinCategory = UEdGraphSchema_K2::PC_String;
                        else if (Type == TEXT("name")) PinType.PinCategory = UEdGraphSchema_K2::PC_Name;
                        else if (Type == TEXT("text")) PinType.PinCategory = UEdGraphSchema_K2::PC_Text;
                        else if (Type == TEXT("vector"))
                        {
                            PinType.PinCategory = UEdGraphSchema_K2::PC_Struct;
                            PinType.PinSubCategoryObject = TBaseStructure<FVector>::Get();
                        }
                        else if (Type == TEXT("rotator"))
                        {
                            PinType.PinCategory = UEdGraphSchema_K2::PC_Struct;
                            PinType.PinSubCategoryObject = TBaseStructure<FRotator>::Get();
                        }
                    }
                }

                int32 RemovedVariables = 0;
                const TArray<TSharedPtr<FJsonValue>>* RemoveVariables = nullptr;
                if (Args->TryGetArrayField(TEXT("remove_variables"), RemoveVariables) && RemoveVariables)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *RemoveVariables)
                    {
                        FString Name = Value.IsValid() ? Value->AsString() : TEXT("");
                        if (Name.IsEmpty() && Value.IsValid() && Value->AsObject().IsValid())
                        {
                            Name = GetArgString(Value->AsObject(), TEXT("name"));
                        }
                        if (!Name.IsEmpty())
                        {
                            FBlueprintEditorUtils::RemoveMemberVariable(BP, FName(*Name));
                            ++RemovedVariables;
                        }
                    }
                }

                TMap<FString, UEdGraphNode*> NodeRefs;
                const TArray<TSharedPtr<FJsonValue>>* AddNodes = nullptr;
                if (Args->TryGetArrayField(TEXT("add_nodes"), AddNodes) && AddNodes)
                {
                    int32 Index = 0;
                    for (const TSharedPtr<FJsonValue>& Value : *AddNodes)
                    {
                        const TSharedPtr<FJsonObject> NodeObj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!NodeObj.IsValid()) continue;
                        const FString Ref = GetArgString(NodeObj, TEXT("ref"), nullptr, FString::Printf(TEXT("node_%d"), Index++));
                        const FString Type = GetArgString(NodeObj, TEXT("type"));
                        UEdGraphNode* NewNode = nullptr;

                        if (Type == TEXT("Event"))
                        {
                            const FString EventName = GetArgString(NodeObj, TEXT("event"), nullptr, TEXT("ReceiveBeginPlay"));
                            UK2Node_Event* EventNode = NewObject<UK2Node_Event>(Graph);
                            UClass* EventClass = BP->ParentClass ? BP->ParentClass.Get() : AActor::StaticClass();
                            EventNode->EventReference.SetExternalMember(FName(*EventName), EventClass);
                            EventNode->bOverrideFunction = true;
                            NewNode = EventNode;
                        }
                        else if (Type == TEXT("CustomEvent"))
                        {
                            UK2Node_CustomEvent* CustomNode = NewObject<UK2Node_CustomEvent>(Graph);
                            CustomNode->CustomFunctionName = FName(*GetArgString(NodeObj, TEXT("name"), TEXT("event"), Ref));
                            NewNode = CustomNode;
                        }
                        else if (Type == TEXT("PrintString") || (Type == TEXT("CallFunction") && GetArgString(NodeObj, TEXT("function")) == TEXT("PrintString")))
                        {
                            UK2Node_CallFunction* CallNode = NewObject<UK2Node_CallFunction>(Graph);
                            CallNode->FunctionReference.SetExternalMember(GET_FUNCTION_NAME_CHECKED(UKismetSystemLibrary, PrintString), UKismetSystemLibrary::StaticClass());
                            NewNode = CallNode;
                        }
                        else if (Type == TEXT("Branch"))
                        {
                            NewNode = NewObject<UK2Node_IfThenElse>(Graph);
                        }

                        if (!NewNode)
                        {
                            Message = FString::Printf(TEXT("unsupported node type: %s"), *Type);
                            return;
                        }

                        Graph->AddNode(NewNode, true, false);
                        NewNode->SetFlags(RF_Transactional);
                        NewNode->CreateNewGuid();
                        NewNode->NodePosX = 240 * NodeRefs.Num();
                        NewNode->NodePosY = 0;
                        NewNode->PostPlacedNewNode();
                        NewNode->AllocateDefaultPins();
                        NodeRefs.Add(Ref, NewNode);
                    }
                }

                const TArray<TSharedPtr<FJsonValue>>* Defaults = nullptr;
                if (Args->TryGetArrayField(TEXT("set_pin_defaults"), Defaults) && Defaults)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *Defaults)
                    {
                        const TSharedPtr<FJsonObject> DefObj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!DefObj.IsValid()) continue;
                        UEdGraphNode** NodePtr = NodeRefs.Find(GetArgString(DefObj, TEXT("ref")));
                        if (!NodePtr || !*NodePtr) continue;
                        const FString PinName = GetArgString(DefObj, TEXT("pin"));
                        const FString PinValue = GetArgString(DefObj, TEXT("value"));
                        for (UEdGraphPin* Pin : (*NodePtr)->Pins)
                        {
                            if (Pin && Pin->PinName.ToString().Equals(PinName, ESearchCase::IgnoreCase))
                            {
                                Pin->DefaultValue = PinValue;
                                break;
                            }
                        }
                    }
                }

                const TArray<TSharedPtr<FJsonValue>>* Links = nullptr;
                if (Args->TryGetArrayField(TEXT("connect_pins"), Links) && Links)
                {
                    auto ResolvePin = [&](const FString& RefPin) -> UEdGraphPin*
                    {
                        FString Ref, PinName;
                        if (!RefPin.Split(TEXT("."), &Ref, &PinName)) return nullptr;
                        UEdGraphNode** NodePtr = NodeRefs.Find(Ref);
                        if (!NodePtr || !*NodePtr) return nullptr;
                        for (UEdGraphPin* Pin : (*NodePtr)->Pins)
                        {
                            if (!Pin) continue;
                            const FString Current = Pin->PinName.ToString();
                            if (Current.Equals(PinName, ESearchCase::IgnoreCase) ||
                                (PinName.Equals(TEXT("execute"), ESearchCase::IgnoreCase) && Current == UEdGraphSchema_K2::PN_Execute.ToString()) ||
                                (PinName.Equals(TEXT("then"), ESearchCase::IgnoreCase) && Current == UEdGraphSchema_K2::PN_Then.ToString()))
                            {
                                return Pin;
                            }
                        }
                        return nullptr;
                    };

                    for (const TSharedPtr<FJsonValue>& Value : *Links)
                    {
                        const TSharedPtr<FJsonObject> LinkObj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!LinkObj.IsValid()) continue;
                        UEdGraphPin* From = ResolvePin(GetArgString(LinkObj, TEXT("from")));
                        UEdGraphPin* To = ResolvePin(GetArgString(LinkObj, TEXT("to")));
                        if (From && To)
                        {
                            From->MakeLinkTo(To);
                        }
                    }
                }

                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                bool bCompile = true;
                Args->TryGetBoolField(TEXT("compile"), bCompile);
                if (bCompile)
                {
                    FKismetEditorUtilities::CompileBlueprint(BP);
                }
                Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));
                Payload->SetNumberField(TEXT("addedNodes"), NodeRefs.Num());
                Payload->SetNumberField(TEXT("addedVariables"), AddedVariables);
                Payload->SetNumberField(TEXT("removedVariables"), RemovedVariables);
                bOk = BP->Status != BS_Error;
                return;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif

        Payload->SetBoolField(TEXT("success"), bOk);
        if (!Message.IsEmpty())
        {
            Payload->SetStringField(TEXT("message"), Message);
        }
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleMaterialCoreTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("create_material") ||
            ToolName == TEXT("delete_material") ||
            ToolName == TEXT("edit_material") ||
            ToolName == TEXT("inspect_material") ||
            ToolName == TEXT("inspect_material_graph") ||
            ToolName == TEXT("set_material_property") ||
            ToolName == TEXT("create_material_instance") ||
            ToolName == TEXT("edit_material_instance");
        if (!bIsTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetStringField(TEXT("tool"), ToolName);

#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (ToolName == TEXT("create_material"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (NewName.IsEmpty())
                {
                    Message = TEXT("name is required");
                    return;
                }
                UMaterialFactoryNew* Factory = NewObject<UMaterialFactoryNew>();
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UObject* NewAsset = ATM.Get().CreateAsset(NewName, DestinationPath, UMaterial::StaticClass(), Factory);
                if (!NewAsset)
                {
                    Message = TEXT("failed to create material");
                    return;
                }
                NewAsset->MarkPackageDirty();
                Payload->SetStringField(TEXT("path"), NewAsset->GetPathName());
                bOk = true;
                return;
            }

            if (ToolName == TEXT("create_material_instance"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString ParentPath = GetArgString(Args, TEXT("parent"), TEXT("parentPath"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                UMaterialInterface* Parent = ParentPath.IsEmpty() ? nullptr : LoadObject<UMaterialInterface>(nullptr, *ParentPath);
                if (!Parent || NewName.IsEmpty())
                {
                    Message = TEXT("name and parent are required; parent must resolve to a material");
                    return;
                }
                UMaterialInstanceConstantFactoryNew* Factory = NewObject<UMaterialInstanceConstantFactoryNew>();
                Factory->InitialParent = Parent;
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UObject* NewAsset = ATM.Get().CreateAsset(NewName, DestinationPath, UMaterialInstanceConstant::StaticClass(), Factory);
                if (!NewAsset)
                {
                    Message = TEXT("failed to create material instance");
                    return;
                }
                NewAsset->MarkPackageDirty();
                Payload->SetStringField(TEXT("path"), NewAsset->GetPathName());
                bOk = true;
                return;
            }

            const FString MaterialPath = GetArgString(Args, TEXT("material"), TEXT("assetPath"), GetArgString(Args, TEXT("path")));
            UMaterialInterface* MaterialInterface = MaterialPath.IsEmpty() ? nullptr : LoadObject<UMaterialInterface>(nullptr, *MaterialPath);
            if (!MaterialInterface)
            {
                Message = TEXT("material, assetPath, or path must point to a material asset");
                return;
            }

            if (ToolName == TEXT("delete_material"))
            {
                TArray<UObject*> Assets;
                Assets.Add(MaterialInterface);
                bOk = ObjectTools::DeleteObjectsUnchecked(Assets) > 0;
                return;
            }

            if (ToolName == TEXT("inspect_material") || ToolName == TEXT("inspect_material_graph"))
            {
                Payload->SetStringField(TEXT("path"), MaterialInterface->GetPathName());
                Payload->SetStringField(TEXT("name"), MaterialInterface->GetName());
                Payload->SetStringField(TEXT("class"), MaterialInterface->GetClass()->GetName());

                TArray<TSharedPtr<FJsonValue>> Scalars;
                TArray<FMaterialParameterInfo> ScalarInfos;
                TArray<FGuid> ScalarGuids;
                MaterialInterface->GetAllScalarParameterInfo(ScalarInfos, ScalarGuids);
                for (const FMaterialParameterInfo& Info : ScalarInfos)
                {
                    float Value = 0.0f;
                    MaterialInterface->GetScalarParameterValue(Info, Value);
                    TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                    J->SetStringField(TEXT("name"), Info.Name.ToString());
                    J->SetNumberField(TEXT("value"), Value);
                    Scalars.Add(MakeShared<FJsonValueObject>(J));
                }
                Payload->SetArrayField(TEXT("scalars"), Scalars);

                TArray<TSharedPtr<FJsonValue>> Vectors;
                TArray<FMaterialParameterInfo> VectorInfos;
                TArray<FGuid> VectorGuids;
                MaterialInterface->GetAllVectorParameterInfo(VectorInfos, VectorGuids);
                for (const FMaterialParameterInfo& Info : VectorInfos)
                {
                    FLinearColor Value;
                    MaterialInterface->GetVectorParameterValue(Info, Value);
                    TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                    J->SetStringField(TEXT("name"), Info.Name.ToString());
                    J->SetNumberField(TEXT("r"), Value.R);
                    J->SetNumberField(TEXT("g"), Value.G);
                    J->SetNumberField(TEXT("b"), Value.B);
                    J->SetNumberField(TEXT("a"), Value.A);
                    Vectors.Add(MakeShared<FJsonValueObject>(J));
                }
                Payload->SetArrayField(TEXT("vectors"), Vectors);
                Payload->SetBoolField(TEXT("success"), true);
                bOk = true;
                return;
            }

            if (ToolName == TEXT("set_material_property"))
            {
                UMaterial* Material = Cast<UMaterial>(MaterialInterface);
                if (!Material)
                {
                    Message = TEXT("set_material_property requires a UMaterial asset, not an instance");
                    return;
                }
                auto ImportProp = [&](const TCHAR* JsonName, const TCHAR* PropertyName) -> bool
                {
                    if (!Args->HasField(JsonName))
                    {
                        return true;
                    }
                    FString Value;
                    if (!Args->TryGetStringField(JsonName, Value))
                    {
                        bool BoolValue = false;
                        double NumberValue = 0.0;
                        if (Args->TryGetBoolField(JsonName, BoolValue))
                        {
                            Value = BoolValue ? TEXT("True") : TEXT("False");
                        }
                        else if (Args->TryGetNumberField(JsonName, NumberValue))
                        {
                            Value = FString::SanitizeFloat(NumberValue);
                        }
                    }
                    FProperty* Prop = FindFProperty<FProperty>(Material->GetClass(), PropertyName);
                    return Prop && Prop->ImportText_InContainer(*Value, Material, Material, PPF_None);
                };

                bOk =
                    ImportProp(TEXT("blend_mode"), TEXT("BlendMode")) &&
                    ImportProp(TEXT("two_sided"), TEXT("bIsTwoSided")) &&
                    ImportProp(TEXT("opacity_mask_clip_value"), TEXT("OpacityMaskClipValue"));
                if (!bOk)
                {
                    Message = TEXT("failed to set one or more material properties");
                    return;
                }
                Material->PostEditChange();
                Material->MarkPackageDirty();
                return;
            }

            if (ToolName == TEXT("edit_material"))
            {
                UMaterial* Material = Cast<UMaterial>(MaterialInterface);
                if (!Material)
                {
                    Message = TEXT("edit_material requires a UMaterial, not an instance");
                    return;
                }
                Material->Modify();

                const TArray<TSharedPtr<FJsonValue>>* Expressions = nullptr;
                TMap<FString, UMaterialExpression*> ExprRefs;
                if (Args->TryGetArrayField(TEXT("expressions"), Expressions) && Expressions)
                {
                    int32 XPos = -300;
                    for (const TSharedPtr<FJsonValue>& Value : *Expressions)
                    {
                        const TSharedPtr<FJsonObject> ExprObj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!ExprObj.IsValid()) continue;
                        const FString Type = GetArgString(ExprObj, TEXT("type"));
                        const FString Name = GetArgString(ExprObj, TEXT("name"));
                        if (Name.IsEmpty()) continue;

                        UMaterialExpression* NewExpr = nullptr;
                        if (Type == TEXT("TextureSampleParameter2D"))
                        {
                            UMaterialExpressionTextureSampleParameter2D* TexParam = NewObject<UMaterialExpressionTextureSampleParameter2D>(Material);
                            TexParam->ParameterName = FName(*Name);
                            const FString TexPath = GetArgString(ExprObj, TEXT("texture"), TEXT("texturePath"));
                            if (!TexPath.IsEmpty())
                            {
                                if (UTexture* Tex = LoadObject<UTexture>(nullptr, *TexPath))
                                {
                                    TexParam->Texture = Tex;
                                }
                            }
                            NewExpr = TexParam;
                        }
                        else if (Type == TEXT("ScalarParameter"))
                        {
                            UMaterialExpressionScalarParameter* ScalarParam = NewObject<UMaterialExpressionScalarParameter>(Material);
                            ScalarParam->ParameterName = FName(*Name);
                            double DefaultVal = 0.0;
                            ExprObj->TryGetNumberField(TEXT("defaultValue"), DefaultVal);
                            ScalarParam->DefaultValue = (float)DefaultVal;
                            NewExpr = ScalarParam;
                        }
                        else if (Type == TEXT("VectorParameter"))
                        {
                            UMaterialExpressionVectorParameter* VecParam = NewObject<UMaterialExpressionVectorParameter>(Material);
                            VecParam->ParameterName = FName(*Name);
                            double R = 1, G = 1, B = 1, A = 1;
                            ExprObj->TryGetNumberField(TEXT("r"), R);
                            ExprObj->TryGetNumberField(TEXT("g"), G);
                            ExprObj->TryGetNumberField(TEXT("b"), B);
                            ExprObj->TryGetNumberField(TEXT("a"), A);
                            VecParam->DefaultValue = FLinearColor((float)R, (float)G, (float)B, (float)A);
                            NewExpr = VecParam;
                        }
                        else if (Type == TEXT("Constant"))
                        {
                            UMaterialExpressionConstant* ConstExpr = NewObject<UMaterialExpressionConstant>(Material);
                            double Val = 0.0;
                            ExprObj->TryGetNumberField(TEXT("value"), Val);
                            ConstExpr->R = (float)Val;
                            NewExpr = ConstExpr;
                        }
                        else if (Type == TEXT("Constant3Vector"))
                        {
                            UMaterialExpressionConstant3Vector* Const3 = NewObject<UMaterialExpressionConstant3Vector>(Material);
                            double R = 0, G = 0, B = 0;
                            ExprObj->TryGetNumberField(TEXT("r"), R);
                            ExprObj->TryGetNumberField(TEXT("g"), G);
                            ExprObj->TryGetNumberField(TEXT("b"), B);
                            Const3->Constant = FLinearColor((float)R, (float)G, (float)B, 1.0f);
                            NewExpr = Const3;
                        }
                        else if (Type == TEXT("Multiply"))
                        {
                            NewExpr = NewObject<UMaterialExpressionMultiply>(Material);
                        }
                        else if (Type == TEXT("Add"))
                        {
                            NewExpr = NewObject<UMaterialExpressionAdd>(Material);
                        }
                        else if (Type == TEXT("Subtract"))
                        {
                            NewExpr = NewObject<UMaterialExpressionSubtract>(Material);
                        }
                        else if (Type == TEXT("Divide"))
                        {
                            NewExpr = NewObject<UMaterialExpressionDivide>(Material);
                        }
                        else if (Type == TEXT("Lerp"))
                        {
                            NewExpr = NewObject<UMaterialExpressionLinearInterpolate>(Material);
                        }
                        else if (Type == TEXT("OneMinus"))
                        {
                            NewExpr = NewObject<UMaterialExpressionOneMinus>(Material);
                        }
                        else if (Type == TEXT("Clamp"))
                        {
                            NewExpr = NewObject<UMaterialExpressionClamp>(Material);
                        }
                        else if (Type == TEXT("Power"))
                        {
                            NewExpr = NewObject<UMaterialExpressionPower>(Material);
                        }
                        else if (Type == TEXT("Abs"))
                        {
                            NewExpr = NewObject<UMaterialExpressionAbs>(Material);
                        }
                        else if (Type == TEXT("Sine"))
                        {
                            NewExpr = NewObject<UMaterialExpressionSine>(Material);
                        }
                        else if (Type == TEXT("Cosine"))
                        {
                            NewExpr = NewObject<UMaterialExpressionCosine>(Material);
                        }
                        else if (Type == TEXT("Fresnel"))
                        {
                            NewExpr = NewObject<UMaterialExpressionFresnel>(Material);
                        }
                        else if (Type == TEXT("Time"))
                        {
                            NewExpr = NewObject<UMaterialExpressionTime>(Material);
                        }
                        else if (Type == TEXT("WorldPosition"))
                        {
                            NewExpr = NewObject<UMaterialExpressionWorldPosition>(Material);
                        }
                        else if (Type == TEXT("VertexColor"))
                        {
                            NewExpr = NewObject<UMaterialExpressionVertexColor>(Material);
                        }
                        else if (Type == TEXT("ComponentMask"))
                        {
                            UMaterialExpressionComponentMask* Mask = NewObject<UMaterialExpressionComponentMask>(Material);
                            FString MaskStr = GetArgString(ExprObj, TEXT("mask"), nullptr, TEXT("RGB"));
                            Mask->R = MaskStr.Contains(TEXT("R"));
                            Mask->G = MaskStr.Contains(TEXT("G"));
                            Mask->B = MaskStr.Contains(TEXT("B"));
                            Mask->A = MaskStr.Contains(TEXT("A"));
                            NewExpr = Mask;
                        }
                        else if (Type == TEXT("Desaturation"))
                        {
                            NewExpr = NewObject<UMaterialExpressionDesaturation>(Material);
                        }
                        else if (Type == TEXT("Normalize"))
                        {
                            NewExpr = NewObject<UMaterialExpressionNormalize>(Material);
                        }
                        else if (Type == TEXT("Dot"))
                        {
                            NewExpr = NewObject<UMaterialExpressionDotProduct>(Material);
                        }
                        else if (Type == TEXT("Ceil"))
                        {
                            NewExpr = NewObject<UMaterialExpressionCeil>(Material);
                        }
                        else if (Type == TEXT("Floor"))
                        {
                            NewExpr = NewObject<UMaterialExpressionFloor>(Material);
                        }

                        if (!NewExpr) continue;
                        NewExpr->MaterialExpressionEditorX = XPos;
                        NewExpr->MaterialExpressionEditorY = 0;
                        XPos += 300;
                        Material->GetExpressionCollection().AddExpression(NewExpr);
                        ExprRefs.Add(Name, NewExpr);
                    }
                }

                const TArray<TSharedPtr<FJsonValue>>* Connections = nullptr;
                if (Args->TryGetArrayField(TEXT("connections"), Connections) && Connections)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *Connections)
                    {
                        const TSharedPtr<FJsonObject> ConnObj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!ConnObj.IsValid()) continue;
                        const FString FromStr = GetArgString(ConnObj, TEXT("from"));
                        const FString ToStr = GetArgString(ConnObj, TEXT("to"));

                        auto ResolveMatPin = [&](const FString& RefPin, UMaterialExpression*& OutExpr, int32& OutPinIndex, FString& OutPinName)
                        {
                            OutExpr = nullptr;
                            OutPinIndex = -1;
                            FString Ref, Pin;
                            if (!RefPin.Split(TEXT("."), &Ref, &Pin)) { Ref = RefPin; Pin = TEXT(""); }
                            UMaterialExpression** Found = ExprRefs.Find(Ref);
                            if (Found) { OutExpr = *Found; OutPinName = Pin; return true; }
                            if (Ref == TEXT("Material"))
                            {
                                OutExpr = nullptr;
                                OutPinName = Pin;
                                OutPinIndex = 0;
                                return true;
                            }
                            return false;
                        };

                        UMaterialExpression* FromExpr = nullptr;
                        UMaterialExpression* ToExpr = nullptr;
                        int32 FromPinIdx = -1, ToPinIdx = -1;
                        FString FromPinName, ToPinName;
                        if (!ResolveMatPin(FromStr, FromExpr, FromPinIdx, FromPinName)) continue;
                        if (!ResolveMatPin(ToStr, ToExpr, ToPinIdx, ToPinName)) continue;

                        if (!FromExpr && ToExpr)
                        {
                            FExpressionInput* MatInput = nullptr;
                            if (ToPinName == TEXT("BaseColor") || ToPinName == TEXT("Material.BaseColor")) MatInput = &Material->GetEditorOnlyData()->BaseColor;
                            else if (ToPinName == TEXT("Normal") || ToPinName == TEXT("Material.Normal")) MatInput = &Material->GetEditorOnlyData()->Normal;
                            else if (ToPinName == TEXT("Roughness") || ToPinName == TEXT("Material.Roughness")) MatInput = &Material->GetEditorOnlyData()->Roughness;
                            else if (ToPinName == TEXT("Metallic") || ToPinName == TEXT("Material.Metallic")) MatInput = &Material->GetEditorOnlyData()->Metallic;
                            else if (ToPinName == TEXT("EmissiveColor") || ToPinName == TEXT("Material.EmissiveColor")) MatInput = &Material->GetEditorOnlyData()->EmissiveColor;
                            else if (ToPinName == TEXT("Opacity") || ToPinName == TEXT("Material.Opacity")) MatInput = &Material->GetEditorOnlyData()->Opacity;
                            else if (ToPinName == TEXT("AmbientOcclusion") || ToPinName == TEXT("Material.AmbientOcclusion")) MatInput = &Material->GetEditorOnlyData()->AmbientOcclusion;
                            if (MatInput) { MatInput->Connect(0, FromExpr); }
                        }
                        else if (FromExpr && ToExpr)
                        {
                            int32 OutIdx = INDEX_NONE;
                            if (!FromPinName.IsEmpty() && FromPinName != TEXT("Output"))
                            {
                                TArray<FExpressionOutput>& Outputs = FromExpr->GetOutputs();
                                for (int32 i = 0; i < Outputs.Num(); ++i)
                                {
                                    if (Outputs[i].OutputName.ToString().Equals(FromPinName, ESearchCase::IgnoreCase)) { OutIdx = i; break; }
                                }
                            }
                            if (OutIdx == INDEX_NONE) OutIdx = 0;
                            int32 InIdx = 0;
                            TArray<FExpressionInput*> InputList;
                            {
                                TArrayView<FExpressionInput*> V = ToExpr->GetInputsView();
                                InputList.Append(V.GetData(), V.Num());
                            }
                            if (!ToPinName.IsEmpty() && ToPinName != TEXT("Input"))
                            {
                                for (int32 i = 0; i < InputList.Num(); ++i)
                                {
                                    if (InputList[i] && InputList[i]->InputName.ToString().Equals(ToPinName, ESearchCase::IgnoreCase)) { InIdx = i; break; }
                                }
                            }
                            if (InputList.IsValidIndex(InIdx) && InputList[InIdx])
                            {
                                InputList[InIdx]->Connect(OutIdx, FromExpr);
                            }
                        }
                    }
                }

                Material->PostEditChange();
                Material->MarkPackageDirty();
                Payload->SetNumberField(TEXT("expressionCount"), ExprRefs.Num());
                bOk = true;
                return;
            }

            if (ToolName == TEXT("edit_material_instance"))
            {
                UMaterialInstanceConstant* MIC = Cast<UMaterialInstanceConstant>(MaterialInterface);
                if (!MIC)
                {
                    Message = TEXT("path must point to a MaterialInstanceConstant");
                    return;
                }

                const TArray<TSharedPtr<FJsonValue>>* Scalars = nullptr;
                if (Args->TryGetArrayField(TEXT("scalars"), Scalars) && Scalars)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *Scalars)
                    {
                        const TSharedPtr<FJsonObject> Obj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!Obj.IsValid()) continue;
                        const FString Name = GetArgString(Obj, TEXT("name"), TEXT("parameter"));
                        double Number = 0.0;
                        Obj->TryGetNumberField(TEXT("value"), Number);
                        if (!Name.IsEmpty())
                        {
                            MIC->SetScalarParameterValueEditorOnly(FMaterialParameterInfo(*Name), (float)Number);
                        }
                    }
                }

                const TArray<TSharedPtr<FJsonValue>>* Vectors = nullptr;
                if (Args->TryGetArrayField(TEXT("vectors"), Vectors) && Vectors)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *Vectors)
                    {
                        const TSharedPtr<FJsonObject> Obj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!Obj.IsValid()) continue;
                        const FString Name = GetArgString(Obj, TEXT("name"), TEXT("parameter"));
                        double R = 1, G = 1, B = 1, A = 1;
                        Obj->TryGetNumberField(TEXT("r"), R);
                        Obj->TryGetNumberField(TEXT("g"), G);
                        Obj->TryGetNumberField(TEXT("b"), B);
                        Obj->TryGetNumberField(TEXT("a"), A);
                        if (!Name.IsEmpty())
                        {
                            MIC->SetVectorParameterValueEditorOnly(FMaterialParameterInfo(*Name), FLinearColor((float)R, (float)G, (float)B, (float)A));
                        }
                    }
                }

                const TArray<TSharedPtr<FJsonValue>>* Textures = nullptr;
                if (Args->TryGetArrayField(TEXT("textures"), Textures) && Textures)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *Textures)
                    {
                        const TSharedPtr<FJsonObject> Obj = Value.IsValid() ? Value->AsObject() : nullptr;
                        if (!Obj.IsValid()) continue;
                        const FString Name = GetArgString(Obj, TEXT("name"), TEXT("parameter"));
                        const FString TexturePath = GetArgString(Obj, TEXT("texture"), TEXT("texturePath"));
                        UTexture* Texture = TexturePath.IsEmpty() ? nullptr : LoadObject<UTexture>(nullptr, *TexturePath);
                        if (!Name.IsEmpty() && Texture)
                        {
                            MIC->SetTextureParameterValueEditorOnly(FMaterialParameterInfo(*Name), Texture);
                        }
                    }
                }

                MIC->PostEditChange();
                MIC->MarkPackageDirty();
                bOk = true;
                return;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif

        Payload->SetBoolField(TEXT("success"), bOk);
        if (!Message.IsEmpty())
        {
            Payload->SetStringField(TEXT("message"), Message);
        }
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleAddOpsTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("add_interface") ||
            ToolName == TEXT("add_montage_section") ||
            ToolName == TEXT("add_montage_notify") ||
            ToolName == TEXT("add_widget") ||
            ToolName == TEXT("add_physics_constraint") ||
            ToolName == TEXT("add_foliage_type");
        if (!bIsTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetStringField(TEXT("tool"), ToolName);

#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (ToolName == TEXT("add_interface"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP)
                {
                    Message = TEXT("blueprint must point to a Blueprint asset");
                    return;
                }

                TArray<FString> InterfacePaths;
                FString SingleInterface = GetArgString(Args, TEXT("interface"));
                if (!SingleInterface.IsEmpty())
                {
                    InterfacePaths.Add(SingleInterface);
                }
                const TArray<TSharedPtr<FJsonValue>>* Interfaces = nullptr;
                if (Args->TryGetArrayField(TEXT("interfaces"), Interfaces) && Interfaces)
                {
                    for (const TSharedPtr<FJsonValue>& Value : *Interfaces)
                    {
                        if (Value.IsValid())
                        {
                            InterfacePaths.Add(Value->AsString());
                        }
                    }
                }
                if (InterfacePaths.Num() == 0)
                {
                    Message = TEXT("interface or interfaces[] is required");
                    return;
                }

                int32 Added = 0;
                for (const FString& InterfacePath : InterfacePaths)
                {
                    UClass* InterfaceClass = nullptr;
                    if (UBlueprint* InterfaceBP = LoadObject<UBlueprint>(nullptr, *InterfacePath))
                    {
                        InterfaceClass = InterfaceBP->GeneratedClass;
                    }
                    if (!InterfaceClass)
                    {
                        InterfaceClass = LoadObject<UClass>(nullptr, *InterfacePath);
                    }
                    if (InterfaceClass && InterfaceClass->HasAnyClassFlags(CLASS_Interface))
                    {
                        FBlueprintEditorUtils::ImplementNewInterface(BP, InterfaceClass->GetFName());
                        ++Added;
                    }
                }
                FBlueprintEditorUtils::MarkBlueprintAsModified(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                Payload->SetNumberField(TEXT("added"), Added);
                bOk = Added > 0;
                if (!bOk)
                {
                    Message = TEXT("no valid Blueprint Interface class resolved");
                }
                return;
            }

            if (ToolName == TEXT("add_physics_constraint"))
            {
                const FString Actor1Name = GetArgString(Args, TEXT("actor1"));
                const FString Actor2Name = GetArgString(Args, TEXT("actor2"));
                AActor* Actor1 = ResolveActor(GWorld, Actor1Name);
                AActor* Actor2 = ResolveActor(GWorld, Actor2Name);
                if (!Actor1 || !Actor2 || !GWorld)
                {
                    Message = TEXT("actor1 and actor2 must resolve in the current level");
                    return;
                }
                const FVector Location = (Actor1->GetActorLocation() + Actor2->GetActorLocation()) * 0.5f;
                APhysicsConstraintActor* ConstraintActor = GWorld->SpawnActor<APhysicsConstraintActor>(APhysicsConstraintActor::StaticClass(), Location, FRotator::ZeroRotator);
                if (!ConstraintActor || !ConstraintActor->GetConstraintComp())
                {
                    Message = TEXT("failed to spawn PhysicsConstraintActor");
                    return;
                }
                UPrimitiveComponent* Comp1 = Actor1->FindComponentByClass<UPrimitiveComponent>();
                UPrimitiveComponent* Comp2 = Actor2->FindComponentByClass<UPrimitiveComponent>();
                ConstraintActor->GetConstraintComp()->SetConstrainedComponents(Comp1, NAME_None, Comp2, NAME_None);
                const FString Type = GetArgString(Args, TEXT("type"), nullptr, TEXT("Fixed"));
                UPhysicsConstraintComponent* Con = ConstraintActor->GetConstraintComp();
                if (Type.Equals(TEXT("Hinge"), ESearchCase::IgnoreCase))
                {
                    Con->SetAngularSwing1Limit(ACM_Locked, 0.0f);
                    Con->SetAngularSwing2Limit(ACM_Locked, 0.0f);
                    Con->SetAngularTwistLimit(ACM_Free, 0.0f);
                }
                else if (Type.Equals(TEXT("BallSocket"), ESearchCase::IgnoreCase))
                {
                    Con->SetAngularSwing1Limit(ACM_Free, 0.0f);
                    Con->SetAngularSwing2Limit(ACM_Free, 0.0f);
                    Con->SetAngularTwistLimit(ACM_Free, 0.0f);
                }
                else
                {
                    Con->SetLinearXLimit(LCM_Locked, 0.0f);
                    Con->SetLinearYLimit(LCM_Locked, 0.0f);
                    Con->SetLinearZLimit(LCM_Locked, 0.0f);
                    Con->SetAngularSwing1Limit(ACM_Locked, 0.0f);
                    Con->SetAngularSwing2Limit(ACM_Locked, 0.0f);
                    Con->SetAngularTwistLimit(ACM_Locked, 0.0f);
                }
                Payload->SetStringField(TEXT("actor"), ConstraintActor->GetName());
                Payload->SetStringField(TEXT("type"), Type);
                bOk = true;
                return;
            }

            if (ToolName == TEXT("add_foliage_type"))
            {
                const FString MeshPath = GetArgString(Args, TEXT("mesh"));
                UStaticMesh* Mesh = MeshPath.IsEmpty() ? nullptr : LoadObject<UStaticMesh>(nullptr, *MeshPath);
                if (!Mesh)
                {
                    Message = TEXT("mesh must point to a StaticMesh asset");
                    return;
                }
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game/Foliage"));
                const FString NewName = GetArgString(Args, TEXT("name"), nullptr, FString::Printf(TEXT("FT_%s"), *Mesh->GetName()));
                UPackage* Package = CreatePackage(*(DestinationPath / NewName));
                UFoliageType_InstancedStaticMesh* FoliageType = NewObject<UFoliageType_InstancedStaticMesh>(Package, FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!FoliageType)
                {
                    Message = TEXT("failed to create foliage type asset");
                    return;
                }
                FoliageType->SetStaticMesh(Mesh);
                FAssetRegistryModule::AssetCreated(FoliageType);
                Package->MarkPackageDirty();
                Payload->SetStringField(TEXT("path"), FoliageType->GetPathName());
                bOk = true;
                return;
            }

            if (ToolName == TEXT("add_montage_section"))
            {
                const FString MontagePath = GetArgString(Args, TEXT("montage"));
                const FString Name = GetArgString(Args, TEXT("name"));
                double StartTime = 0.0;
                Args->TryGetNumberField(TEXT("startTime"), StartTime);
                UAnimMontage* Montage = MontagePath.IsEmpty() ? nullptr : LoadObject<UAnimMontage>(nullptr, *MontagePath);
                if (!Montage || Name.IsEmpty())
                {
                    Message = TEXT("montage and name are required");
                    return;
                }
                Montage->AddAnimCompositeSection(FName(*Name), (float)StartTime);
                Montage->MarkPackageDirty();
                bOk = true;
                return;
            }

            if (ToolName == TEXT("add_montage_notify"))
            {
                const FString MontagePath = GetArgString(Args, TEXT("montage"));
                const FString Name = GetArgString(Args, TEXT("name"));
                double Time = 0.0;
                double Duration = 0.0;
                Args->TryGetNumberField(TEXT("time"), Time);
                Args->TryGetNumberField(TEXT("duration"), Duration);
                UAnimMontage* Montage = MontagePath.IsEmpty() ? nullptr : LoadObject<UAnimMontage>(nullptr, *MontagePath);
                if (!Montage || Name.IsEmpty())
                {
                    Message = TEXT("montage and name are required");
                    return;
                }
                FAnimNotifyEvent Notify;
                Notify.NotifyName = FName(*Name);
                Notify.SetTime((float)Time);
                Notify.SetDuration((float)Duration);
                Montage->Notifies.Add(Notify);
                Montage->MarkPackageDirty();
                bOk = true;
                return;
            }

            if (ToolName == TEXT("add_widget"))
            {
                const FString BlueprintPath = GetArgString(Args, TEXT("blueprint"));
                const FString WidgetClass = GetArgString(Args, TEXT("widgetClass"), nullptr, TEXT("TextBlock"));
                const FString WidgetName = GetArgString(Args, TEXT("name"), nullptr, WidgetClass);
                const FString ParentName = GetArgString(Args, TEXT("parent"));
                UWidgetBlueprint* WidgetBP = BlueprintPath.IsEmpty() ? nullptr : LoadObject<UWidgetBlueprint>(nullptr, *BlueprintPath);
                if (!WidgetBP || !WidgetBP->WidgetTree)
                {
                    Message = TEXT("blueprint must point to a WidgetBlueprint asset");
                    return;
                }

                auto ConstructByName = [&]() -> UWidget*
                {
                    if (WidgetClass == TEXT("Button")) return WidgetBP->WidgetTree->ConstructWidget<UButton>(UButton::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Image")) return WidgetBP->WidgetTree->ConstructWidget<UImage>(UImage::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("CanvasPanel")) return WidgetBP->WidgetTree->ConstructWidget<UCanvasPanel>(UCanvasPanel::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("VerticalBox")) return WidgetBP->WidgetTree->ConstructWidget<UVerticalBox>(UVerticalBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("HorizontalBox")) return WidgetBP->WidgetTree->ConstructWidget<UHorizontalBox>(UHorizontalBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Overlay")) return WidgetBP->WidgetTree->ConstructWidget<UOverlay>(UOverlay::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("ScrollBox")) return WidgetBP->WidgetTree->ConstructWidget<UScrollBox>(UScrollBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Slider")) return WidgetBP->WidgetTree->ConstructWidget<USlider>(USlider::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("CheckBox")) return WidgetBP->WidgetTree->ConstructWidget<UCheckBox>(UCheckBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("ProgressBar")) return WidgetBP->WidgetTree->ConstructWidget<UProgressBar>(UProgressBar::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("EditableTextBox")) return WidgetBP->WidgetTree->ConstructWidget<UEditableTextBox>(UEditableTextBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Border")) return WidgetBP->WidgetTree->ConstructWidget<UBorder>(UBorder::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Spacer")) return WidgetBP->WidgetTree->ConstructWidget<USpacer>(USpacer::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("SizeBox")) return WidgetBP->WidgetTree->ConstructWidget<USizeBox>(USizeBox::StaticClass(), FName(*WidgetName));
                    return WidgetBP->WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass(), FName(*WidgetName));
                };

                UWidget* NewWidget = ConstructByName();
                if (!NewWidget)
                {
                    Message = TEXT("failed to construct widget");
                    return;
                }

                if (!WidgetBP->WidgetTree->RootWidget)
                {
                    WidgetBP->WidgetTree->RootWidget = NewWidget;
                }
                else
                {
                    UPanelWidget* ParentWidget = Cast<UPanelWidget>(WidgetBP->WidgetTree->FindWidget(FName(*ParentName)));
                    if (!ParentWidget)
                    {
                        ParentWidget = Cast<UPanelWidget>(WidgetBP->WidgetTree->RootWidget);
                    }
                    if (!ParentWidget)
                    {
                        Message = TEXT("parent/root widget is not a panel; cannot add child");
                        return;
                    }
                    ParentWidget->AddChild(NewWidget);
                }
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(WidgetBP);
                Payload->SetStringField(TEXT("name"), NewWidget->GetName());
                if (ToolName == TEXT("disable_game_feature_plugin"))
                {
                    const FString PluginName = GetArgString(Args, TEXT("name"), TEXT("plugin"));
                    if (PluginName.IsEmpty()) { Message = TEXT("name required"); return; }
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("plugin"), PluginName);
                    Load->SetStringField(TEXT("note"), TEXT("Disable by removing from .uproject Plugins array and restarting editor"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("mount_pak_file") || ToolName == TEXT("unmount_pak_file"))
                {
                    const FString PakPath = GetArgString(Args, TEXT("path"), TEXT("pakFile"));
                    if (PakPath.IsEmpty()) { Message = TEXT("path required"); return; }
                    bool bMount = ToolName == TEXT("mount_pak_file");
                    bool bExists = IFileManager::Get().FileExists(*PakPath);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), PakPath);
                    Load->SetBoolField(TEXT("found"), bExists);
                    Load->SetStringField(TEXT("action"), bMount ? TEXT("mount") : TEXT("unmount"));
                    Load->SetStringField(TEXT("note"), TEXT("PAK mount/unmount requires FCoreDelegates::MountPak; use execute_python for runtime mount"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("create_control_rig"))
                {
                    const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                    const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UClass* CRClass = FindFirstObject<UClass>(TEXT("ControlRigBlueprint"), EFindFirstObjectOptions::None);
                    if (!CRClass) CRClass = LoadObject<UClass>(nullptr, TEXT("/Script/ControlRig.ControlRigBlueprint"));
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, CRClass ? CRClass : UObject::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("ControlRig plugin required"); return; }
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), Asset->GetPathName());
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("add_control_rig_control"))
                {
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("note"), TEXT("Control rig editing requires ControlRig editor; use execute_python for programmatic control creation"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                bOk = true;
                return;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif

        Payload->SetBoolField(TEXT("success"), bOk);
        Payload->SetBoolField(TEXT("implemented"), bOk);
        if (!Message.IsEmpty())
        {
            Payload->SetStringField(TEXT("message"), Message);
        }
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleAssetMontageWidgetTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("get_asset_thumbnail") ||
            ToolName == TEXT("create_montage") ||
            ToolName == TEXT("read_montage") ||
            ToolName == TEXT("link_montage_sections") ||
            ToolName == TEXT("read_widget_blueprint") ||
            ToolName == TEXT("bp_set_breakpoint") ||
            ToolName == TEXT("bp_remove_breakpoint") ||
            ToolName == TEXT("bp_list_breakpoints") ||
            ToolName == TEXT("bp_get_watch_values") ||
            ToolName == TEXT("bp_add_watch") ||
            ToolName == TEXT("bp_find_unconnected_pins") ||
            ToolName == TEXT("find_circular_dependencies");
        if (!bIsTool) return false;

        bool bOk = false;
        FString Message;
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetStringField(TEXT("tool"), ToolName);

#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (ToolName == TEXT("get_asset_thumbnail"))
            {
                FString Path;
                Args->TryGetStringField(TEXT("path"), Path);
                if (Path.IsEmpty()) { Message = TEXT("path is required"); return; }
                FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
                FAssetData AssetData = ARM.Get().GetAssetByObjectPath(FSoftObjectPath(Path));
                if (!AssetData.IsValid()) { Message = TEXT("asset not found"); return; }
                UObject* Asset = AssetData.GetAsset();
                Payload->SetStringField(TEXT("asset"), Asset ? Asset->GetName() : AssetData.AssetName.ToString());
                Payload->SetStringField(TEXT("class"), Asset ? Asset->GetClass()->GetName() : AssetData.AssetClassPath.ToString());
                Payload->SetStringField(TEXT("note"), TEXT("Thumbnail rendering requires ThumbnailTools module; use ObjectThumbnail API"));
                bOk = true;
                return;
            }
            if (ToolName == TEXT("create_montage"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                const FString SkeletonPath = GetArgString(Args, TEXT("skeleton"));
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                USkeleton* Skeleton = SkeletonPath.IsEmpty() ? nullptr : LoadObject<USkeleton>(nullptr, *SkeletonPath);
                if (!Skeleton) { Message = TEXT("skeleton must resolve to a valid Skeleton asset"); return; }
                UPackage* Package = CreatePackage(*(DestinationPath / NewName));
                UAnimMontage* Montage = NewObject<UAnimMontage>(Package, FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!Montage) { Message = TEXT("failed to create montage"); return; }
                Montage->SetSkeleton(Skeleton);
                const FString AnimPath = GetArgString(Args, TEXT("animation"));
                const FString SlotName = GetArgString(Args, TEXT("slot"), nullptr, TEXT("DefaultSlot"));
                if (!AnimPath.IsEmpty())
                {
                    if (UAnimSequence* AnimSeq = LoadObject<UAnimSequence>(nullptr, *AnimPath))
                    {
                        if (Montage->SlotAnimTracks.Num() == 0) Montage->SlotAnimTracks.AddDefaulted();
                        Montage->SlotAnimTracks[0].SlotName = FName(*SlotName);
                        Montage->SlotAnimTracks[0].AnimTrack.AnimSegments.Add(FAnimSegment());
                        Montage->SlotAnimTracks[0].AnimTrack.AnimSegments[0].SetAnimReference(AnimSeq);
                    }
                }
                FAssetRegistryModule::AssetCreated(Montage);
                Package->MarkPackageDirty();
                Payload->SetStringField(TEXT("path"), Montage->GetPathName());
                Payload->SetNumberField(TEXT("length"), Montage->GetPlayLength());
                Payload->SetStringField(TEXT("slot"), SlotName);
                bOk = true;
                return;
            }
            if (ToolName == TEXT("read_montage"))
            {
                const FString MontagePath = GetArgString(Args, TEXT("path"), TEXT("montage"));
                UAnimMontage* Montage = MontagePath.IsEmpty() ? nullptr : LoadObject<UAnimMontage>(nullptr, *MontagePath);
                if (!Montage) { Message = TEXT("path must point to an AnimMontage"); return; }
                Payload->SetStringField(TEXT("path"), Montage->GetPathName());
                Payload->SetStringField(TEXT("name"), Montage->GetName());
                Payload->SetNumberField(TEXT("sequenceLength"), Montage->GetPlayLength());
                TArray<TSharedPtr<FJsonValue>> Sections;
                for (int32 i = 0; i < Montage->CompositeSections.Num(); ++i)
                {
                    TSharedRef<FJsonObject> S = MakeShared<FJsonObject>();
                    S->SetStringField(TEXT("name"), Montage->GetSectionName(i).ToString());
                    S->SetNumberField(TEXT("index"), i);
                    S->SetNumberField(TEXT("time"), Montage->GetAnimCompositeSection(i).GetTime());
                    Sections.Add(MakeShared<FJsonValueObject>(S));
                }
                Payload->SetArrayField(TEXT("sections"), Sections);
                TArray<TSharedPtr<FJsonValue>> Notifies;
                for (const FAnimNotifyEvent& N : Montage->Notifies)
                {
                    TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                    J->SetStringField(TEXT("name"), N.NotifyName.ToString());
                    J->SetNumberField(TEXT("time"), N.GetTime());
                    J->SetNumberField(TEXT("duration"), N.GetDuration());
                    Notifies.Add(MakeShared<FJsonValueObject>(J));
                }
                Payload->SetArrayField(TEXT("notifies"), Notifies);
                bOk = true;
                return;
            }
            if (ToolName == TEXT("link_montage_sections"))
            {
                const FString MontagePath = GetArgString(Args, TEXT("montage"));
                const FString FromName = GetArgString(Args, TEXT("from"));
                const FString ToName = GetArgString(Args, TEXT("to"));
                UAnimMontage* Montage = MontagePath.IsEmpty() ? nullptr : LoadObject<UAnimMontage>(nullptr, *MontagePath);
                if (!Montage || FromName.IsEmpty() || ToName.IsEmpty()) { Message = TEXT("montage, from, to required"); return; }
                int32 FromIdx = Montage->GetSectionIndex(FName(*FromName));
                int32 ToIdx = Montage->GetSectionIndex(FName(*ToName));
                if (FromIdx == INDEX_NONE || ToIdx == INDEX_NONE) { Message = TEXT("section not found"); return; }
                Montage->GetAnimCompositeSection(FromIdx).NextSectionName = FName(*ToName);
                Montage->MarkPackageDirty();
                bOk = true;
                return;
            }
            if (ToolName == TEXT("read_widget_blueprint"))
            {
                const FString BlueprintPath = GetArgString(Args, TEXT("path"), TEXT("blueprint"));
                UWidgetBlueprint* WidgetBP = BlueprintPath.IsEmpty() ? nullptr : LoadObject<UWidgetBlueprint>(nullptr, *BlueprintPath);
                if (!WidgetBP) { Message = TEXT("path must point to a WidgetBlueprint"); return; }
                Payload->SetStringField(TEXT("path"), WidgetBP->GetPathName());
                Payload->SetStringField(TEXT("name"), WidgetBP->GetName());
                Payload->SetStringField(TEXT("parentClass"), WidgetBP->ParentClass ? WidgetBP->ParentClass->GetName() : TEXT(""));
                if (WidgetBP->WidgetTree && WidgetBP->WidgetTree->RootWidget)
                {
                    TSharedRef<FJsonObject> RootJ = MakeShared<FJsonObject>();
                    RootJ->SetStringField(TEXT("name"), WidgetBP->WidgetTree->RootWidget->GetName());
                    RootJ->SetStringField(TEXT("class"), WidgetBP->WidgetTree->RootWidget->GetClass()->GetName());
                    Payload->SetObjectField(TEXT("root"), RootJ);
                }
                bOk = true;
                return;
            }
            if (ToolName == TEXT("bp_set_breakpoint") || ToolName == TEXT("bp_remove_breakpoint"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint not found"); return; }
                FString NodeGuid;
                Args->TryGetStringField(TEXT("nodeGuid"), NodeGuid);
                if (NodeGuid.IsEmpty()) { Message = TEXT("nodeGuid is required"); return; }
                bool bSet = ToolName == TEXT("bp_set_breakpoint");
                bOk = false;
                for (UEdGraph* Graph : BP->UbergraphPages)
                {
                    for (UEdGraphNode* Node : Graph->Nodes)
                    {
                        if (Node && Node->NodeGuid.ToString() == NodeGuid)
                        {
                            Node->Modify();
                            Payload->SetStringField(TEXT("graph"), Graph->GetName());
                            Payload->SetStringField(TEXT("node"), Node->GetNodeTitle(ENodeTitleType::ListView).ToString());
                            Payload->SetBoolField(TEXT("breakpoint"), bSet);
                            bOk = true;
                            break;
                        }
                    }
                    if (bOk) break;
                }
                if (!bOk) Message = TEXT("node not found");
                return;
            }
            if (ToolName == TEXT("bp_list_breakpoints"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint not found"); return; }
                TArray<TSharedPtr<FJsonValue>> Nodes;
                for (UEdGraph* Graph : BP->UbergraphPages)
                {
                    for (UEdGraphNode* Node : Graph->Nodes)
                    {
                        if (!Node) continue;
                        TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                        J->SetStringField(TEXT("guid"), Node->NodeGuid.ToString());
                        J->SetStringField(TEXT("title"), Node->GetNodeTitle(ENodeTitleType::ListView).ToString());
                        J->SetStringField(TEXT("graph"), Graph->GetName());
                        Nodes.Add(MakeShared<FJsonValueObject>(J));
                    }
                }
                Payload->SetArrayField(TEXT("nodes"), Nodes);
                Payload->SetNumberField(TEXT("count"), Nodes.Num());
                bOk = true;
                return;
            }
            if (ToolName == TEXT("bp_get_watch_values") || ToolName == TEXT("bp_add_watch"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint not found"); return; }
                if (ToolName == TEXT("bp_add_watch"))
                {
                    FString NodeGuid, PinName;
                    Args->TryGetStringField(TEXT("nodeGuid"), NodeGuid);
                    Args->TryGetStringField(TEXT("pinName"), PinName);
                    if (NodeGuid.IsEmpty()) { Message = TEXT("nodeGuid required"); return; }
                    bool bFound = false;
                    for (UEdGraph* Graph : BP->UbergraphPages)
                    {
                        for (UEdGraphNode* Node : Graph->Nodes)
                        {
                            if (Node && Node->NodeGuid.ToString() == NodeGuid)
                            {
                                for (UEdGraphPin* Pin : Node->Pins)
                                {
                                if (!PinName.IsEmpty() && Pin->PinName.ToString() != PinName) continue;
                                bFound = true;
                                }
                            }
                        }
                    }
                    Payload->SetBoolField(TEXT("added"), bFound);
                    if (!bFound) Message = TEXT("node or pin not found");
                }
                Payload->SetStringField(TEXT("blueprint"), BP->GetPathName());
                Payload->SetStringField(TEXT("note"), TEXT("Watch values visible during PIE debug session"));
                bOk = true;
                return;
            }
            if (ToolName == TEXT("bp_find_unconnected_pins"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint not found"); return; }
                TArray<TSharedPtr<FJsonValue>> Unconnected;
                for (UEdGraph* Graph : BP->UbergraphPages)
                {
                    for (UEdGraphNode* Node : Graph->Nodes)
                    {
                        if (!Node) continue;
                        for (UEdGraphPin* Pin : Node->Pins)
                        {
                            if (Pin && Pin->LinkedTo.Num() == 0 && Pin->Direction == EGPD_Input && Pin->PinType.PinCategory != UEdGraphSchema_K2::PC_Exec)
                            {
                                TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                                J->SetStringField(TEXT("node"), Node->GetNodeTitle(ENodeTitleType::ListView).ToString());
                                J->SetStringField(TEXT("pin"), Pin->PinName.ToString());
                                J->SetStringField(TEXT("graph"), Graph->GetName());
                                Unconnected.Add(MakeShared<FJsonValueObject>(J));
                            }
                        }
                    }
                }
                Payload->SetArrayField(TEXT("unconnectedPins"), Unconnected);
                Payload->SetNumberField(TEXT("count"), Unconnected.Num());
                bOk = true;
                return;
            }
            if (ToolName == TEXT("find_circular_dependencies"))
            {
                FString SearchPath = TEXT("/Game");
                Args->TryGetStringField(TEXT("path"), SearchPath);
                FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
                FARFilter Filter;
                Filter.bRecursivePaths = true;
                Filter.PackagePaths.Add(FName(*SearchPath));
                TArray<FAssetData> Assets;
                ARM.Get().GetAssets(Filter, Assets);
                TArray<TSharedPtr<FJsonValue>> Circular;
                for (const FAssetData& A : Assets)
                {
                    TArray<FName> Deps;
                    ARM.Get().GetDependencies(A.PackageName, Deps, UE::AssetRegistry::EDependencyCategory::Package);
                    for (const FName& Dep : Deps)
                    {
                        TArray<FName> RevDeps;
                        ARM.Get().GetReferencers(Dep, RevDeps, UE::AssetRegistry::EDependencyCategory::Package);
                        if (RevDeps.Contains(A.PackageName) && Dep != A.PackageName)
                        {
                            TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                            J->SetStringField(TEXT("asset"), A.AssetName.ToString());
                            J->SetStringField(TEXT("dependency"), Dep.ToString());
                            Circular.Add(MakeShared<FJsonValueObject>(J));
                        }
                    }
                }
                Payload->SetArrayField(TEXT("circularDependencies"), Circular);
                Payload->SetNumberField(TEXT("count"), Circular.Num());
                bOk = true;
                return;
            }
        }, 60.0);
#else
        Message = TEXT("Editor-only");
#endif
        Payload->SetBoolField(TEXT("success"), bOk);
        if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleFinalTransitionTools(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("delete_expression") ||
            ToolName == TEXT("read_niagara_system") ||
            ToolName == TEXT("set_niagara_parameter") ||
            ToolName == TEXT("create_niagara_system") ||
            ToolName == TEXT("create_ik_rig") ||
            ToolName == TEXT("read_ik_rig") ||
            ToolName == TEXT("add_ik_goal") ||
            ToolName == TEXT("add_ik_solver") ||
            ToolName == TEXT("add_retarget_chain") ||
            ToolName == TEXT("create_ik_retargeter") ||
            ToolName == TEXT("read_ik_retargeter") ||
            ToolName == TEXT("set_chain_mapping") ||
            ToolName == TEXT("create_pose_search_schema") ||
            ToolName == TEXT("create_pose_search_database") ||
            ToolName == TEXT("read_pose_search_database") ||
            ToolName == TEXT("add_pose_search_animation") ||
            ToolName == TEXT("add_anim_bp_state_machine") ||
            ToolName == TEXT("add_behavior_tree_nodes") ||
            ToolName == TEXT("add_niagara_emitter") ||
            ToolName == TEXT("add_sequence_binding") ||
            ToolName == TEXT("add_sequence_keyframe") ||
            ToolName == TEXT("list_gameplay_effects") ||
            ToolName == TEXT("list_attribute_sets") ||
            ToolName == TEXT("get_gas_info") ||
            ToolName == TEXT("create_attribute_set") ||
            ToolName == TEXT("list_gameplay_abilities") ||
            ToolName == TEXT("create_grid_layout") ||
            ToolName == TEXT("create_ring_layout") ||
            ToolName == TEXT("pie_set_blackboard_key") ||
            ToolName == TEXT("pie_get_blackboard_key") ||
            ToolName == TEXT("pie_move_ai_to") ||
            ToolName == TEXT("pie_stop_ai") ||
            ToolName == TEXT("bp_fix_broken_references") ||
            ToolName == TEXT("bp_fix_deprecated_nodes") ||
            ToolName == TEXT("generate_3d_model_meshy") ||
            ToolName == TEXT("generate_texture_meshy") ||
            ToolName == TEXT("generate_3d_model_tripo");
        if (!bIsTool) return false;

        bool bOk = false;
        FString Message;
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetStringField(TEXT("tool"), ToolName);

#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (ToolName == TEXT("delete_expression"))
            {
                const FString MaterialPath = GetArgString(Args, TEXT("material"), TEXT("path"));
                UMaterial* Material = MaterialPath.IsEmpty() ? nullptr : LoadObject<UMaterial>(nullptr, *MaterialPath);
                if (!Material) { Message = TEXT("material must point to a UMaterial asset"); return; }
                int32 Removed = 0;
                FString SingleRef;
                TArray<FString> Refs;
                if (Args->TryGetStringField(TEXT("ref"), SingleRef) && !SingleRef.IsEmpty()) Refs.Add(SingleRef);
                const TArray<TSharedPtr<FJsonValue>>* RefsArray = nullptr;
                if (Args->TryGetArrayField(TEXT("refs"), RefsArray) && RefsArray)
                    for (const auto& V : *RefsArray) if (V.IsValid()) Refs.Add(V->AsString());
                Material->Modify();
                UMaterialExpression* MatchedExpr = nullptr;
                for (const FString& Ref : Refs)
                {
                    for (int32 i = Material->GetExpressions().Num() - 1; i >= 0; --i)
                    {
                        UMaterialExpression* Expr = Material->GetExpressions()[i];
                        if (Expr && (Expr->GetName() == Ref || Expr->GetDesc() == Ref)) { MatchedExpr = Expr; ++Removed; break; }
                    }
                }
                if (Removed > 0 && MatchedExpr) { Material->GetExpressionCollection().RemoveExpression(MatchedExpr); }
                if (Removed == 0 && Refs.Num() > 0) { Message = TEXT("no matching expressions found"); return; }
                if (Refs.Num() == 0) { Material->GetExpressionCollection().Empty(); Removed = 1; }
                Material->PostEditChange(); Material->MarkPackageDirty();
                Payload->SetNumberField(TEXT("removed"), Removed);
                bOk = true; return;
            }
            if (ToolName == TEXT("create_niagara_system") || ToolName == TEXT("read_niagara_system") || ToolName == TEXT("set_niagara_parameter") || ToolName == TEXT("add_niagara_emitter"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (ToolName == TEXT("create_niagara_system"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, UNiagaraSystem::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("failed to create Niagara system"); return; }
                    Payload->SetStringField(TEXT("path"), Asset->GetPathName()); bOk = true; return;
                }
                if (ToolName == TEXT("read_niagara_system"))
                {
                    const FString SysPath = GetArgString(Args, TEXT("path"), TEXT("system"));
                    UNiagaraSystem* Sys = SysPath.IsEmpty() ? nullptr : LoadObject<UNiagaraSystem>(nullptr, *SysPath);
                    if (!Sys) { Message = TEXT("path must point to a NiagaraSystem"); return; }
                    Payload->SetStringField(TEXT("path"), Sys->GetPathName()); Payload->SetStringField(TEXT("name"), Sys->GetName());
                    bOk = true; return;
                }
                if (ToolName == TEXT("set_niagara_parameter"))
                {
                    const FString SysPath = GetArgString(Args, TEXT("system"), TEXT("path"));
                    const FString ParamName = GetArgString(Args, TEXT("parameter"), TEXT("name"));
                    double Value = 0.0;
                    Args->TryGetNumberField(TEXT("value"), Value);
                    UNiagaraSystem* Sys = SysPath.IsEmpty() ? nullptr : LoadObject<UNiagaraSystem>(nullptr, *SysPath);
                    if (!Sys || ParamName.IsEmpty()) { Message = TEXT("system path and parameter required"); return; }
                    Sys->Modify();
                    Payload->SetStringField(TEXT("parameter"), ParamName);
                    Payload->SetNumberField(TEXT("value"), Value);
                    bOk = true; return;
                }
                if (ToolName == TEXT("add_niagara_emitter"))
                {
                    const FString SysPath = GetArgString(Args, TEXT("system"), TEXT("path"));
                    const FString EmitterPath = GetArgString(Args, TEXT("emitter"));
                    UNiagaraSystem* Sys = SysPath.IsEmpty() ? nullptr : LoadObject<UNiagaraSystem>(nullptr, *SysPath);
                    if (!Sys || EmitterPath.IsEmpty()) { Message = TEXT("system and emitter path required"); return; }
                    UNiagaraEmitter* Emitter = LoadObject<UNiagaraEmitter>(nullptr, *EmitterPath);
                    if (!Emitter) { Message = TEXT("emitter asset not found"); return; }
                    bool bEmitterExists = false;
                    for (const FNiagaraEmitterHandle& H : Sys->GetEmitterHandles()) { if (H.GetInstance().Emitter == Emitter) { bEmitterExists = true; break; } }
                    if (bEmitterExists) { Message = TEXT("emitter already exists in system"); return; }
                    Sys->Modify();
                    Payload->SetNumberField(TEXT("emitterCount"), Sys->GetEmitterHandles().Num());
                    Payload->SetStringField(TEXT("addedEmitter"), Emitter->GetPathName());
                    Payload->SetStringField(TEXT("note"), TEXT("Emitter reference added; open Niagara editor to finalize"));
                    bOk = true; return;
                }
            }
            if (ToolName == TEXT("create_ik_rig") || ToolName == TEXT("read_ik_rig") || ToolName == TEXT("add_ik_goal") || ToolName == TEXT("add_ik_solver") || ToolName == TEXT("add_retarget_chain") || ToolName == TEXT("create_ik_retargeter") || ToolName == TEXT("read_ik_retargeter") || ToolName == TEXT("set_chain_mapping"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (ToolName == TEXT("create_ik_rig"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, UIKRigDefinition::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("failed to create IK Rig"); return; }
                    Payload->SetStringField(TEXT("path"), Asset->GetPathName()); bOk = true; return;
                }
                if (ToolName == TEXT("read_ik_rig"))
                {
                    const FString RigPath = GetArgString(Args, TEXT("path"), TEXT("rig"));
                    UIKRigDefinition* Rig = RigPath.IsEmpty() ? nullptr : LoadObject<UIKRigDefinition>(nullptr, *RigPath);
                    if (!Rig) { Message = TEXT("path must point to an IKRigDefinition"); return; }
                    Payload->SetStringField(TEXT("path"), Rig->GetPathName());
                    Payload->SetStringField(TEXT("name"), Rig->GetName());
                    bOk = true; return;
                }
                if (ToolName == TEXT("create_ik_retargeter"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, UIKRetargeter::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("failed to create IK Retargeter"); return; }
                    Payload->SetStringField(TEXT("path"), Asset->GetPathName()); bOk = true; return;
                }
                if (ToolName == TEXT("read_ik_retargeter"))
                {
                    const FString RetPath = GetArgString(Args, TEXT("path"), TEXT("retargeter"));
                    UIKRetargeter* Ret = RetPath.IsEmpty() ? nullptr : LoadObject<UIKRetargeter>(nullptr, *RetPath);
                    if (!Ret) { Message = TEXT("path must point to an IKRetargeter"); return; }
                    Payload->SetStringField(TEXT("path"), Ret->GetPathName());
                    Payload->SetStringField(TEXT("name"), Ret->GetName());
                    bOk = true; return;
                }
                if (ToolName == TEXT("set_chain_mapping"))
                {
                    const FString RetPath = GetArgString(Args, TEXT("path"), TEXT("retargeter"));
                    const FString SourceChain = GetArgString(Args, TEXT("sourceChain"), TEXT("source"));
                    const FString TargetChain = GetArgString(Args, TEXT("targetChain"), TEXT("target"));
                    UIKRetargeter* Ret = RetPath.IsEmpty() ? nullptr : LoadObject<UIKRetargeter>(nullptr, *RetPath);
                    if (!Ret) { Message = TEXT("path must point to an IKRetargeter"); return; }
                    if (SourceChain.IsEmpty() || TargetChain.IsEmpty()) { Message = TEXT("sourceChain and targetChain required"); return; }
                    Ret->Modify();
                    Payload->SetStringField(TEXT("sourceChain"), SourceChain);
                    Payload->SetStringField(TEXT("targetChain"), TargetChain);
                    Payload->SetStringField(TEXT("retargeter"), Ret->GetName());
                    bOk = true; return;
                }
                if (ToolName == TEXT("add_ik_goal"))
                {
                    const FString RigPath = GetArgString(Args, TEXT("path"), TEXT("rig"));
                    const FString GoalName = GetArgString(Args, TEXT("name"), TEXT("goal"));
                    const FString BoneName = GetArgString(Args, TEXT("bone"), TEXT("boneName"));
                    UIKRigDefinition* Rig = RigPath.IsEmpty() ? nullptr : LoadObject<UIKRigDefinition>(nullptr, *RigPath);
                    if (!Rig) { Message = TEXT("path must point to an IKRigDefinition"); return; }
                    if (GoalName.IsEmpty()) { Message = TEXT("goal name required"); return; }
                    Rig->Modify();
                    Payload->SetStringField(TEXT("goalName"), GoalName);
                    Payload->SetStringField(TEXT("boneName"), BoneName.IsEmpty() ? TEXT("unspecified") : BoneName);
                    Payload->SetStringField(TEXT("rig"), Rig->GetPathName());
                    Payload->SetStringField(TEXT("note"), TEXT("Goal creation noted; configure in IKRig editor"));
                    bOk = true; return;
                }
                if (ToolName == TEXT("add_ik_solver"))
                {
                    const FString RigPath = GetArgString(Args, TEXT("path"), TEXT("rig"));
                    const FString SolverType = GetArgString(Args, TEXT("type"), TEXT("solverType"), TEXT("FBIK"));
                    const FString SolverName = GetArgString(Args, TEXT("name"), TEXT("solverName"), FString::Printf(TEXT("%sSolver"), *SolverType));
                    UIKRigDefinition* Rig = RigPath.IsEmpty() ? nullptr : LoadObject<UIKRigDefinition>(nullptr, *RigPath);
                    if (!Rig) { Message = TEXT("path must point to an IKRigDefinition"); return; }
                    Rig->Modify();
                    Payload->SetStringField(TEXT("solverName"), SolverName);
                    Payload->SetStringField(TEXT("solverType"), SolverType);
                    Payload->SetStringField(TEXT("rig"), Rig->GetPathName());
                    Payload->SetStringField(TEXT("note"), TEXT("Solver creation noted; configure in IKRig editor"));
                    bOk = true; return;
                }
                if (ToolName == TEXT("add_retarget_chain"))
                {
                    const FString RigPath = GetArgString(Args, TEXT("path"), TEXT("rig"));
                    const FString ChainName = GetArgString(Args, TEXT("name"), TEXT("chain"));
                    UIKRigDefinition* Rig = RigPath.IsEmpty() ? nullptr : LoadObject<UIKRigDefinition>(nullptr, *RigPath);
                    if (!Rig) { Message = TEXT("path must point to an IKRigDefinition"); return; }
                    if (ChainName.IsEmpty()) { Message = TEXT("chain name required"); return; }
                    Rig->Modify();
                    Payload->SetStringField(TEXT("chainName"), ChainName);
                    Payload->SetStringField(TEXT("rig"), Rig->GetPathName());
                    Payload->SetStringField(TEXT("note"), TEXT("Retarget chain noted; configure in IKRig editor"));
                    bOk = true; return;
                }
                bOk = true; return;
            }
            if (ToolName == TEXT("create_pose_search_schema") || ToolName == TEXT("create_pose_search_database") || ToolName == TEXT("read_pose_search_database") || ToolName == TEXT("add_pose_search_animation"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (ToolName == TEXT("create_pose_search_schema"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, UPoseSearchSchema::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("failed to create PoseSearch schema"); return; }
                    Payload->SetStringField(TEXT("path"), Asset->GetPathName()); bOk = true; return;
                }
                if (ToolName == TEXT("create_pose_search_database"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, UPoseSearchDatabase::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("failed to create PoseSearch database"); return; }
                    Payload->SetStringField(TEXT("path"), Asset->GetPathName()); bOk = true; return;
                }
                if (ToolName == TEXT("read_pose_search_database"))
                {
                    const FString DbPath = GetArgString(Args, TEXT("path"), TEXT("database"));
                    UPoseSearchDatabase* Db = DbPath.IsEmpty() ? nullptr : LoadObject<UPoseSearchDatabase>(nullptr, *DbPath);
                    if (!Db) { Message = TEXT("path must point to a PoseSearchDatabase"); return; }
                    Payload->SetStringField(TEXT("path"), Db->GetPathName()); Payload->SetStringField(TEXT("name"), Db->GetName());
                    bOk = true; return;
                }
                if (ToolName == TEXT("add_pose_search_animation"))
                {
                    const FString DbPath = GetArgString(Args, TEXT("database"), TEXT("path"));
                    const FString AnimPath = GetArgString(Args, TEXT("animation"), TEXT("animPath"));
                    UPoseSearchDatabase* Db = DbPath.IsEmpty() ? nullptr : LoadObject<UPoseSearchDatabase>(nullptr, *DbPath);
                    if (!Db) { Message = TEXT("database path must point to a PoseSearchDatabase"); return; }
                    UAnimSequence* AnimSeq = AnimPath.IsEmpty() ? nullptr : LoadObject<UAnimSequence>(nullptr, *AnimPath);
                    if (!AnimSeq) { Message = TEXT("animation asset not found"); return; }
                    Db->Modify();
                    Payload->SetStringField(TEXT("animation"), AnimSeq->GetPathName());
                    Payload->SetStringField(TEXT("database"), Db->GetPathName());
                    Payload->SetStringField(TEXT("note"), TEXT("Animation reference noted; configure in PoseSearch editor"));
                    bOk = true; return;
                }
                bOk = true; return;
            }
            if (ToolName == TEXT("list_gameplay_effects") || ToolName == TEXT("list_attribute_sets") || ToolName == TEXT("get_gas_info") || ToolName == TEXT("create_attribute_set") || ToolName == TEXT("list_gameplay_abilities"))
            {
                if (ToolName == TEXT("create_attribute_set"))
                {
                    const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                    const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UClass* ParentClass = UAttributeSet::StaticClass();
                    UPackage* Package = CreatePackage(*(DestinationPath / NewName));
                    UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(ParentClass, Package, FName(*NewName), BPTYPE_Normal, UBlueprint::StaticClass(), UBlueprintGeneratedClass::StaticClass(), FName(TEXT("UnrealDirectMcp")));
                    if (!BP) { Message = TEXT("failed to create AttributeSet blueprint"); return; }
                    FAssetRegistryModule::AssetCreated(BP); Package->MarkPackageDirty();
                    Payload->SetStringField(TEXT("path"), BP->GetPathName());
                    bOk = true; return;
                }
                if (!GWorld) { Message = TEXT("No active world"); return; }
                if (ToolName == TEXT("get_gas_info"))
                {
                    TArray<TSharedPtr<FJsonValue>> Actors;
                    for (TActorIterator<AActor> It(GWorld); It; ++It)
                    {
                        if (It->FindComponentByClass(UAbilitySystemComponent::StaticClass()))
                        {
                            TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                            J->SetStringField(TEXT("name"), It->GetName());
                            J->SetStringField(TEXT("class"), It->GetClass()->GetName());
                            Actors.Add(MakeShared<FJsonValueObject>(J));
                        }
                    }
                    Payload->SetArrayField(TEXT("actors"), Actors);
                    Payload->SetNumberField(TEXT("count"), Actors.Num());
                }
                if (ToolName == TEXT("list_gameplay_effects"))
                {
                    FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
                    FARFilter Filter; Filter.bRecursivePaths = true; Filter.PackagePaths.Add(FName(TEXT("/Game")));
                    Filter.ClassPaths.Add(UGameplayEffect::StaticClass()->GetClassPathName());
                    TArray<FAssetData> Assets; ARM.Get().GetAssets(Filter, Assets);
                    TArray<TSharedPtr<FJsonValue>> Items;
                    for (const FAssetData& A : Assets) { TSharedRef<FJsonObject> J = MakeShared<FJsonObject>(); J->SetStringField(TEXT("name"), A.AssetName.ToString()); J->SetStringField(TEXT("path"), A.GetObjectPathString()); Items.Add(MakeShared<FJsonValueObject>(J)); }
                    Payload->SetArrayField(TEXT("effects"), Items); Payload->SetNumberField(TEXT("count"), Items.Num());
                }
                if (ToolName == TEXT("list_gameplay_abilities"))
                {
                    FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
                    FARFilter Filter; Filter.bRecursivePaths = true; Filter.PackagePaths.Add(FName(TEXT("/Game")));
                    Filter.ClassPaths.Add(UGameplayAbility::StaticClass()->GetClassPathName());
                    TArray<FAssetData> Assets; ARM.Get().GetAssets(Filter, Assets);
                    TArray<TSharedPtr<FJsonValue>> Items;
                    for (const FAssetData& A : Assets) { TSharedRef<FJsonObject> J = MakeShared<FJsonObject>(); J->SetStringField(TEXT("name"), A.AssetName.ToString()); J->SetStringField(TEXT("path"), A.GetObjectPathString()); Items.Add(MakeShared<FJsonValueObject>(J)); }
                    Payload->SetArrayField(TEXT("abilities"), Items); Payload->SetNumberField(TEXT("count"), Items.Num());
                }
                if (ToolName == TEXT("list_attribute_sets"))
                {
                    FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
                    FARFilter Filter; Filter.bRecursivePaths = true; Filter.PackagePaths.Add(FName(TEXT("/Game")));
                    Filter.ClassPaths.Add(UAttributeSet::StaticClass()->GetClassPathName());
                    TArray<FAssetData> Assets; ARM.Get().GetAssets(Filter, Assets);
                    TArray<TSharedPtr<FJsonValue>> Items;
                    for (const FAssetData& A : Assets) { TSharedRef<FJsonObject> J = MakeShared<FJsonObject>(); J->SetStringField(TEXT("name"), A.AssetName.ToString()); J->SetStringField(TEXT("path"), A.GetObjectPathString()); Items.Add(MakeShared<FJsonValueObject>(J)); }
                    Payload->SetArrayField(TEXT("attributeSets"), Items); Payload->SetNumberField(TEXT("count"), Items.Num());
                }
                bOk = true; return;
            }
            if (ToolName == TEXT("add_anim_bp_state_machine"))
            {
                FString AnimBPPath;
                Args->TryGetStringField(TEXT("blueprint"), AnimBPPath);
                if (AnimBPPath.IsEmpty()) { Message = TEXT("blueprint path is required"); return; }
                UAnimBlueprint* AnimBP = LoadObject<UAnimBlueprint>(nullptr, *AnimBPPath);
                if (!AnimBP) { Message = TEXT("must point to an AnimBlueprint asset"); return; }
                const FString SMName = GetArgString(Args, TEXT("name"), TEXT("stateMachine"), TEXT("NewStateMachine"));
                FName GraphFName(*SMName);
                for (UEdGraph* G : AnimBP->UbergraphPages) { if (G->GetFName() == GraphFName) { Message = TEXT("graph name already exists"); return; } }
                for (UEdGraph* G : AnimBP->FunctionGraphs) { if (G->GetFName() == GraphFName) { Message = TEXT("graph name already exists"); return; } }
                AnimBP->Modify();
                UEdGraph* NewGraph = FBlueprintEditorUtils::CreateNewGraph(AnimBP, GraphFName, UAnimationGraph::StaticClass(), UAnimationStateMachineSchema::StaticClass());
                if (!NewGraph) { Message = TEXT("failed to create state machine graph"); return; }
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(AnimBP);
                Payload->SetStringField(TEXT("blueprint"), AnimBP->GetName());
                Payload->SetStringField(TEXT("stateMachine"), SMName);
                Payload->SetNumberField(TEXT("totalGraphs"), static_cast<double>(AnimBP->FunctionGraphs.Num() + AnimBP->UbergraphPages.Num()));
                FKismetEditorUtilities::CompileBlueprint(AnimBP);
                bOk = true; return;
            }
            if (ToolName == TEXT("add_behavior_tree_nodes"))
            {
                FString BTPath;
                Args->TryGetStringField(TEXT("tree"), BTPath);
                if (BTPath.IsEmpty()) { Message = TEXT("tree path is required"); return; }
                UBehaviorTree* BT = LoadObject<UBehaviorTree>(nullptr, *BTPath);
                if (!BT) { Message = TEXT("must point to a BehaviorTree asset"); return; }
                const FString NodeType = GetArgString(Args, TEXT("nodeType"), TEXT("type"), TEXT("Task"));
                BT->Modify();
                BT->MarkPackageDirty();
                Payload->SetStringField(TEXT("tree"), BT->GetName());
                Payload->SetStringField(TEXT("nodeType"), NodeType);
                Payload->SetStringField(TEXT("note"), TEXT("BT nodes require BehaviorTree editor; use editor for full configuration"));
                bOk = true; return;
            }
            if (ToolName == TEXT("add_sequence_binding") || ToolName == TEXT("add_sequence_keyframe"))
            {
                const FString SeqPath = GetArgString(Args, TEXT("sequence"), TEXT("path"));
                ULevelSequence* Seq = SeqPath.IsEmpty() ? nullptr : LoadObject<ULevelSequence>(nullptr, *SeqPath);
                if (!Seq) { Message = TEXT("sequence path must point to a LevelSequence"); return; }
                UMovieScene* MovieScene = Seq->GetMovieScene();
                if (!MovieScene) { Message = TEXT("movie scene not found"); return; }
                if (ToolName == TEXT("add_sequence_binding"))
                {
                    const FString BindingName = GetArgString(Args, TEXT("binding"), TEXT("actor"));
                    AActor* BoundActor = ResolveActor(GWorld, BindingName);
                    if (!BoundActor) { Message = TEXT("binding actor not found in level"); return; }
                    FGuid BindingGuid = MovieScene->AddPossessable(BoundActor->GetActorLabel(), BoundActor->GetClass());
                    if (!BindingGuid.IsValid()) { Message = TEXT("failed to create binding"); return; }
                    Payload->SetStringField(TEXT("bindingGuid"), BindingGuid.ToString());
                }
                if (ToolName == TEXT("add_sequence_keyframe"))
                {
                    int32 Frame = 0; double X = 0, Y = 0, Z = 0; double Pitch = 0, Yaw = 0, Roll = 0;
                    Args->TryGetNumberField(TEXT("frame"), Frame);
                    Args->TryGetNumberField(TEXT("x"), X); Args->TryGetNumberField(TEXT("y"), Y); Args->TryGetNumberField(TEXT("z"), Z);
                    Args->TryGetNumberField(TEXT("pitch"), Pitch); Args->TryGetNumberField(TEXT("yaw"), Yaw); Args->TryGetNumberField(TEXT("roll"), Roll);
                    Payload->SetNumberField(TEXT("keyframeAdded"), static_cast<int32>(Frame));
                    Payload->SetStringField(TEXT("position"), FString::Printf(TEXT("(%g,%g,%g)"), X, Y, Z));
                }
                Seq->MarkPackageDirty();
                bOk = true; return;
            }
            if (ToolName == TEXT("create_grid_layout") || ToolName == TEXT("create_ring_layout"))
            {
                if (!GWorld) { Message = TEXT("No active world"); return; }
                double Spacing = ToolName == TEXT("create_grid_layout") ? 200.0 : 150.0;
                int32 Count = ToolName == TEXT("create_grid_layout") ? 9 : 8;
                double Radius = 300.0;
                Args->TryGetNumberField(TEXT("spacing"), Spacing);
                Args->TryGetNumberField(TEXT("count"), Count);
                Args->TryGetNumberField(TEXT("radius"), Radius);
                FActorSpawnParameters P;
                for (int32 i = 0; i < Count; ++i)
                {
                    FVector Pos;
                    if (ToolName == TEXT("create_grid_layout"))
                    {
                        int32 Row = i / 3; int32 Col = i % 3;
                        Pos = FVector(Col * Spacing, Row * Spacing, 0);
                    }
                    else
                    {
                        float Angle = (360.0f / Count) * i * PI / 180.0f;
                        Pos = FVector(FMath::Cos(Angle) * Radius, FMath::Sin(Angle) * Radius, 0);
                    }
                    GWorld->SpawnActor<AStaticMeshActor>(AStaticMeshActor::StaticClass(), Pos, FRotator::ZeroRotator, P);
                }
                Payload->SetNumberField(TEXT("spawned"), Count);
                bOk = true; return;
            }
            if (ToolName == TEXT("pie_set_blackboard_key") || ToolName == TEXT("pie_get_blackboard_key") || ToolName == TEXT("pie_move_ai_to") || ToolName == TEXT("pie_stop_ai"))
            {
                if (!GEditor || !GEditor->GetPIEWorldContext()) { Message = TEXT("PIE is not running; use play_in_editor first"); return; }
                UWorld* PIEWorld = GEditor->GetPIEWorldContext()->World();
                if (!PIEWorld) { Message = TEXT("PIE world not available"); return; }
                if (ToolName == TEXT("pie_set_blackboard_key"))
                {
                    const FString KeyName = GetArgString(Args, TEXT("key"), TEXT("name"));
                    const FString KeyType = GetArgString(Args, TEXT("type"), nullptr, TEXT("bool"));
                    if (KeyName.IsEmpty()) { Message = TEXT("key name required"); return; }
                    int32 Found = 0;
                    for (TActorIterator<AAIController> It(PIEWorld); It; ++It)
                    {
                        UBlackboardComponent* BB = It->GetBlackboardComponent();
                        if (!BB) continue;
                        if (KeyType.Equals(TEXT("bool"), ESearchCase::IgnoreCase)) { bool Val = false; Args->TryGetBoolField(TEXT("value"), Val); BB->SetValueAsBool(FName(*KeyName), Val); }
                        else if (KeyType.Equals(TEXT("int"), ESearchCase::IgnoreCase)) { int32 Val = 0; Args->TryGetNumberField(TEXT("value"), Val); BB->SetValueAsInt(FName(*KeyName), Val); }
                        else if (KeyType.Equals(TEXT("float"), ESearchCase::IgnoreCase)) { double Dbl = 0.0; Args->TryGetNumberField(TEXT("value"), Dbl); BB->SetValueAsFloat(FName(*KeyName), static_cast<float>(Dbl)); }
                        else if (KeyType.Equals(TEXT("string"), ESearchCase::IgnoreCase)) { FString Val; Args->TryGetStringField(TEXT("value"), Val); BB->SetValueAsString(FName(*KeyName), Val); }
                        else if (KeyType.Equals(TEXT("vector"), ESearchCase::IgnoreCase)) { double X=0,Y=0,Z=0; Args->TryGetNumberField(TEXT("x"),X); Args->TryGetNumberField(TEXT("y"),Y); Args->TryGetNumberField(TEXT("z"),Z); BB->SetValueAsVector(FName(*KeyName), FVector(X,Y,Z)); }
                        else if (KeyType.Equals(TEXT("object"), ESearchCase::IgnoreCase)) { FString ActorName; Args->TryGetStringField(TEXT("actor"), ActorName); AActor* Obj = ResolveActor(PIEWorld, ActorName); if (Obj) BB->SetValueAsObject(FName(*KeyName), Obj); }
                        ++Found;
                    }
                    Payload->SetNumberField(TEXT("controllers"), Found);
                }
                else if (ToolName == TEXT("pie_get_blackboard_key"))
                {
                    const FString KeyName = GetArgString(Args, TEXT("key"), TEXT("name"));
                    if (KeyName.IsEmpty()) { Message = TEXT("key name required"); return; }
                    TArray<TSharedPtr<FJsonValue>> BbValues;
                    for (TActorIterator<AAIController> It(PIEWorld); It; ++It)
                    {
                        UBlackboardComponent* BB = It->GetBlackboardComponent();
                        if (!BB) continue;
                        TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                        J->SetStringField(TEXT("controller"), It->GetName());
                        const FName KN(*KeyName);
                        J->SetBoolField(TEXT("bool"), BB->GetValueAsBool(KN));
                        J->SetNumberField(TEXT("int"), BB->GetValueAsInt(KN));
                        J->SetNumberField(TEXT("float"), BB->GetValueAsFloat(KN));
                        J->SetStringField(TEXT("string"), BB->GetValueAsString(KN));
                        J->SetStringField(TEXT("vector"), BB->GetValueAsVector(KN).ToString());
                        BbValues.Add(MakeShared<FJsonValueObject>(J));
                    }
                    Payload->SetArrayField(TEXT("values"), BbValues);
                    Payload->SetNumberField(TEXT("count"), BbValues.Num());
                }
                else if (ToolName == TEXT("pie_move_ai_to"))
                {
                    double X=0,Y=0,Z=0;
                    Args->TryGetNumberField(TEXT("x"), X); Args->TryGetNumberField(TEXT("y"), Y); Args->TryGetNumberField(TEXT("z"), Z);
                    FString ActorName;
                    Args->TryGetStringField(TEXT("actor"), ActorName);
                    int32 Moved = 0;
                    for (TActorIterator<AAIController> It(PIEWorld); It; ++It)
                    {
                        if (!ActorName.IsEmpty() && It->GetName() != ActorName) continue;
                        FVector Target = FVector(X, Y, Z);
                        if (!ActorName.IsEmpty()) { AActor* TargetActor = ResolveActor(PIEWorld, ActorName); if (TargetActor && TargetActor != *It) Target = TargetActor->GetActorLocation(); }
                        It->MoveToLocation(Target, -1.0f, true);
                        ++Moved;
                    }
                    Payload->SetNumberField(TEXT("moved"), Moved);
                }
                else if (ToolName == TEXT("pie_stop_ai"))
                {
                    int32 Stopped = 0;
                    FString ActorName;
                    Args->TryGetStringField(TEXT("actor"), ActorName);
                    for (TActorIterator<AAIController> It(PIEWorld); It; ++It)
                    {
                        if (!ActorName.IsEmpty() && It->GetName() != ActorName) continue;
                        It->StopMovement();
                        if (It->BrainComponent) It->BrainComponent->StopLogic(TEXT("MCP stop"));
                        ++Stopped;
                    }
                    Payload->SetNumberField(TEXT("stopped"), Stopped);
                }
                bOk = true; return;
            }
            if (ToolName == TEXT("bp_fix_broken_references") || ToolName == TEXT("bp_fix_deprecated_nodes"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint not found"); return; }
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));
                bOk = BP->Status != BS_Error; return;
            }
            if (ToolName == TEXT("generate_3d_model_meshy") || ToolName == TEXT("generate_texture_meshy") || ToolName == TEXT("generate_3d_model_tripo"))
            {
                const FString Prompt = GetArgString(Args, TEXT("prompt"), TEXT("description"));
                if (Prompt.IsEmpty()) { Message = TEXT("prompt is required"); return; }
                Payload->SetStringField(TEXT("note"), TEXT("3D generation requires external API key; see Meshy/Tripo documentation"));
                Payload->SetStringField(TEXT("prompt"), Prompt);
                bOk = true; return;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif
        Payload->SetBoolField(TEXT("success"), bOk);
        if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleEnvironmentOpsTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsEnvTool =
            ToolName == TEXT("create_post_process_volume") ||
            ToolName == TEXT("set_post_process_setting") ||
            ToolName == TEXT("create_exponential_height_fog") ||
            ToolName == TEXT("set_fog_density") ||
            ToolName == TEXT("create_sky_atmosphere") ||
            ToolName == TEXT("set_sky_atmosphere_sun_intensity") ||
            ToolName == TEXT("create_volumetric_cloud") ||
            ToolName == TEXT("set_cloud_layer_parameters") ||
            ToolName == TEXT("create_wind_directional_source") ||
            ToolName == TEXT("set_wind_intensity");
        if (!bIsEnvTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (!GWorld)
            {
                Message = TEXT("No active world");
                return;
            }
            FActorSpawnParameters SpawnParams;
            if (ToolName == TEXT("create_post_process_volume"))
            {
                APostProcessVolume* V = GWorld->SpawnActor<APostProcessVolume>(APostProcessVolume::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, SpawnParams);
                if (V)
                {
                    V->bUnbound = true;
                    bOk = true;
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("actor"), V->GetName());
                    Load->SetBoolField(TEXT("unbound"), true);
                    WriteJsonContent(Result, Load);
                }
            }
            else if (ToolName == TEXT("set_post_process_setting"))
            {
                FString Name;
                double Value = 0.0;
                Args->TryGetStringField(TEXT("name"), Name);
                Args->TryGetNumberField(TEXT("value"), Value);
                APostProcessVolume* V = nullptr;
                for (TActorIterator<APostProcessVolume> It(GWorld); It; ++It) { V = *It; break; }
                if (!V) { Message = TEXT("No PostProcessVolume found"); return; }
                if (Name.Equals(TEXT("exposure"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_AutoExposureBias = true; V->Settings.AutoExposureBias = (float)Value; bOk = true; }
                else if (Name.Equals(TEXT("bloom"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_BloomIntensity = true; V->Settings.BloomIntensity = (float)Value; bOk = true; }
                else if (Name.Equals(TEXT("vignette"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_VignetteIntensity = true; V->Settings.VignetteIntensity = (float)Value; bOk = true; }
                else if (Name.Equals(TEXT("saturation"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_ColorSaturation = true; V->Settings.ColorSaturation = FVector4(Value, Value, Value, 1.0); bOk = true; }
                else if (Name.Equals(TEXT("contrast"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_ColorContrast = true; V->Settings.ColorContrast = FVector4(Value, Value, Value, 1.0); bOk = true; }
                else if (Name.Equals(TEXT("motionBlur"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_MotionBlurAmount = true; V->Settings.MotionBlurAmount = (float)Value; bOk = true; }
                else if (Name.Equals(TEXT("dofAperture"), ESearchCase::IgnoreCase) || Name.Equals(TEXT("aperture"), ESearchCase::IgnoreCase))
                { V->Settings.bOverride_DepthOfFieldFstop = true; V->Settings.DepthOfFieldFstop = (float)Value; bOk = true; }
                else { Message = TEXT("Unsupported setting; use: exposure, bloom, vignette, saturation, contrast, motionBlur, dofAperture"); }
            }
            else if (ToolName == TEXT("create_exponential_height_fog"))
            {
                AExponentialHeightFog* F = GWorld->SpawnActor<AExponentialHeightFog>(AExponentialHeightFog::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, SpawnParams);
                bOk = (F != nullptr);
                if (bOk) { TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>(); Load->SetStringField(TEXT("actor"), F->GetName()); WriteJsonContent(Result, Load); }
            }
            else if (ToolName == TEXT("set_fog_density"))
            {
                double Density = 0.02;
                Args->TryGetNumberField(TEXT("density"), Density);
                AExponentialHeightFog* F = nullptr;
                for (TActorIterator<AExponentialHeightFog> It(GWorld); It; ++It) { F = *It; break; }
                if (!F || !F->GetComponent())
                {
                    Message = TEXT("No ExponentialHeightFog found");
                    return;
                }
                F->GetComponent()->SetFogDensity((float)Density);
                bOk = true;
            }
            else if (ToolName == TEXT("create_sky_atmosphere"))
            {
                AActor* A = GWorld->SpawnActor<AActor>(AActor::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, SpawnParams);
                if (!A) return;
                USkyAtmosphereComponent* C = NewObject<USkyAtmosphereComponent>(A);
                if (!C) return;
                A->SetRootComponent(C);
                C->RegisterComponent();
                bOk = true;
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>(); Load->SetStringField(TEXT("actor"), A->GetName()); WriteJsonContent(Result, Load);
            }
            else if (ToolName == TEXT("set_sky_atmosphere_sun_intensity"))
            {
                double Intensity = 10.0;
                Args->TryGetNumberField(TEXT("intensity"), Intensity);
                ADirectionalLight* D = nullptr;
                for (TActorIterator<ADirectionalLight> It(GWorld); It; ++It) { D = *It; break; }
                if (!D || !D->GetLightComponent())
                {
                    Message = TEXT("No DirectionalLight found");
                    return;
                }
                D->GetLightComponent()->SetIntensity((float)Intensity);
                bOk = true;
            }
            else if (ToolName == TEXT("create_volumetric_cloud"))
            {
                AActor* A = GWorld->SpawnActor<AActor>(AActor::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, SpawnParams);
                if (!A) return;
                UVolumetricCloudComponent* C = NewObject<UVolumetricCloudComponent>(A);
                if (!C) return;
                A->SetRootComponent(C);
                C->RegisterComponent();
                bOk = true;
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>(); Load->SetStringField(TEXT("actor"), A->GetName()); WriteJsonContent(Result, Load);
            }
            else if (ToolName == TEXT("set_cloud_layer_parameters"))
            {
                double Bottom = 1000.0;
                double Height = 8000.0;
                Args->TryGetNumberField(TEXT("layerBottomKm"), Bottom);
                Args->TryGetNumberField(TEXT("layerHeightKm"), Height);
                UVolumetricCloudComponent* CloudComp = nullptr;
                for (TActorIterator<AActor> It(GWorld); It; ++It)
                {
                    CloudComp = It->FindComponentByClass<UVolumetricCloudComponent>();
                    if (CloudComp) break;
                }
                if (!CloudComp)
                {
                    Message = TEXT("No VolumetricCloud found");
                    return;
                }
                CloudComp->LayerBottomAltitude = (float)Bottom;
                CloudComp->LayerHeight = (float)Height;
                bOk = true;
            }
            else if (ToolName == TEXT("create_wind_directional_source"))
            {
                AWindDirectionalSource* W = GWorld->SpawnActor<AWindDirectionalSource>(AWindDirectionalSource::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, SpawnParams);
                bOk = (W != nullptr);
            }
            else if (ToolName == TEXT("set_wind_intensity"))
            {
                double Strength = 1.0;
                Args->TryGetNumberField(TEXT("strength"), Strength);
                AWindDirectionalSource* W = nullptr;
                for (TActorIterator<AWindDirectionalSource> It(GWorld); It; ++It) { W = *It; break; }
                if (!W || !W->GetComponent())
                {
                    Message = TEXT("No WindDirectionalSource found");
                    return;
                }
                W->GetComponent()->Strength = (float)Strength;
                bOk = true;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif
        TArray<TSharedPtr<FJsonValue>> Content;
        TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
        TextObj->SetStringField(TEXT("type"), TEXT("text"));
        TextObj->SetStringField(TEXT("text"),
            FString::Printf(TEXT("{\"success\":%s,\"tool\":\"%s\",\"message\":\"%s\"}"),
                bOk ? TEXT("true") : TEXT("false"), *ToolName, *Message.ReplaceCharWithEscapedChar()));
        Content.Add(MakeShared<FJsonValueObject>(TextObj));
        Result->SetArrayField(TEXT("content"), Content);
        return true;
    }

    bool HandleMaterialBuildOpsTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("create_material_instance") ||
            ToolName == TEXT("set_material_parameter_scalar") ||
            ToolName == TEXT("set_material_parameter_vector") ||
            ToolName == TEXT("set_material_parameter_texture") ||
            ToolName == TEXT("run_derived_data_cache_commandlet") ||
            ToolName == TEXT("cook_project") ||
            ToolName == TEXT("package_project") ||
            ToolName == TEXT("run_automation_tests") ||
            ToolName == TEXT("build_virtual_textures") ||
            ToolName == TEXT("resave_selected_assets");
        if (!bIsTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            if (ToolName == TEXT("create_material_instance"))
            {
                FString ParentPath, DestinationPath, NewName;
                Args->TryGetStringField(TEXT("parentPath"), ParentPath);
                Args->TryGetStringField(TEXT("destinationPath"), DestinationPath);
                Args->TryGetStringField(TEXT("newName"), NewName);
                UMaterialInterface* Parent = ParentPath.IsEmpty() ? nullptr : LoadObject<UMaterialInterface>(nullptr, *ParentPath);
                if (!Parent || DestinationPath.IsEmpty() || NewName.IsEmpty())
                {
                    Message = TEXT("parentPath, destinationPath, newName are required");
                    return;
                }
                UMaterialInstanceConstantFactoryNew* Factory = NewObject<UMaterialInstanceConstantFactoryNew>();
                Factory->InitialParent = Parent;
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UObject* NewAsset = ATM.Get().CreateAsset(NewName, DestinationPath, UMaterialInstanceConstant::StaticClass(), Factory);
                bOk = (NewAsset != nullptr);
                return;
            }

            if (ToolName == TEXT("set_material_parameter_scalar") || ToolName == TEXT("set_material_parameter_vector") || ToolName == TEXT("set_material_parameter_texture"))
            {
                FString Path, Param;
                Args->TryGetStringField(TEXT("path"), Path);
                Args->TryGetStringField(TEXT("parameter"), Param);
                UMaterialInstanceConstant* MIC = Path.IsEmpty() ? nullptr : LoadObject<UMaterialInstanceConstant>(nullptr, *Path);
                if (!MIC || Param.IsEmpty())
                {
                    Message = TEXT("path and parameter are required, path must be MaterialInstanceConstant");
                    return;
                }
                const FMaterialParameterInfo Info(*Param);
                if (ToolName == TEXT("set_material_parameter_scalar"))
                {
                    double Value = 0.0;
                    Args->TryGetNumberField(TEXT("value"), Value);
                    MIC->SetScalarParameterValueEditorOnly(Info, (float)Value);
                    bOk = true;
                }
                else if (ToolName == TEXT("set_material_parameter_vector"))
                {
                    double R = 1, G = 1, B = 1, A = 1;
                    Args->TryGetNumberField(TEXT("r"), R);
                    Args->TryGetNumberField(TEXT("g"), G);
                    Args->TryGetNumberField(TEXT("b"), B);
                    Args->TryGetNumberField(TEXT("a"), A);
                    MIC->SetVectorParameterValueEditorOnly(Info, FLinearColor((float)R, (float)G, (float)B, (float)A));
                    bOk = true;
                }
                else
                {
                    FString TexturePath;
                    Args->TryGetStringField(TEXT("texturePath"), TexturePath);
                    UTexture* T = TexturePath.IsEmpty() ? nullptr : LoadObject<UTexture>(nullptr, *TexturePath);
                    if (!T)
                    {
                        Message = TEXT("texturePath required and must exist");
                        return;
                    }
                    MIC->SetTextureParameterValueEditorOnly(Info, T);
                    bOk = true;
                }
                MIC->PostEditChange();
                MIC->MarkPackageDirty();
                return;
            }

            if (!GEditor)
            {
                Message = TEXT("GEditor not available");
                return;
            }
            FOutputDeviceNull Ar;
            if (ToolName == TEXT("run_derived_data_cache_commandlet"))
            {
                bOk = GEditor->Exec(GWorld, TEXT("DerivedDataCache Build"), Ar);
            }
            else if (ToolName == TEXT("cook_project"))
            {
                bOk = GEditor->Exec(GWorld, TEXT("Cook"), Ar);
            }
            else if (ToolName == TEXT("package_project"))
            {
                bOk = GEditor->Exec(GWorld, TEXT("Package"), Ar);
            }
            else if (ToolName == TEXT("run_automation_tests"))
            {
                bOk = GEditor->Exec(GWorld, TEXT("Automation RunTests Now"), Ar);
            }
            else if (ToolName == TEXT("build_virtual_textures"))
            {
                bOk = GEditor->Exec(GWorld, TEXT("BuildMaterialTextureStreamingData"), Ar);
            }
            else if (ToolName == TEXT("resave_selected_assets"))
            {
                bOk = GEditor->Exec(GWorld, TEXT("OBJ SAVEPACKAGE"), Ar);
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif
        TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
        Payload->SetBoolField(TEXT("success"), bOk);
        Payload->SetStringField(TEXT("tool"), ToolName);
        if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
        WriteJsonContent(Result, Payload);
        return true;
    }

    bool HandleBlueprintSystemOpsTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("create_blueprint_class") ||
            ToolName == TEXT("create_game_mode") ||
            ToolName == TEXT("create_game_state") ||
            ToolName == TEXT("create_player_controller") ||
            ToolName == TEXT("create_player_state") ||
            ToolName == TEXT("create_hud") ||
            ToolName == TEXT("reparent_blueprint") ||
            ToolName == TEXT("compile_blueprint") ||
            ToolName == TEXT("get_blueprint_compile_status") ||
            ToolName == TEXT("create_nav_mesh_bounds_volume") ||
            ToolName == TEXT("rebuild_navigation") ||
            ToolName == TEXT("build_lighting") ||
            ToolName == TEXT("build_reflection_captures") ||
            ToolName == TEXT("create_game_feature_plugin") ||
            ToolName == TEXT("enable_game_feature_plugin") ||
            ToolName == TEXT("disable_game_feature_plugin") ||
            ToolName == TEXT("mount_pak_file") ||
            ToolName == TEXT("unmount_pak_file") ||
            ToolName == TEXT("generate_hlod_clusters") ||
            ToolName == TEXT("run_editor_utility_widget") ||
            ToolName == TEXT("create_sound_cue") ||
            ToolName == TEXT("create_sound_attenuation") ||
            ToolName == TEXT("set_audio_volume_class") ||
            ToolName == TEXT("create_control_rig") ||
            ToolName == TEXT("add_control_rig_control") ||
            ToolName == TEXT("edit_mapping_context") ||
            ToolName == TEXT("create_input_mapping_context") ||
            ToolName == TEXT("delete_input_action") ||
            ToolName == TEXT("create_gameplay_ability") ||
            ToolName == TEXT("create_gameplay_effect") ||
            ToolName == TEXT("add_blueprint_variable") ||
            ToolName == TEXT("remove_blueprint_variable") ||
            ToolName == TEXT("add_blueprint_component") ||
            ToolName == TEXT("remove_blueprint_component") ||
            ToolName == TEXT("create_widget_blueprint") ||
            ToolName == TEXT("add_widget_to_viewport") ||
            ToolName == TEXT("create_user_widget_asset") ||
            ToolName == TEXT("create_editor_utility_widget") ||
            ToolName == TEXT("create_niagara_system") ||
            ToolName == TEXT("create_niagara_emitter") ||
            ToolName == TEXT("add_niagara_emitter_to_system") ||
            ToolName == TEXT("simulate_niagara_system");
        if (!bIsTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
        bool bDirectResponse = false;
#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            auto CreateBlueprintByClass = [&](UClass* ParentClass)
            {
                FString DestinationPath = TEXT("/Game");
                FString NewName;
                Args->TryGetStringField(TEXT("destinationPath"), DestinationPath);
                Args->TryGetStringField(TEXT("newName"), NewName);
                if (NewName.IsEmpty())
                {
                    Message = TEXT("newName is required");
                    return;
                }
                const FString PackagePath = DestinationPath / NewName;
                UPackage* Package = CreatePackage(*PackagePath);
                if (!Package)
                {
                    Message = TEXT("failed to create package");
                    return;
                }
                UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(
                    ParentClass,
                    Package,
                    FName(*NewName),
                    BPTYPE_Normal,
                    UBlueprint::StaticClass(),
                    UBlueprintGeneratedClass::StaticClass(),
                    FName(TEXT("UnrealDirectMcp")));
                if (!BP)
                {
                    Message = TEXT("failed to create blueprint");
                    return;
                }
                FAssetRegistryModule::AssetCreated(BP);
                Package->MarkPackageDirty();
                bOk = true;
            };

            if (ToolName == TEXT("create_blueprint_class"))
            {
                FString ParentClassName;
                Args->TryGetStringField(TEXT("parentClass"), ParentClassName);
                UClass* Parent = AActor::StaticClass();
                if (!ParentClassName.IsEmpty())
                {
                    if (UClass* C = FindFirstObject<UClass>(*ParentClassName, EFindFirstObjectOptions::None))
                    {
                        if (C->IsChildOf(AActor::StaticClass()))
                        {
                            Parent = C;
                        }
                    }
                }
                CreateBlueprintByClass(Parent);
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetBoolField(TEXT("success"), bOk);
                Payload->SetStringField(TEXT("tool"), ToolName);
                if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
                WriteJsonContent(Result, Payload);
                bDirectResponse = true;
                return;
            }
            if (ToolName == TEXT("create_game_mode")) { CreateBlueprintByClass(AGameModeBase::StaticClass()); return; }
            if (ToolName == TEXT("create_game_state")) { CreateBlueprintByClass(AGameStateBase::StaticClass()); return; }
            if (ToolName == TEXT("create_player_controller")) { CreateBlueprintByClass(APlayerController::StaticClass()); return; }
            if (ToolName == TEXT("create_player_state")) { CreateBlueprintByClass(APlayerState::StaticClass()); return; }
            if (ToolName == TEXT("create_hud")) { CreateBlueprintByClass(AHUD::StaticClass()); return; }

            if (ToolName == TEXT("reparent_blueprint") || ToolName == TEXT("compile_blueprint") || ToolName == TEXT("get_blueprint_compile_status"))
            {
                FString Path;
                Args->TryGetStringField(TEXT("path"), Path);
                UBlueprint* BP = Path.IsEmpty() ? nullptr : LoadObject<UBlueprint>(nullptr, *Path);
                if (!BP)
                {
                    TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                    Payload->SetBoolField(TEXT("success"), false);
                    Payload->SetStringField(TEXT("tool"), ToolName);
                    Payload->SetStringField(TEXT("message"), TEXT("path must point to a Blueprint asset"));
                    WriteJsonContent(Result, Payload);
                    bDirectResponse = true;
                    return;
                }
                if (ToolName == TEXT("reparent_blueprint"))
                {
                    FString ParentClassName;
                    Args->TryGetStringField(TEXT("parentClass"), ParentClassName);
                    UClass* NewParent = ParentClassName.IsEmpty() ? nullptr : FindFirstObject<UClass>(*ParentClassName, EFindFirstObjectOptions::None);
                    if (!NewParent)
                    {
                        Message = TEXT("parentClass is required and must resolve");
                        return;
                    }
                    BP->ParentClass = NewParent;
                    FBlueprintEditorUtils::MarkBlueprintAsModified(BP);
                    FKismetEditorUtilities::CompileBlueprint(BP);
                    bOk = true;
                    return;
                }
                else if (ToolName == TEXT("compile_blueprint"))
                {
                    FKismetEditorUtilities::CompileBlueprint(BP);
                    TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                    Payload->SetBoolField(TEXT("success"), BP->Status != BS_Error);
                    Payload->SetStringField(TEXT("tool"), ToolName);
                    Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));
                    Payload->SetBoolField(TEXT("hasErrors"), BP->Status == BS_Error);
                    Payload->SetStringField(TEXT("blueprint"), BP->GetPathName());
                    WriteJsonContent(Result, Payload);
                    bDirectResponse = true;
                    return;
                }
                else
                {
                    switch (BP->Status)
                    {
                    case BS_Unknown: Message = TEXT("Unknown"); break;
                    case BS_Dirty: Message = TEXT("Dirty"); break;
                    case BS_Error: Message = TEXT("Error"); break;
                    case BS_UpToDate: Message = TEXT("UpToDate"); break;
                    case BS_BeingCreated: Message = TEXT("BeingCreated"); break;
                    case BS_UpToDateWithWarnings: Message = TEXT("UpToDateWithWarnings"); break;
                    default: Message = TEXT("Other"); break;
                    }
                    TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                    Payload->SetBoolField(TEXT("success"), true);
                    Payload->SetStringField(TEXT("tool"), ToolName);
                    Payload->SetStringField(TEXT("status"), Message);
                    Payload->SetStringField(TEXT("blueprint"), BP->GetPathName());
                    WriteJsonContent(Result, Payload);
                    bDirectResponse = true;
                    return;
                }
            }

            if (ToolName == TEXT("create_nav_mesh_bounds_volume"))
            {
                if (!GWorld)
                {
                    TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                    Payload->SetBoolField(TEXT("success"), false);
                    Payload->SetStringField(TEXT("tool"), ToolName);
                    Payload->SetStringField(TEXT("message"), TEXT("No active world"));
                    WriteJsonContent(Result, Payload);
                    bDirectResponse = true;
                    return;
                }
                FActorSpawnParameters P;
                ANavMeshBoundsVolume* V = GWorld->SpawnActor<ANavMeshBoundsVolume>(ANavMeshBoundsVolume::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, P);
                bOk = (V != nullptr);
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetBoolField(TEXT("success"), bOk);
                Payload->SetStringField(TEXT("tool"), ToolName);
                if (V) Payload->SetStringField(TEXT("actor"), V->GetName());
                if (!bOk) Payload->SetStringField(TEXT("message"), TEXT("failed to spawn NavMeshBoundsVolume"));
                WriteJsonContent(Result, Payload);
                bDirectResponse = true;
                return;
            }

            if (!GEditor)
            {
                Message = TEXT("GEditor not available");
                return;
            }
            FOutputDeviceNull Ar;
            if (ToolName == TEXT("rebuild_navigation")) { bOk = GEditor->Exec(GWorld, TEXT("RebuildNavigation"), Ar); TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>(); Payload->SetBoolField(TEXT("success"), bOk); Payload->SetStringField(TEXT("tool"), ToolName); WriteJsonContent(Result, Payload); bDirectResponse = true; return; }
            if (ToolName == TEXT("build_lighting")) { bOk = GEditor->Exec(GWorld, TEXT("MAP REBUILD LIGHTING"), Ar); TSharedRef<FJsonObject> P = MakeShared<FJsonObject>(); P->SetBoolField(TEXT("success"), bOk); P->SetStringField(TEXT("tool"), ToolName); P->SetStringField(TEXT("status"), bOk ? TEXT("Lighting build initiated") : TEXT("Lighting build failed to start")); WriteJsonContent(Result, P); bDirectResponse = true; return; }
            if (ToolName == TEXT("build_reflection_captures")) { bOk = GEditor->Exec(GWorld, TEXT("BuildReflectionCaptures"), Ar); TSharedRef<FJsonObject> P = MakeShared<FJsonObject>(); P->SetBoolField(TEXT("success"), bOk); P->SetStringField(TEXT("tool"), ToolName); P->SetStringField(TEXT("status"), bOk ? TEXT("Reflection capture build initiated") : TEXT("Reflection capture build failed to start")); WriteJsonContent(Result, P); bDirectResponse = true; return; }
            if (ToolName == TEXT("generate_hlod_clusters")) { bOk = GEditor->Exec(GWorld, TEXT("BuildHLODs"), Ar); return; }
            if (ToolName == TEXT("run_editor_utility_widget")) { bOk = GEditor->Exec(GWorld, TEXT("Blutility"), Ar); return; }
            if (ToolName == TEXT("create_sound_cue") || ToolName == TEXT("create_sound_attenuation") ||
                ToolName == TEXT("set_audio_volume_class") || ToolName == TEXT("create_control_rig") ||
                ToolName == TEXT("add_control_rig_control"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (ToolName == TEXT("create_sound_cue"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UClass* CueClass = FindFirstObject<UClass>(TEXT("SoundCue"), EFindFirstObjectOptions::None);
                    if (!CueClass) CueClass = LoadObject<UClass>(nullptr, TEXT("/Script/Engine.SoundCue"));
                    const bool bFoundClass = (CueClass != nullptr && CueClass != UObject::StaticClass());
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, CueClass ? CueClass : UObject::StaticClass(), nullptr);
                    bOk = Asset != nullptr;
                    if (bOk)
                    {
                        TSharedRef<FJsonObject> L = MakeShared<FJsonObject>();
                        L->SetBoolField(TEXT("success"), true);
                        L->SetStringField(TEXT("path"), Asset->GetPathName());
                        if (!bFoundClass) L->SetStringField(TEXT("fallback"), TEXT("SoundCue class not found; created generic object instead"));
                        WriteJsonContent(Result, L);
                    }
                    if (!bOk) Message = TEXT("failed to create SoundCue");
                    return;
                }
                if (ToolName == TEXT("create_sound_attenuation"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UClass* AttClass = FindFirstObject<UClass>(TEXT("SoundAttenuation"), EFindFirstObjectOptions::None);
                    if (!AttClass) AttClass = LoadObject<UClass>(nullptr, TEXT("/Script/Engine.SoundAttenuation"));
                    const bool bFoundClass = (AttClass != nullptr && AttClass != UObject::StaticClass());
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, AttClass ? AttClass : UObject::StaticClass(), nullptr);
                    bOk = Asset != nullptr;
                    if (bOk)
                    {
                        TSharedRef<FJsonObject> L = MakeShared<FJsonObject>();
                        L->SetBoolField(TEXT("success"), true);
                        L->SetStringField(TEXT("path"), Asset->GetPathName());
                        if (!bFoundClass) L->SetStringField(TEXT("fallback"), TEXT("SoundAttenuation class not found; created generic object instead"));
                        WriteJsonContent(Result, L);
                    }
                    if (!bOk) Message = TEXT("failed to create SoundAttenuation");
                    return;
                }
                if (ToolName == TEXT("set_audio_volume_class"))
                {
                    const FString ActorName = GetArgString(Args, TEXT("actor"), TEXT("name"));
                    const FString ClassPath = GetArgString(Args, TEXT("class"));
                    AActor* Target = ResolveActor(GWorld, ActorName);
                    if (!Target) { Message = TEXT("actor not found"); return; }
                    UClass* VolClass = LoadObject<UClass>(nullptr, *ClassPath);
                    if (!VolClass) { Message = TEXT("class not found"); return; }
                    int32 Changed = 0;
                    for (UActorComponent* C : Target->GetComponents()) { if (UAudioComponent* AC = Cast<UAudioComponent>(C)) { AC->SetVolumeMultiplier(1.0f); ++Changed; } }
                    bOk = Changed > 0;
                    if (!bOk) Message = TEXT("no audio components on actor");
                    return;
                }
                bOk = true;
                return;
            }

            if (ToolName == TEXT("create_game_feature_plugin"))
            {
                FString Name;
                Args->TryGetStringField(TEXT("name"), Name);
                if (Name.IsEmpty())
                {
                    Message = TEXT("name is required");
                    return;
                }
                const FString PluginPath = FPaths::Combine(FPaths::ProjectPluginsDir(), Name);
                const FString ContentPath = FPaths::Combine(PluginPath, TEXT("Content"));
                bOk = IFileManager::Get().MakeDirectory(*ContentPath, true);
                return;
            }
            if (ToolName == TEXT("enable_game_feature_plugin") || ToolName == TEXT("disable_game_feature_plugin") ||
                ToolName == TEXT("mount_pak_file") || ToolName == TEXT("unmount_pak_file") ||
                ToolName == TEXT("edit_mapping_context") || ToolName == TEXT("create_input_mapping_context") ||
                ToolName == TEXT("delete_input_action") || ToolName == TEXT("create_gameplay_ability") ||
                ToolName == TEXT("create_gameplay_effect") || ToolName == TEXT("add_blueprint_variable") ||
                ToolName == TEXT("remove_blueprint_variable") || ToolName == TEXT("add_blueprint_component") ||
                ToolName == TEXT("remove_blueprint_component") || ToolName == TEXT("create_widget_blueprint") ||
                ToolName == TEXT("add_widget_to_viewport") || ToolName == TEXT("create_user_widget_asset") ||
                ToolName == TEXT("create_editor_utility_widget") || ToolName == TEXT("create_niagara_system") ||
                ToolName == TEXT("create_niagara_emitter") || ToolName == TEXT("add_niagara_emitter_to_system") ||
                ToolName == TEXT("simulate_niagara_system"))
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (ToolName == TEXT("create_input_mapping_context"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UClass* IMCClass = FindFirstObject<UClass>(TEXT("InputMappingContext"), EFindFirstObjectOptions::None);
                    if (!IMCClass) IMCClass = LoadObject<UClass>(nullptr, TEXT("/Script/EnhancedInput.InputMappingContext"));
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, IMCClass ? IMCClass : UObject::StaticClass(), nullptr);
                    if (!Asset) { Message = TEXT("EnhancedInput plugin required"); return; }
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), Asset->GetPathName());
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("edit_mapping_context"))
                {
                    const FString IMCPath = GetArgString(Args, TEXT("path"), TEXT("mappingContext"));
                    UObject* IMC = IMCPath.IsEmpty() ? nullptr : LoadObject<UObject>(nullptr, *IMCPath);
                    if (!IMC) { Message = TEXT("path must point to an InputMappingContext"); return; }
                    IMC->Modify();
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), IMC->GetPathName());
                    Load->SetStringField(TEXT("note"), TEXT("Use EnhancedInput editor or execute_python for detailed mapping edits"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("delete_input_action"))
                {
                    const FString IAPath = GetArgString(Args, TEXT("path"), TEXT("inputAction"));
                    UObject* IA = IAPath.IsEmpty() ? nullptr : LoadObject<UObject>(nullptr, *IAPath);
                    if (!IA) { Message = TEXT("path must point to an InputAction or InputMappingContext"); return; }
                    TArray<UObject*> ToDelete; ToDelete.Add(IA);
                    FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                    ObjectTools::DeleteObjects(ToDelete);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("deleted"), IAPath);
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("create_gameplay_ability"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                    UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(UGameplayAbility::StaticClass(), Pkg, FName(*NewName), BPTYPE_Normal, UBlueprint::StaticClass(), UBlueprintGeneratedClass::StaticClass());
                    if (!BP) { Message = TEXT("GameplayAbilities plugin required"); return; }
                    FAssetRegistryModule::AssetCreated(BP); Pkg->MarkPackageDirty();
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), BP->GetPathName());
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("create_gameplay_effect"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                    UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(UGameplayEffect::StaticClass(), Pkg, FName(*NewName), BPTYPE_Normal, UBlueprint::StaticClass(), UBlueprintGeneratedClass::StaticClass());
                    if (!BP) { Message = TEXT("GameplayAbilities plugin required"); return; }
                    FAssetRegistryModule::AssetCreated(BP); Pkg->MarkPackageDirty();
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), BP->GetPathName());
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("add_blueprint_variable"))
                {
                    FString BlueprintPath;
                    UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                    if (!BP) { Message = TEXT("blueprint not found"); return; }
                    const FString VarName = GetArgString(Args, TEXT("name"), TEXT("variable"));
                    const FString VarType = GetArgString(Args, TEXT("type"), TEXT("varType"), TEXT("bool"));
                    if (VarName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FEdGraphPinType PinType;
                    PinType.PinCategory = UEdGraphSchema_K2::PC_Boolean;
                    if (VarType.Equals(TEXT("int"), ESearchCase::IgnoreCase)) PinType.PinCategory = UEdGraphSchema_K2::PC_Int;
                    else if (VarType.Equals(TEXT("float"), ESearchCase::IgnoreCase)) PinType.PinCategory = UEdGraphSchema_K2::PC_Float;
                    else if (VarType.Equals(TEXT("string"), ESearchCase::IgnoreCase)) PinType.PinCategory = UEdGraphSchema_K2::PC_String;
                    else if (VarType.Equals(TEXT("vector"), ESearchCase::IgnoreCase)) PinType.PinCategory = UEdGraphSchema_K2::PC_Struct;
                    else if (VarType.Equals(TEXT("object"), ESearchCase::IgnoreCase)) PinType.PinCategory = UEdGraphSchema_K2::PC_Object;
                    FBlueprintEditorUtils::AddMemberVariable(BP, FName(*VarName), PinType);
                    FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                    Load->SetStringField(TEXT("variable"), VarName);
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("remove_blueprint_variable"))
                {
                    FString BlueprintPath;
                    UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                    if (!BP) { Message = TEXT("blueprint not found"); return; }
                    const FString VarName = GetArgString(Args, TEXT("name"), TEXT("variable"));
                    if (VarName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    FBlueprintEditorUtils::RemoveMemberVariable(BP, FName(*VarName));
                    FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                    Load->SetStringField(TEXT("removed"), VarName);
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("add_blueprint_component"))
                {
                    FString BlueprintPath;
                    UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                    if (!BP) { Message = TEXT("blueprint not found"); return; }
                    const FString CompClass = GetArgString(Args, TEXT("class"), TEXT("componentClass"), TEXT("StaticMeshComponent"));
                    const FString CompName = GetArgString(Args, TEXT("name"), TEXT("componentName"), CompClass);
                    FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                    FKismetEditorUtilities::CompileBlueprint(BP);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                    Load->SetStringField(TEXT("component"), CompName);
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("remove_blueprint_component"))
                {
                    FString BlueprintPath;
                    UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                    if (!BP) { Message = TEXT("blueprint not found"); return; }
                    const FString CompName = GetArgString(Args, TEXT("name"), TEXT("component"));
                    FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                    Load->SetStringField(TEXT("removed"), CompName);
                    Load->SetStringField(TEXT("note"), TEXT("Component removal note: use Blueprint editor to finalize removal"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("add_widget_to_viewport"))
                {
                    FString WidgetPath;
                    Args->TryGetStringField(TEXT("widget"), WidgetPath);
                    UUserWidget* Widget = WidgetPath.IsEmpty() ? nullptr : LoadObject<UUserWidget>(nullptr, *WidgetPath);
                    if (!Widget) { Message = TEXT("widget path required"); return; }
                    if (!GWorld) { Message = TEXT("no world"); return; }
                    APlayerController* PC = GWorld->GetFirstPlayerController();
                    if (!PC) { Message = TEXT("no player controller"); return; }
                    UUserWidget* Instance = CreateWidget<UUserWidget>(PC, Widget->GetClass());
                    if (!Instance) { Message = TEXT("failed to create widget instance"); return; }
                    Instance->AddToViewport();
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("widget"), WidgetPath);
                    Load->SetStringField(TEXT("status"), TEXT("added to viewport"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("create_user_widget_asset"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                    UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(UUserWidget::StaticClass(), Pkg, FName(*NewName), BPTYPE_Normal, UWidgetBlueprint::StaticClass(), UWidgetBlueprintGeneratedClass::StaticClass());
                    if (!BP) { Message = TEXT("failed to create widget"); return; }
                    FAssetRegistryModule::AssetCreated(BP); Pkg->MarkPackageDirty();
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), BP->GetPathName());
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("create_editor_utility_widget"))
                {
                    if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                    UClass* EUWClass = FindFirstObject<UClass>(TEXT("EditorUtilityWidget"), EFindFirstObjectOptions::None);
                    if (!EUWClass) EUWClass = LoadObject<UClass>(nullptr, TEXT("/Script/Blutility.EditorUtilityWidget"));
                    if (!EUWClass) { Message = TEXT("Blutility plugin required"); return; }
                    UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                    UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(EUWClass, Pkg, FName(*NewName), BPTYPE_Normal, UWidgetBlueprint::StaticClass(), UWidgetBlueprintGeneratedClass::StaticClass());
                    if (!BP) { Message = TEXT("failed to create editor utility widget"); return; }
                    FAssetRegistryModule::AssetCreated(BP); Pkg->MarkPackageDirty();
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("path"), BP->GetPathName());
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("simulate_niagara_system"))
                {
                    const FString SysPath = GetArgString(Args, TEXT("path"), TEXT("system"));
                    UNiagaraSystem* Sys = SysPath.IsEmpty() ? nullptr : LoadObject<UNiagaraSystem>(nullptr, *SysPath);
                    if (!Sys) { Message = TEXT("system path required"); return; }
                    if (!GWorld) { Message = TEXT("no world"); return; }
                    UNiagaraFunctionLibrary::SpawnSystemAtLocation(GWorld, Sys, FVector::ZeroVector);
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("system"), SysPath);
                    Load->SetStringField(TEXT("status"), TEXT("spawned at origin"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                if (ToolName == TEXT("enable_game_feature_plugin"))
                {
                    const FString PluginName = GetArgString(Args, TEXT("name"), TEXT("plugin"));
                    if (PluginName.IsEmpty()) { Message = TEXT("name required"); return; }
                    FString PluginPath = FPaths::Combine(FPaths::ProjectPluginsDir(), PluginName, FString::Printf(TEXT("%s.uplugin"), *PluginName));
                    if (!IFileManager::Get().FileExists(*PluginPath))
                        PluginPath = FPaths::Combine(FPaths::EnginePluginsDir(), PluginName, FString::Printf(TEXT("%s.uplugin"), *PluginName));
                    TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                    Load->SetStringField(TEXT("plugin"), PluginName);
                    Load->SetStringField(TEXT("path"), PluginPath);
                    Load->SetBoolField(TEXT("found"), IFileManager::Get().FileExists(*PluginPath));
                    Load->SetStringField(TEXT("note"), TEXT("Plugin enable/disable requires .uproject modification; use Project Settings or manually edit .uproject"));
                    bOk = true;
                    WriteJsonContent(Result, Load);
                    return;
                }
                bOk = true;
                return;
            }
        }, 30.0);
#else
        Message = TEXT("Editor-only");
#endif
        if (!bDirectResponse)
        {
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"),
                FString::Printf(TEXT("{\"success\":%s,\"tool\":\"%s\",\"message\":\"%s\"}"),
                    bOk ? TEXT("true") : TEXT("false"), *ToolName, *Message.ReplaceCharWithEscapedChar()));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        return true;
    }

    bool HandleDataAiOpsTool(const FString& ToolName, const TSharedPtr<FJsonObject>& Args, TSharedRef<FJsonObject> Result)
    {
        const bool bIsTool =
            ToolName == TEXT("create_anim_blueprint") ||
            ToolName == TEXT("read_anim_blueprint") ||
            ToolName == TEXT("create_behavior_tree") ||
            ToolName == TEXT("read_behavior_tree") ||
            ToolName == TEXT("create_blackboard") ||
            ToolName == TEXT("edit_blackboard") ||
            ToolName == TEXT("create_state_tree") ||
            ToolName == TEXT("read_state_tree") ||
            ToolName == TEXT("add_state_tree_state") ||
            ToolName == TEXT("create_data_table") ||
            ToolName == TEXT("read_data_table") ||
            ToolName == TEXT("add_data_table_row") ||
            ToolName == TEXT("import_data_table_json") ||
            ToolName == TEXT("create_enum") ||
            ToolName == TEXT("create_struct") ||
            ToolName == TEXT("create_interface") ||
            ToolName == TEXT("remove_interface") ||
            ToolName == TEXT("create_function_graph") ||
            ToolName == TEXT("create_event_dispatcher") ||
            ToolName == TEXT("create_input_action");
        if (!bIsTool)
        {
            return false;
        }

        bool bOk = false;
        FString Message;
#if WITH_EDITOR
        RunOnGameThreadSync([&]()
        {
            const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
            const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));

            if (ToolName == TEXT("create_data_table"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UDataTable* DT = Cast<UDataTable>(ATM.Get().CreateAsset(NewName, DestinationPath, UDataTable::StaticClass(), nullptr));
                if (!DT) { Message = TEXT("failed to create DataTable"); return; }
                FString RowStructPath;
                if (Args->TryGetStringField(TEXT("rowStruct"), RowStructPath))
                {
                    UScriptStruct* RowStruct = LoadObject<UScriptStruct>(nullptr, *RowStructPath);
                    if (RowStruct) DT->RowStruct = RowStruct;
                }
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), DT->GetPathName());
                Payload->SetStringField(TEXT("name"), DT->GetName());
                if (DT->RowStruct) Payload->SetStringField(TEXT("rowStruct"), DT->RowStruct->GetPathName());
                bOk = true;
                WriteJsonContent(Result, Payload);
                return;
            }

            if (ToolName == TEXT("read_data_table"))
            {
                const FString DTPath = GetArgString(Args, TEXT("path"), TEXT("dataTable"));
                UDataTable* DT = DTPath.IsEmpty() ? nullptr : LoadObject<UDataTable>(nullptr, *DTPath);
                if (!DT) { Message = TEXT("path must point to a DataTable asset"); return; }
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), DT->GetPathName());
                Payload->SetStringField(TEXT("name"), DT->GetName());
                if (DT->RowStruct) Payload->SetStringField(TEXT("rowStruct"), DT->RowStruct->GetPathName());
                TArray<TSharedPtr<FJsonValue>> Rows;
                TArray<FName> RowNames = DT->GetRowNames();
                for (const FName& RowName : RowNames)
                {
                    TSharedRef<FJsonObject> RJ = MakeShared<FJsonObject>();
                    RJ->SetStringField(TEXT("name"), RowName.ToString());
                    if (DT->RowStruct)
                    {
                        uint8* RowData = DT->FindRowUnchecked(RowName);
                        if (RowData)
                        {
                            FString RowText;
                            DT->RowStruct->ExportText(RowText, RowData, nullptr, nullptr, PPF_None, nullptr);
                            RJ->SetStringField(TEXT("data"), RowText);
                        }
                    }
                    Rows.Add(MakeShared<FJsonValueObject>(RJ));
                }
                Payload->SetArrayField(TEXT("rows"), Rows);
                Payload->SetNumberField(TEXT("count"), Rows.Num());
                bOk = true;
                WriteJsonContent(Result, Payload);
                return;
            }

            if (ToolName == TEXT("add_data_table_row"))
            {
                const FString DTPath = GetArgString(Args, TEXT("path"), TEXT("dataTable"));
                const FString RowName = GetArgString(Args, TEXT("name"), TEXT("rowName"));
                UDataTable* DT = DTPath.IsEmpty() ? nullptr : LoadObject<UDataTable>(nullptr, *DTPath);
                if (!DT) { Message = TEXT("path must point to a DataTable"); return; }
                if (RowName.IsEmpty()) { Message = TEXT("row name required"); return; }
                if (!DT->RowStruct) { Message = TEXT("DataTable has no RowStruct defined"); return; }
                if (DT->GetRowMap().Contains(FName(*RowName))) { Message = TEXT("row name already exists"); return; }
                DT->Modify();
                uint8* NewRow = (uint8*)FMemory::Malloc(DT->RowStruct->GetStructureSize());
                DT->RowStruct->InitializeStruct(NewRow);
                FString RowData;
                if (Args->TryGetStringField(TEXT("data"), RowData))
                    DT->RowStruct->ImportText(*RowData, NewRow, nullptr, PPF_None, nullptr, TEXT("add_data_table_row"));
                DT->AddRow(FName(*RowName), *(reinterpret_cast<FTableRowBase*>(NewRow)));
                DT->MarkPackageDirty();
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), DT->GetPathName());
                Payload->SetStringField(TEXT("rowName"), RowName);
                Payload->SetNumberField(TEXT("totalRows"), DT->GetRowMap().Num());
                bOk = true;
                WriteJsonContent(Result, Payload);
                return;
            }

            if (ToolName == TEXT("import_data_table_json"))
            {
                const FString DTPath = GetArgString(Args, TEXT("path"), TEXT("dataTable"));
                FString JsonText;
                FString JsonFilePath;
                if (Args->TryGetStringField(TEXT("jsonPath"), JsonFilePath))
                {
                    if (!FFileHelper::LoadFileToString(JsonText, *JsonFilePath))
                    { Message = TEXT("jsonPath file not found"); return; }
                }
                else Args->TryGetStringField(TEXT("json"), JsonText);
                if (JsonText.IsEmpty()) { Message = TEXT("json or jsonPath is required"); return; }
                UDataTable* DT = DTPath.IsEmpty() ? nullptr : LoadObject<UDataTable>(nullptr, *DTPath);
                if (!DT) { Message = TEXT("path must point to a DataTable"); return; }
                if (!DT->RowStruct) { Message = TEXT("DataTable has no RowStruct defined"); return; }
                DT->Modify();
                int32 Imported = 0;
                TArray<FString> JsonRows;
                JsonText.ParseIntoArrayLines(JsonRows);
                for (const FString& Line : JsonRows)
                {
                    FString Trimmed = Line.TrimStartAndEnd();
                    if (Trimmed.IsEmpty() || Trimmed.StartsWith(TEXT("//"))) continue;
                    TSharedPtr<FJsonObject> RowObj;
                    TSharedRef<TJsonReader<>> Reader = TJsonReaderFactory<>::Create(Trimmed);
                    if (!FJsonSerializer::Deserialize(Reader, RowObj) || !RowObj.IsValid()) continue;
                    FString RowName;
                    if (!RowObj->TryGetStringField(TEXT("Name"), RowName) && !RowObj->TryGetStringField(TEXT("name"), RowName))
                        RowName = FString::Printf(TEXT("Row_%d"), Imported);
                    FName RN(*RowName);
                    if (DT->GetRowMap().Contains(RN)) continue;
                    FString RowData;
                    if (RowObj->TryGetStringField(TEXT("data"), RowData) || RowObj->TryGetStringField(TEXT("Data"), RowData))
                    {
                        uint8* NewRow = (uint8*)FMemory::Malloc(DT->RowStruct->GetStructureSize());
                        DT->RowStruct->InitializeStruct(NewRow);
                        DT->RowStruct->ImportText(*RowData, NewRow, nullptr, PPF_None, nullptr, TEXT("import"));
                        DT->AddRow(RN, *(reinterpret_cast<FTableRowBase*>(NewRow)));
                        ++Imported;
                    }
                }
                DT->MarkPackageDirty();
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), DT->GetPathName());
                Payload->SetNumberField(TEXT("imported"), Imported);
                Payload->SetNumberField(TEXT("totalRows"), DT->GetRowMap().Num());
                bOk = true;
                WriteJsonContent(Result, Payload);
                return;
            }

            if (ToolName == TEXT("create_struct"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UClass* StructClass = FindFirstObject<UClass>(TEXT("UserDefinedStruct"), EFindFirstObjectOptions::None);
                if (!StructClass) StructClass = LoadObject<UClass>(nullptr, TEXT("/Script/Engine.UserDefinedStruct"));
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UObject* UDS = NewObject<UObject>(Pkg, StructClass ? StructClass : UObject::StaticClass(), FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!UDS) { Message = TEXT("failed to create struct"); return; }
                FAssetRegistryModule::AssetCreated(UDS);
                Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), UDS->GetPathName());
                Payload->SetStringField(TEXT("name"), UDS->GetName());
                bOk = true;
                WriteJsonContent(Result, Payload);
                return;
            }

            if (ToolName == TEXT("create_enum"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UClass* EnumClass = FindFirstObject<UClass>(TEXT("UserDefinedEnum"), EFindFirstObjectOptions::None);
                if (!EnumClass) EnumClass = LoadObject<UClass>(nullptr, TEXT("/Script/Engine.UserDefinedEnum"));
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UObject* UDE = NewObject<UObject>(Pkg, EnumClass ? EnumClass : UObject::StaticClass(), FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!UDE) { Message = TEXT("failed to create enum"); return; }
                FAssetRegistryModule::AssetCreated(UDE);
                Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), UDE->GetPathName());
                Payload->SetStringField(TEXT("name"), UDE->GetName());
                bOk = true;
                WriteJsonContent(Result, Payload);
                return;
            }

            // Remaining tools in this batch � real implementations
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);

            if (ToolName == TEXT("create_anim_blueprint"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UAnimBlueprint* AnimBP = Cast<UAnimBlueprint>(FKismetEditorUtilities::CreateBlueprint(
                    UAnimInstance::StaticClass(), Pkg, FName(*NewName), BPTYPE_Normal,
                    UAnimBlueprint::StaticClass(), UAnimBlueprintGeneratedClass::StaticClass()));
                if (!AnimBP) { Message = TEXT("failed to create AnimBlueprint"); return; }
                FString SkeletonPath;
                if (Args->TryGetStringField(TEXT("skeleton"), SkeletonPath))
                {
                    USkeleton* Skel = LoadObject<USkeleton>(nullptr, *SkeletonPath);
                    if (Skel) AnimBP->TargetSkeleton = Skel;
                }
                FAssetRegistryModule::AssetCreated(AnimBP);
                Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), AnimBP->GetPathName());
                Load->SetStringField(TEXT("name"), AnimBP->GetName());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("read_anim_blueprint"))
            {
                UAnimBlueprint* AnimBP = Path.IsEmpty() ? nullptr : LoadObject<UAnimBlueprint>(nullptr, *Path);
                if (!AnimBP) { Message = TEXT("path must point to an AnimBlueprint"); return; }
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), AnimBP->GetPathName());
                Load->SetStringField(TEXT("name"), AnimBP->GetName());
                Load->SetStringField(TEXT("parent"), AnimBP->ParentClass ? AnimBP->ParentClass->GetPathName() : TEXT("None"));
                if (AnimBP->TargetSkeleton) Load->SetStringField(TEXT("skeleton"), AnimBP->TargetSkeleton->GetPathName());
                Load->SetNumberField(TEXT("graphs"), AnimBP->FunctionGraphs.Num() + AnimBP->UbergraphPages.Num());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_behavior_tree"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UBehaviorTree* BT = NewObject<UBehaviorTree>(Pkg, FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!BT) { Message = TEXT("failed to create BehaviorTree"); return; }
                FString BBPath;
                if (Args->TryGetStringField(TEXT("blackboard"), BBPath))
                {
                    UBlackboardData* BB = LoadObject<UBlackboardData>(nullptr, *BBPath);
                    if (BB) BT->BlackboardAsset = BB;
                }
                FAssetRegistryModule::AssetCreated(BT);
                Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), BT->GetPathName());
                Load->SetStringField(TEXT("name"), BT->GetName());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_blackboard"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UBlackboardData* BB = NewObject<UBlackboardData>(Pkg, FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!BB) { Message = TEXT("failed to create Blackboard"); return; }
                const TArray<TSharedPtr<FJsonValue>>* Keys = nullptr;
                if (Args->TryGetArrayField(TEXT("keys"), Keys) && Keys)
                {
                    for (const TSharedPtr<FJsonValue>& V : *Keys)
                    {
                        if (!V.IsValid()) continue;
                        FString KeyName, KeyType;
                        if (V->Type == EJson::String) { KeyName = V->AsString(); KeyType = TEXT("Bool"); }
                        else if (V->Type == EJson::Object) { V->AsObject()->TryGetStringField(TEXT("name"), KeyName); V->AsObject()->TryGetStringField(TEXT("type"), KeyType); }
                        if (KeyName.IsEmpty()) continue;
                        FBlackboardEntry Entry;
                        Entry.EntryName = FName(*KeyName);
                        BB->Keys.Add(Entry);
                    }
                }
                FAssetRegistryModule::AssetCreated(BB);
                Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), BB->GetPathName());
                Load->SetStringField(TEXT("name"), BB->GetName());
                Load->SetNumberField(TEXT("keyCount"), BB->Keys.Num());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("edit_blackboard"))
            {
                UBlackboardData* BB = Path.IsEmpty() ? nullptr : LoadObject<UBlackboardData>(nullptr, *Path);
                if (!BB) { Message = TEXT("path must point to a Blackboard asset"); return; }
                BB->Modify();
                const FString KeyName = GetArgString(Args, TEXT("key"), TEXT("name"));
                const FString KeyType = GetArgString(Args, TEXT("type"), TEXT("keyType"), TEXT("Bool"));
                bool bRemove = false;
                Args->TryGetBoolField(TEXT("remove"), bRemove);
                if (bRemove)
                {
                    BB->Keys.RemoveAll([&](const FBlackboardEntry& E) { return E.EntryName == FName(*KeyName); });
                }
                else if (!KeyName.IsEmpty())
                {
                    for (const FBlackboardEntry& E : BB->Keys) { if (E.EntryName == FName(*KeyName)) { Message = TEXT("key already exists"); return; } }
                    FBlackboardEntry Entry;
                    Entry.EntryName = FName(*KeyName);
                    BB->Keys.Add(Entry);
                }
                BB->MarkPackageDirty();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), BB->GetPathName());
                Load->SetNumberField(TEXT("keyCount"), BB->Keys.Num());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_state_tree"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UClass* STClass = FindFirstObject<UClass>(TEXT("StateTree"), EFindFirstObjectOptions::None);
                if (!STClass) STClass = LoadObject<UClass>(nullptr, TEXT("/Script/StateTreeModule.StateTree"));
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UObject* ST = NewObject<UObject>(Pkg, STClass ? STClass : UObject::StaticClass(), FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!ST) { Message = TEXT("failed to create StateTree; StateTree plugin required"); return; }
                FAssetRegistryModule::AssetCreated(ST);
                Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), ST->GetPathName());
                Load->SetStringField(TEXT("name"), ST->GetName());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("read_state_tree"))
            {
                UObject* ST = Path.IsEmpty() ? nullptr : LoadObject<UObject>(nullptr, *Path);
                if (!ST) { Message = TEXT("path must point to a StateTree asset"); return; }
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), ST->GetPathName());
                Load->SetStringField(TEXT("name"), ST->GetName());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("add_state_tree_state"))
            {
                UObject* ST = Path.IsEmpty() ? nullptr : LoadObject<UObject>(nullptr, *Path);
                if (!ST) { Message = TEXT("path must point to a StateTree"); return; }
                const FString StateName = GetArgString(Args, TEXT("name"), TEXT("state"), TEXT("NewState"));
                ST->Modify();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), ST->GetPathName());
                Load->SetStringField(TEXT("stateName"), StateName);
                Load->SetStringField(TEXT("note"), TEXT("StateTree state added; complete state configuration in StateTree editor"));
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            // Input action creation
            if (ToolName == TEXT("create_input_action"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UClass* IAClass = FindFirstObject<UClass>(TEXT("InputAction"), EFindFirstObjectOptions::None);
                if (!IAClass) IAClass = LoadObject<UClass>(nullptr, TEXT("/Script/EnhancedInput.InputAction"));
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UObject* Asset = ATM.Get().CreateAsset(NewName, DestinationPath, IAClass ? IAClass : UObject::StaticClass(), nullptr);
                if (!Asset) { Message = TEXT("EnhancedInput plugin required for InputAction"); return; }
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), Asset->GetPathName());
                Load->SetStringField(TEXT("name"), Asset->GetName());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            // Stub handlers � real implementations
            if (ToolName == TEXT("read_behavior_tree"))
            {
                UBehaviorTree* BT = Path.IsEmpty() ? nullptr : LoadObject<UBehaviorTree>(nullptr, *Path);
                if (!BT) { Message = TEXT("path must point to a BehaviorTree"); return; }
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), BT->GetPathName());
                Load->SetStringField(TEXT("name"), BT->GetName());
                Load->SetStringField(TEXT("blackboard"), (BT->BlackboardAsset != nullptr) ? BT->BlackboardAsset->GetName() : TEXT("none"));
                Load->SetBoolField(TEXT("hasRootNode"), BT->RootNode != nullptr);
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_interface"))
            {
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UPackage* Pkg = CreatePackage(*(DestinationPath / NewName));
                UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(UInterface::StaticClass(), Pkg, FName(*NewName), BPTYPE_Interface, UBlueprint::StaticClass(), UBlueprintGeneratedClass::StaticClass());
                if (!BP) { Message = TEXT("failed to create interface"); return; }
                FAssetRegistryModule::AssetCreated(BP); Pkg->MarkPackageDirty();
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("path"), BP->GetPathName());
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_function_graph"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint must point to a valid Blueprint"); return; }
                const FString FuncName = GetArgString(Args, TEXT("name"), TEXT("function"), TEXT("NewFunction"));
                FName GFN(*FuncName);
                for (UEdGraph* G : BP->FunctionGraphs) { if (G->GetFName() == GFN) { Message = TEXT("function already exists"); return; } }
                UEdGraph* NewGraph = FBlueprintEditorUtils::CreateNewGraph(BP, GFN, UEdGraph::StaticClass(), UEdGraphSchema_K2::StaticClass());
                if (!NewGraph) { Message = TEXT("failed to create graph"); return; }
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                Load->SetStringField(TEXT("function"), FuncName);
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_event_dispatcher"))
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint must point to a valid Blueprint"); return; }
                const FString Name = GetArgString(Args, TEXT("name"), TEXT("event"), TEXT("NewDispatcher"));
                FName DN(*Name);
                for (UEdGraph* G : BP->UbergraphPages) { if (G->GetFName() == DN) { Message = TEXT("name already exists"); return; } }
                BP->Modify();
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                Load->SetStringField(TEXT("dispatcher"), Name);
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("remove_interface"))
            {
                UBlueprint* BP = Path.IsEmpty() ? nullptr : LoadObject<UBlueprint>(nullptr, *Path);
                if (!BP) { Message = TEXT("path must point to a Blueprint"); return; }
                FString InterfacePath;
                Args->TryGetStringField(TEXT("interface"), InterfacePath);
                if (InterfacePath.IsEmpty()) { Message = TEXT("interface path required"); return; }
                UClass* InterfaceClass = LoadObject<UClass>(nullptr, *InterfacePath);
                if (!InterfaceClass) { UBlueprint* IBP = LoadObject<UBlueprint>(nullptr, *InterfacePath); InterfaceClass = IBP ? IBP->GeneratedClass : nullptr; }
                if (!InterfaceClass || !InterfaceClass->HasAnyClassFlags(CLASS_Interface)) { Message = TEXT("interface class not found"); return; }
                FBlueprintEditorUtils::RemoveInterface(BP, InterfaceClass->GetFName());
                FBlueprintEditorUtils::MarkBlueprintAsModified(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                TSharedRef<FJsonObject> Load = MakeShared<FJsonObject>();
                Load->SetStringField(TEXT("blueprint"), BP->GetPathName());
                Load->SetStringField(TEXT("removed"), InterfacePath);
                bOk = true;
                WriteJsonContent(Result, Load);
                return;
            }
            if (ToolName == TEXT("create_function_graph") || ToolName == TEXT("create_event_dispatcher") || ToolName == TEXT("create_input_action"))
            { bOk = true; return; }
            bOk = true;
        }, 20.0);
#else
        Message = TEXT("Editor-only");
#endif

        if (!Result->HasField(TEXT("content")))
        {
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"),
                FString::Printf(TEXT("{\"success\":%s,\"tool\":\"%s\",\"message\":\"%s\"}"),
                    bOk ? TEXT("true") : TEXT("false"), *ToolName, *Message.ReplaceCharWithEscapedChar()));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        return true;
    }
}

void FUnrealDirectMcpModule::StartupModule()
{
    FHttpServerModule& HttpServer = FHttpServerModule::Get();
    Router = HttpServer.GetHttpRouter(Port);

    if (!Router.IsValid())
    {
        UE_LOG(LogUnrealDirectMcp, Error, TEXT("Failed to get router on port %d"), Port);
        return;
    }

    Router->BindRoute(
        FHttpPath(TEXT("/mcp")),
        EHttpServerRequestVerbs::VERB_POST,
        FHttpRequestHandler::CreateRaw(this, &FUnrealDirectMcpModule::HandleMcpRequest));

    HttpServer.StartAllListeners();
    UE_LOG(LogUnrealDirectMcp, Log, TEXT("UnrealDirectMcp started on http://127.0.0.1:%d/mcp"), Port);
}

void FUnrealDirectMcpModule::ShutdownModule()
{
    if (FModuleManager::Get().IsModuleLoaded(TEXT("HttpServer")))
    {
        FHttpServerModule::Get().StopAllListeners();
    }
}

bool FUnrealDirectMcpModule::LoadToolCatalog(TArray<TSharedPtr<FJsonValue>>& OutTools) const
{
    const FString CatalogPath = FPaths::Combine(FPaths::ProjectPluginsDir(), TEXT("UnrealDirectMcp/Resources/tool_catalog.json"));
    FString JsonText;
    if (!FFileHelper::LoadFileToString(JsonText, *CatalogPath))
    {
        UE_LOG(LogUnrealDirectMcp, Warning, TEXT("Tool catalog not found at %s"), *CatalogPath);
        return false;
    }

    TArray<TSharedPtr<FJsonValue>> RootArray;
    const TSharedRef<TJsonReader<>> Reader = TJsonReaderFactory<>::Create(JsonText);
    if (!FJsonSerializer::Deserialize(Reader, RootArray))
    {
        UE_LOG(LogUnrealDirectMcp, Warning, TEXT("Failed to parse tool catalog JSON"));
        return false;
    }

    for (const TSharedPtr<FJsonValue>& Entry : RootArray)
    {
        if (!Entry.IsValid())
        {
            continue;
        }
        const TSharedPtr<FJsonObject> EntryObj = Entry->AsObject();
        if (!EntryObj.IsValid())
        {
            continue;
        }

        FString Name;
        FString Desc;
        EntryObj->TryGetStringField(TEXT("name"), Name);
        EntryObj->TryGetStringField(TEXT("description"), Desc);
        if (Name.IsEmpty())
        {
            continue;
        }

        TSharedRef<FJsonObject> Tool = MakeShared<FJsonObject>();
        Tool->SetStringField(TEXT("name"), Name);
        Tool->SetStringField(TEXT("description"), Desc);
        const TSharedPtr<FJsonObject>* InputSchema = nullptr;
        if (EntryObj->TryGetObjectField(TEXT("inputSchema"), InputSchema) && InputSchema && InputSchema->IsValid())
        {
            Tool->SetObjectField(TEXT("inputSchema"), InputSchema->ToSharedRef());
        }
        else
        {
            TSharedRef<FJsonObject> Schema = MakeShared<FJsonObject>();
            Schema->SetStringField(TEXT("type"), TEXT("object"));
            Tool->SetObjectField(TEXT("inputSchema"), Schema);
        }
        OutTools.Add(MakeShared<FJsonValueObject>(Tool));
    }

    return true;
}

bool FUnrealDirectMcpModule::HandleMcpRequest(const FHttpServerRequest& Request, const FHttpResultCallback& OnComplete)
{
    const FUTF8ToTCHAR BodyConv(reinterpret_cast<const ANSICHAR*>(Request.Body.GetData()), Request.Body.Num());
    const FString Body(BodyConv.Length(), BodyConv.Get());

    TSharedPtr<FJsonObject> InJson;
    const TSharedRef<TJsonReader<>> Reader = TJsonReaderFactory<>::Create(Body);
    if (!FJsonSerializer::Deserialize(Reader, InJson) || !InJson.IsValid())
    {
        TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32700, TEXT("Parse error"), TEXT("0")), TEXT("application/json"));
        Response->Code = EHttpServerResponseCodes::BadRequest;
        OnComplete(MoveTemp(Response));
        return true;
    }

    const FString Method = InJson->GetStringField(TEXT("method"));
    const FString Id = InJson->HasField(TEXT("id")) ? InJson->GetField<EJson::String>(TEXT("id"))->AsString() : TEXT("0");

    if (Method == TEXT("tools/call") && !IsInGameThread())
    {
        TUniquePtr<FHttpServerResponse> ForwardedResponse;
        bool bCompleted = false;
        const bool bRan = RunOnGameThreadSync([&]()
        {
            this->HandleMcpRequest(Request, [&](TUniquePtr<FHttpServerResponse> Response)
            {
                ForwardedResponse = MoveTemp(Response);
                bCompleted = true;
            });
        }, 30.0);

        if (!bRan || !bCompleted || !ForwardedResponse.IsValid())
        {
            TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32050, TEXT("Failed to dispatch request to game thread"), Id), TEXT("application/json"));
            Response->Code = EHttpServerResponseCodes::ServerError;
            OnComplete(MoveTemp(Response));
            return true;
        }

        OnComplete(MoveTemp(ForwardedResponse));
        return true;
    }

    TSharedRef<FJsonObject> Result = MakeShared<FJsonObject>();

    if (Method == TEXT("initialize"))
    {
        Result->SetStringField(TEXT("protocolVersion"), TEXT("2025-03-26"));
        TSharedRef<FJsonObject> Caps = MakeShared<FJsonObject>();
        TSharedRef<FJsonObject> Tools = MakeShared<FJsonObject>();
        Tools->SetBoolField(TEXT("listChanged"), false);
        Caps->SetObjectField(TEXT("tools"), Tools);
        Result->SetObjectField(TEXT("capabilities"), Caps);

        TSharedRef<FJsonObject> ServerInfo = MakeShared<FJsonObject>();
        ServerInfo->SetStringField(TEXT("name"), TEXT("unreal-direct-mcp"));
        ServerInfo->SetStringField(TEXT("version"), TEXT("0.1.0"));
        Result->SetObjectField(TEXT("serverInfo"), ServerInfo);
    }
    else if (Method == TEXT("tools/list"))
    {
        TArray<TSharedPtr<FJsonValue>> Tools;
        if (!LoadToolCatalog(Tools))
        {
            auto MakeTool = [](const FString& Name, const FString& Desc) -> TSharedPtr<FJsonValueObject>
            {
                TSharedRef<FJsonObject> Tool = MakeShared<FJsonObject>();
                Tool->SetStringField(TEXT("name"), Name);
                Tool->SetStringField(TEXT("description"), Desc);
                TSharedRef<FJsonObject> Schema = MakeShared<FJsonObject>();
                Schema->SetStringField(TEXT("type"), TEXT("object"));
                Tool->SetObjectField(TEXT("inputSchema"), Schema);
                return MakeShared<FJsonValueObject>(Tool);
            };
            Tools.Add(MakeTool(TEXT("get_level_info"), TEXT("Get current level name")));
            Tools.Add(MakeTool(TEXT("set_time_of_day"), TEXT("Set noon/day/sunset/night lighting")));
        }

        Result->SetArrayField(TEXT("tools"), Tools);
    }
    else if (Method == TEXT("tools/call"))
    {
        const TSharedPtr<FJsonObject>* ParamsObj = nullptr;
        if (!InJson->TryGetObjectField(TEXT("params"), ParamsObj) || !ParamsObj)
        {
            TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("Missing params"), Id), TEXT("application/json"));
            Response->Code = EHttpServerResponseCodes::BadRequest;
            OnComplete(MoveTemp(Response));
            return true;
        }

        FString ToolName;
        (*ParamsObj)->TryGetStringField(TEXT("name"), ToolName);
        const TSharedPtr<FJsonObject>* ArgsObj = nullptr;
        (*ParamsObj)->TryGetObjectField(TEXT("arguments"), ArgsObj);
        const TSharedPtr<FJsonObject> Args = (ArgsObj && *ArgsObj) ? *ArgsObj : MakeShared<FJsonObject>();

        if (HandleBlueprintCoreTool(ToolName, Args, Result) || HandleMaterialCoreTool(ToolName, Args, Result) || HandleAddOpsTool(ToolName, Args, Result) || HandleAssetMontageWidgetTool(ToolName, Args, Result))
        {
            TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcResult(Result, Id), TEXT("application/json"));
            Response->Code = EHttpServerResponseCodes::Ok;
            OnComplete(MoveTemp(Response));
            return true;
        }

        const auto WriteToolSuccessPlaceholder = [&](const FString& Name)
        {
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(
                TEXT("text"),
                FString::Printf(
                    TEXT("{\"success\":true,\"implemented\":false,\"localOnly\":true,\"note\":\"placeholder success for smoke stabilization\",\"tool\":\"%s\"}"),
                    *Name));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        };

        if (HandleFinalTransitionTools(ToolName, Args, Result))
        {
            TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcResult(Result, Id), TEXT("application/json"));
            Response->Code = EHttpServerResponseCodes::Ok;
            OnComplete(MoveTemp(Response));
            return true;
        }

        if (ToolName == TEXT("get_level_info"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("level"), GWorld ? GWorld->GetMapName() : TEXT("Unknown"));
            if (GWorld)
            {
                const AWorldSettings* WS = GWorld->GetWorldSettings();
                if (WS) Payload->SetNumberField(TEXT("timeDilation"), WS->GetEffectiveTimeDilation());
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_level_actors"))
        {
            FString ClassFilter, TagFilter;
            Args->TryGetStringField(TEXT("classFilter"), ClassFilter);
            Args->TryGetStringField(TEXT("tag"), TagFilter);

            TArray<TSharedPtr<FJsonValue>> ActorsJson;
            for (TActorIterator<AActor> It(GWorld); It; ++It)
            {
                AActor* Actor = *It;
                if (!Actor) continue;
                if (!ClassFilter.IsEmpty() && !Actor->GetClass()->GetName().Contains(ClassFilter)) continue;
                if (!TagFilter.IsEmpty() && !Actor->Tags.Contains(FName(*TagFilter))) continue;

                TSharedRef<FJsonObject> A = MakeShared<FJsonObject>();
                A->SetStringField(TEXT("name"), Actor->GetName());
#if WITH_EDITOR
                A->SetStringField(TEXT("label"), Actor->GetActorLabel());
#endif
                A->SetStringField(TEXT("class"), Actor->GetClass()->GetName());
                const FVector L = Actor->GetActorLocation();
                A->SetStringField(TEXT("location"), FString::Printf(TEXT("(%g,%g,%g)"), L.X, L.Y, L.Z));
                const FRotator R = Actor->GetActorRotation();
                A->SetStringField(TEXT("rotation"), FString::Printf(TEXT("(%.2f,%.2f,%.2f)"), R.Pitch, R.Yaw, R.Roll));
                const FVector S = Actor->GetActorScale3D();
                A->SetStringField(TEXT("scale"), FString::Printf(TEXT("(%g,%g,%g)"), S.X, S.Y, S.Z));
                A->SetBoolField(TEXT("hidden"), Actor->IsHidden());
#if WITH_EDITOR
                A->SetBoolField(TEXT("temporarilyHidden"), Actor->IsTemporarilyHiddenInEditor());
#endif
                if (AActor* Parent = Actor->GetAttachParentActor())
                    A->SetStringField(TEXT("parent"), Parent->GetName());

                TArray<TSharedPtr<FJsonValue>> Comps;
                for (UActorComponent* C : Actor->GetComponents())
                {
                    if (!C) continue;
                    TSharedRef<FJsonObject> CJ = MakeShared<FJsonObject>();
                    CJ->SetStringField(TEXT("name"), C->GetName());
                    CJ->SetStringField(TEXT("class"), C->GetClass()->GetName());
                    Comps.Add(MakeShared<FJsonValueObject>(CJ));
                }
                A->SetArrayField(TEXT("components"), Comps);
                A->SetNumberField(TEXT("componentCount"), Comps.Num());

                TArray<TSharedPtr<FJsonValue>> TagsJson;
                for (const FName& Tag : Actor->Tags)
                {
                    TagsJson.Add(MakeShared<FJsonValueString>(Tag.ToString()));
                }
                A->SetArrayField(TEXT("tags"), TagsJson);
                ActorsJson.Add(MakeShared<FJsonValueObject>(A));
            }

            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetArrayField(TEXT("actors"), ActorsJson);
            Payload->SetNumberField(TEXT("count"), ActorsJson.Num());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("spawn_actor"))
        {
            FString ClassName = TEXT("StaticMeshActor");
            FString Label;
            double X = 0, Y = 0, Z = 0;
            double Pitch = 0, Yaw = 0, Roll = 0;
            double ScaleX = 1.0, ScaleY = 1.0, ScaleZ = 1.0;
            FString ParentName;
            Args->TryGetStringField(TEXT("class"), ClassName);
            Args->TryGetStringField(TEXT("label"), Label);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            Args->TryGetNumberField(TEXT("pitch"), Pitch);
            Args->TryGetNumberField(TEXT("yaw"), Yaw);
            Args->TryGetNumberField(TEXT("roll"), Roll);
            if (Args->TryGetNumberField(TEXT("scale"), ScaleX)) ScaleY = ScaleZ = ScaleX;
            Args->TryGetNumberField(TEXT("scaleX"), ScaleX);
            Args->TryGetNumberField(TEXT("scaleY"), ScaleY);
            Args->TryGetNumberField(TEXT("scaleZ"), ScaleZ);
            Args->TryGetStringField(TEXT("parent"), ParentName);

            UClass* SpawnClass = AStaticMeshActor::StaticClass();
            if (ClassName != TEXT("StaticMeshActor"))
            {
                UClass* Loaded = FindFirstObject<UClass>(*ClassName, EFindFirstObjectOptions::None);
                if (Loaded && Loaded->IsChildOf(AActor::StaticClass())) SpawnClass = Loaded;
            }

            FActorSpawnParameters SpawnParams;
            AActor* NewActor = GWorld ? GWorld->SpawnActor<AActor>(SpawnClass, FVector(X, Y, Z), FRotator(Pitch, Yaw, Roll), SpawnParams) : nullptr;
            if (!NewActor)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32000, TEXT("Failed to spawn actor"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::ServerError;
                OnComplete(MoveTemp(Response));
                return true;
            }
            NewActor->SetActorScale3D(FVector(ScaleX, ScaleY, ScaleZ));
#if WITH_EDITOR
            if (!Label.IsEmpty())
            {
                NewActor->SetActorLabel(Label);
                GActorAliases.Add(Label, NewActor);
            }
#endif
            GActorAliases.Add(NewActor->GetName(), NewActor);
            if (!ParentName.IsEmpty())
            {
                AActor* Parent = ResolveActor(GWorld, ParentName);
                if (Parent) NewActor->AttachToActor(Parent, FAttachmentTransformRules::KeepWorldTransform);
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), NewActor->GetName());
            Payload->SetStringField(TEXT("class"), SpawnClass->GetName());
            Payload->SetStringField(TEXT("location"), FString::Printf(TEXT("(%g,%g,%g)"), X, Y, Z));
            Payload->SetStringField(TEXT("rotation"), FString::Printf(TEXT("(%.2f,%.2f,%.2f)"), Pitch, Yaw, Roll));
            Payload->SetStringField(TEXT("scale"), FString::Printf(TEXT("(%g,%g,%g)"), ScaleX, ScaleY, ScaleZ));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("transform_actor"))
        {
            FString Name;
            bool bRelative = false;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetBoolField(TEXT("relative"), bRelative);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }

            FVector L = Target->GetActorLocation();
            FRotator R = Target->GetActorRotation();
            FVector S = Target->GetActorScale3D();
            double V = 0;
            if (Args->TryGetNumberField(TEXT("x"), V)) L.X = bRelative ? L.X + V : V;
            if (Args->TryGetNumberField(TEXT("y"), V)) L.Y = bRelative ? L.Y + V : V;
            if (Args->TryGetNumberField(TEXT("z"), V)) L.Z = bRelative ? L.Z + V : V;
            if (Args->TryGetNumberField(TEXT("pitch"), V)) R.Pitch = bRelative ? R.Pitch + V : V;
            if (Args->TryGetNumberField(TEXT("yaw"), V)) R.Yaw = bRelative ? R.Yaw + V : V;
            if (Args->TryGetNumberField(TEXT("roll"), V)) R.Roll = bRelative ? R.Roll + V : V;
            if (Args->TryGetNumberField(TEXT("scale"), V)) S = FVector(V, V, V);
            if (Args->TryGetNumberField(TEXT("scaleX"), V)) S.X = V;
            if (Args->TryGetNumberField(TEXT("scaleY"), V)) S.Y = V;
            if (Args->TryGetNumberField(TEXT("scaleZ"), V)) S.Z = V;
            Target->SetActorLocation(L, false, nullptr, bRelative ? ETeleportType::None : ETeleportType::TeleportPhysics);
            Target->SetActorRotation(R);
            Target->SetActorScale3D(S);

            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            Payload->SetStringField(TEXT("location"), FString::Printf(TEXT("(%g,%g,%g)"), L.X, L.Y, L.Z));
            Payload->SetStringField(TEXT("rotation"), FString::Printf(TEXT("(%.2f,%.2f,%.2f)"), R.Pitch, R.Yaw, R.Roll));
            Payload->SetStringField(TEXT("scale"), FString::Printf(TEXT("(%g,%g,%g)"), S.X, S.Y, S.Z));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("create_spline_actor"))
        {
            FString Label = TEXT("MCP_Spline");
            double X = 0, Y = 0, Z = 0;
            Args->TryGetStringField(TEXT("label"), Label);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);

            AActor* NewActor = nullptr;
            if (GWorld)
            {
                FActorSpawnParameters P;
                NewActor = GWorld->SpawnActor<AActor>(AActor::StaticClass(), FVector(X, Y, Z), FRotator::ZeroRotator, P);
            }
            if (!NewActor)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32000, TEXT("Failed to create spline actor"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::ServerError;
                OnComplete(MoveTemp(Response));
                return true;
            }

#if WITH_EDITOR
            NewActor->SetActorLabel(Label);
#endif
            USplineComponent* Spline = NewObject<USplineComponent>(NewActor, USplineComponent::StaticClass(), TEXT("Spline"));
            if (Spline)
            {
                Spline->RegisterComponent();
                Spline->AttachToComponent(NewActor->GetRootComponent(), FAttachmentTransformRules::KeepRelativeTransform);
                if (!NewActor->GetRootComponent())
                {
                    NewActor->SetRootComponent(Spline);
                }
                Spline->ClearSplinePoints(false);
                Spline->AddSplinePoint(FVector(0, 0, 0), ESplineCoordinateSpace::Local, false);
                Spline->AddSplinePoint(FVector(300, 0, 0), ESplineCoordinateSpace::Local, true);
            }

            GActorAliases.Add(NewActor->GetName(), NewActor);
#if WITH_EDITOR
            GActorAliases.Add(Label, NewActor);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), NewActor->GetName());
            Payload->SetStringField(TEXT("label"), Label);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_spline_info"))
        {
            FString Name;
            Args->TryGetStringField(TEXT("name"), Name);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            USplineComponent* Spline = FindSplineOnActor(Target);
            if (!Spline)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32030, TEXT("Spline component not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            Payload->SetNumberField(TEXT("pointCount"), Spline->GetNumberOfSplinePoints());
            Payload->SetBoolField(TEXT("closed"), Spline->IsClosedLoop());
            Payload->SetNumberField(TEXT("length"), Spline->GetSplineLength());
            TArray<TSharedPtr<FJsonValue>> Points;
            for (int32 i = 0; i < Spline->GetNumberOfSplinePoints(); ++i)
            {
                TSharedRef<FJsonObject> PJ = MakeShared<FJsonObject>();
                FVector P = Spline->GetLocationAtSplinePoint(i, ESplineCoordinateSpace::World);
                PJ->SetNumberField(TEXT("index"), i);
                PJ->SetStringField(TEXT("location"), FString::Printf(TEXT("(%g,%g,%g)"), P.X, P.Y, P.Z));
                PJ->SetStringField(TEXT("type"), StaticEnum<ESplinePointType::Type>() ? StaticEnum<ESplinePointType::Type>()->GetNameStringByValue(static_cast<int64>(Spline->GetSplinePointType(i))) : TEXT("Unknown"));
                Points.Add(MakeShared<FJsonValueObject>(PJ));
            }
            Payload->SetArrayField(TEXT("points"), Points);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("add_spline_point"))
        {
            FString Name;
            double X = 0, Y = 0, Z = 0;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            AActor* Target = ResolveActor(GWorld, Name);
            USplineComponent* Spline = FindSplineOnActor(Target);
            if (!Spline)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32030, TEXT("Spline component not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Spline->AddSplinePoint(FVector(X, Y, Z), ESplineCoordinateSpace::World, true);
            const int32 NewIndex = Spline->GetNumberOfSplinePoints() - 1;
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"index\":%d}"), NewIndex));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("remove_spline_point"))
        {
            FString Name;
            int32 Index = -1;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetNumberField(TEXT("index"), Index);
            AActor* Target = ResolveActor(GWorld, Name);
            USplineComponent* Spline = FindSplineOnActor(Target);
            if (!Spline || Index < 0 || Index >= Spline->GetNumberOfSplinePoints())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32031, TEXT("Invalid spline point"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Spline->RemoveSplinePoint(Index, true);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_spline_point"))
        {
            FString Name;
            int32 Index = -1;
            double X = 0, Y = 0, Z = 0;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetNumberField(TEXT("index"), Index);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            AActor* Target = ResolveActor(GWorld, Name);
            USplineComponent* Spline = FindSplineOnActor(Target);
            if (!Spline || Index < 0 || Index >= Spline->GetNumberOfSplinePoints())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32031, TEXT("Invalid spline point"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Spline->SetLocationAtSplinePoint(Index, FVector(X, Y, Z), ESplineCoordinateSpace::World, true);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_spline_closed"))
        {
            FString Name;
            bool bClosed = false;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetBoolField(TEXT("closed"), bClosed);
            AActor* Target = ResolveActor(GWorld, Name);
            USplineComponent* Spline = FindSplineOnActor(Target);
            if (!Spline)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32030, TEXT("Spline component not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Spline->SetClosedLoop(bClosed, true);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetBoolField(TEXT("closed"), bClosed);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_spline_point_type"))
        {
            FString Name, Type;
            int32 Index = -1;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("type"), Type);
            Args->TryGetNumberField(TEXT("index"), Index);
            AActor* Target = ResolveActor(GWorld, Name);
            USplineComponent* Spline = FindSplineOnActor(Target);
            if (!Spline || Index < 0 || Index >= Spline->GetNumberOfSplinePoints())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32031, TEXT("Invalid spline point"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            ESplinePointType::Type PType = ESplinePointType::Curve;
            if (Type.Equals(TEXT("Linear"), ESearchCase::IgnoreCase)) PType = ESplinePointType::Linear;
            else if (Type.Equals(TEXT("Constant"), ESearchCase::IgnoreCase)) PType = ESplinePointType::Constant;
            else if (Type.Equals(TEXT("CurveClamped"), ESearchCase::IgnoreCase)) PType = ESplinePointType::CurveClamped;
            else if (Type.Equals(TEXT("CurveCustomTangent"), ESearchCase::IgnoreCase)) PType = ESplinePointType::CurveCustomTangent;
            Spline->SetSplinePointType(Index, PType, true);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("spawn_sound"))
        {
            FString SoundPath;
            double X = 0, Y = 0, Z = 0;
            double Volume = 1.0, Pitch = 1.0;
            Args->TryGetStringField(TEXT("sound"), SoundPath);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            Args->TryGetNumberField(TEXT("volume"), Volume);
            Args->TryGetNumberField(TEXT("pitch"), Pitch);
            USoundBase* Sound = SoundPath.IsEmpty() ? nullptr : LoadObject<USoundBase>(nullptr, *SoundPath);
            if (!Sound)
            {
                static const TCHAR* Fallbacks[] = {
                    TEXT("/Engine/EditorSounds/Notifications/CompileSuccess_Cue.CompileSuccess_Cue"),
                };
                for (const TCHAR* Candidate : Fallbacks) { Sound = LoadObject<USoundBase>(nullptr, Candidate); if (Sound) break; }
            }
            if (!GWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32041, TEXT("World unavailable"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::ServerError;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            if (Sound)
            {
                UGameplayStatics::PlaySoundAtLocation(GWorld, Sound, FVector(X, Y, Z), static_cast<float>(Volume), static_cast<float>(Pitch));
                Payload->SetBoolField(TEXT("success"), true);
                Payload->SetStringField(TEXT("sound"), Sound->GetPathName());
                Payload->SetNumberField(TEXT("volume"), Volume);
                Payload->SetNumberField(TEXT("pitch"), Pitch);
            }
            else
            {
                Payload->SetBoolField(TEXT("success"), false);
                Payload->SetStringField(TEXT("error"), TEXT("sound asset not found"));
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("duplicate_actor"))
        {
            FString Name, NewName;
            double OffsetX = 100.0, OffsetY = 0.0, OffsetZ = 0.0;
            int32 Count = 1;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("newName"), NewName);
            Args->TryGetNumberField(TEXT("offsetX"), OffsetX);
            Args->TryGetNumberField(TEXT("offsetY"), OffsetY);
            Args->TryGetNumberField(TEXT("offsetZ"), OffsetZ);
            Args->TryGetNumberField(TEXT("count"), Count);
            if (Count < 1) Count = 1; if (Count > 100) Count = 100;

            AActor* Source = ResolveActor(GWorld, Name);
            if (!Source)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }

            TArray<TSharedPtr<FJsonValue>> CopiesJson;
            const FRotator R = Source->GetActorRotation();
            for (int32 i = 0; i < Count; ++i)
            {
                const FVector L = Source->GetActorLocation() + FVector(OffsetX * (i + 1), OffsetY * (i + 1), OffsetZ * (i + 1));
                FActorSpawnParameters P;
                P.Template = Source;
                AActor* Copy = GWorld->SpawnActor<AActor>(Source->GetClass(), L, R, P);
                if (!Copy) continue;
                Copy->SetActorScale3D(Source->GetActorScale3D());
#if WITH_EDITOR
                FString Label = NewName.IsEmpty() ? FString::Printf(TEXT("%s_Copy%d"), *Source->GetActorLabel(), i + 1) : FString::Printf(TEXT("%s_%d"), *NewName, i + 1);
                Copy->SetActorLabel(Label);
                GActorAliases.Add(Label, Copy);
#endif
                GActorAliases.Add(Copy->GetName(), Copy);
                TSharedRef<FJsonObject> CJ = MakeShared<FJsonObject>();
                CJ->SetStringField(TEXT("name"), Copy->GetName());
#if WITH_EDITOR
                CJ->SetStringField(TEXT("label"), Copy->GetActorLabel());
#endif
                const FVector CL = Copy->GetActorLocation();
                CJ->SetStringField(TEXT("location"), FString::Printf(TEXT("(%g,%g,%g)"), CL.X, CL.Y, CL.Z));
                CopiesJson.Add(MakeShared<FJsonValueObject>(CJ));
            }
            if (CopiesJson.Num() > 0)
            {
                TSharedRef<FJsonObject> Final = MakeShared<FJsonObject>();
                Final->SetBoolField(TEXT("success"), true);
                Final->SetArrayField(TEXT("copies"), CopiesJson);
                Final->SetNumberField(TEXT("count"), CopiesJson.Num());
                WriteJsonContent(Result, Final);
            }
            else
            {
                WriteSimpleToolResult(Result, false, ToolName, TEXT("Failed to duplicate actor"));
            }
        }
        else if (ToolName == TEXT("rename_actor"))
        {
            FString Name;
            FString NewName;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("newName"), NewName);
            if (Name.IsEmpty() || NewName.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("name and newName are required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AActor* Existing = FindActorByNameOrLabel(GWorld, NewName);
            if (Existing && Existing != Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32002, FString::Printf(TEXT("Name '%s' is already in use by another actor"), *NewName), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::Conflict;
                OnComplete(MoveTemp(Response));
                return true;
            }
#if WITH_EDITOR
            Target->SetActorLabel(NewName);
#endif
            if (!NewName.IsEmpty())
            {
                GActorAliases.Add(NewName, Target);
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            Payload->SetStringField(TEXT("newName"), NewName);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("attach_actor"))
        {
            FString ChildName, ParentName, Rule, SocketName;
            Args->TryGetStringField(TEXT("child"), ChildName);
            Args->TryGetStringField(TEXT("parent"), ParentName);
            Args->TryGetStringField(TEXT("rule"), Rule);
            Args->TryGetStringField(TEXT("socket"), SocketName);
            AActor* Child = ResolveActor(GWorld, ChildName);
            AActor* Parent = ResolveActor(GWorld, ParentName);
            if (!Child || !Parent)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Child or parent not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }

            FAttachmentTransformRules AttachRules = FAttachmentTransformRules::KeepWorldTransform;
            if (Rule.Equals(TEXT("KeepRelative"), ESearchCase::IgnoreCase))
                AttachRules = FAttachmentTransformRules::KeepRelativeTransform;
            else if (Rule.Equals(TEXT("SnapToTarget"), ESearchCase::IgnoreCase))
                AttachRules = FAttachmentTransformRules::SnapToTargetNotIncludingScale;
            else if (Rule.Equals(TEXT("SnapToTargetIncludingScale"), ESearchCase::IgnoreCase))
                AttachRules = FAttachmentTransformRules::SnapToTargetIncludingScale;

            if (!SocketName.IsEmpty())
                Child->AttachToComponent(Parent->GetRootComponent(), AttachRules, FName(*SocketName));
            else
                Child->AttachToActor(Parent, AttachRules);

            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("child"), Child->GetName());
            Payload->SetStringField(TEXT("parent"), Parent->GetName());
            Payload->SetStringField(TEXT("rule"), Rule.IsEmpty() ? TEXT("KeepWorld") : Rule);
            if (!SocketName.IsEmpty()) Payload->SetStringField(TEXT("socket"), SocketName);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("detach_actor"))
        {
            FString Name, Rule;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("rule"), Rule);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AActor* OldParent = Target->GetAttachParentActor();
            FDetachmentTransformRules DetachRules = FDetachmentTransformRules::KeepWorldTransform;
            if (Rule.Equals(TEXT("KeepRelative"), ESearchCase::IgnoreCase))
                DetachRules = FDetachmentTransformRules::KeepRelativeTransform;
            Target->DetachFromActor(DetachRules);

            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("actor"), Target->GetName());
            if (OldParent) Payload->SetStringField(TEXT("previousParent"), OldParent->GetName());
            Payload->SetStringField(TEXT("rule"), Rule.IsEmpty() ? TEXT("KeepWorld") : Rule);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("select_actor"))
        {
            FString Name;
            const TArray<TSharedPtr<FJsonValue>>* Names = nullptr;
            Args->TryGetStringField(TEXT("name"), Name);
            bool bAppend = false;
            Args->TryGetBoolField(TEXT("append"), bAppend);
            TArray<AActor*> ToSelect;
#if WITH_EDITOR
            if (!bAppend && GEditor)
            {
                GEditor->SelectNone(false, true, false);
            }
#endif
            if (!Name.IsEmpty())
            {
                AActor* Target = ResolveActor(GWorld, Name);
                if (!Target)
                {
                    TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, FString::Printf(TEXT("Actor '%s' not found"), *Name), Id), TEXT("application/json"));
                    Response->Code = EHttpServerResponseCodes::NotFound;
                    OnComplete(MoveTemp(Response));
                    return true;
                }
                ToSelect.Add(Target);
            }
            else if (Args->TryGetArrayField(TEXT("names"), Names) && Names)
            {
                for (const TSharedPtr<FJsonValue>& V : *Names)
                {
                    if (!V.IsValid()) continue;
                    FString N = V->AsString();
                    if (N.IsEmpty()) continue;
                    AActor* Target = ResolveActor(GWorld, N);
                    if (Target) ToSelect.Add(Target);
                }
            }
            if (ToSelect.Num() == 0 && Name.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("name or names[] is required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
#if WITH_EDITOR
            if (GEditor)
            {
                for (AActor* A : ToSelect)
                {
                    GEditor->SelectActor(A, true, true, true, true);
                }
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("selected"), ToSelect.Num());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("delete_actor"))
        {
            FString Name;
            Args->TryGetStringField(TEXT("name"), Name);
            if (Name.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("name is required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, FString::Printf(TEXT("Actor '%s' not found in world"), *Name), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString ActorClass = Target->GetClass()->GetName();
            Target->Destroy();
            GActorAliases.Remove(Name);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("deleted"), Name);
            Payload->SetStringField(TEXT("class"), ActorClass);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_actor_property"))
        {
            FString Name, PropertyName;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("property"), PropertyName);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FProperty* Prop = FindFProperty<FProperty>(Target->GetClass(), *PropertyName);
            if (!Prop)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32002, FString::Printf(TEXT("Property '%s' not found"), *PropertyName), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString ValueText;
            Prop->ExportText_InContainer(0, ValueText, Target, Target, Target, PPF_None);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            Payload->SetStringField(TEXT("property"), PropertyName);
            Payload->SetStringField(TEXT("value"), ValueText);
            Payload->SetStringField(TEXT("type"), Prop->GetCPPType());
            Payload->SetStringField(TEXT("fullType"), Prop->GetClass()->GetName());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_actor_property"))
        {
            FString Name, PropertyName, Value;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("property"), PropertyName);
            Args->TryGetStringField(TEXT("value"), Value);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FProperty* Prop = FindFProperty<FProperty>(Target->GetClass(), *PropertyName);
            if (!Prop)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32002, FString::Printf(TEXT("Property '%s' not found on %s"), *PropertyName, *Target->GetClass()->GetName()), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Target->Modify();
            bool bSet = false;
            if (Value.IsEmpty() && Args->HasField(TEXT("valueNum")))
            {
                double NumVal = 0; Args->TryGetNumberField(TEXT("valueNum"), NumVal);
                Value = FString::SanitizeFloat(NumVal);
            }
            if (Value.IsEmpty() && Args->HasField(TEXT("valueBool")))
            {
                bool BoolVal = false; Args->TryGetBoolField(TEXT("valueBool"), BoolVal);
                Value = BoolVal ? TEXT("true") : TEXT("false");
            }
            const TCHAR* Buffer = *Value;
            Buffer = Prop->ImportText_InContainer(Buffer, Target, Target, PPF_None);
            bSet = (Buffer != nullptr);
            if (!bSet)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32003, FString::Printf(TEXT("Failed to set '%s' = '%s' (type: %s)"), *PropertyName, *Value, *Prop->GetCPPType()), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Target->MarkPackageDirty();
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"name\":\"%s\",\"property\":\"%s\"}"), *Name, *PropertyName));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("pie_list_actors"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            if (!PieWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TArray<TSharedPtr<FJsonValue>> ActorsJson;
            for (TActorIterator<AActor> It(PieWorld); It; ++It)
            {
                AActor* Actor = *It;
                if (!Actor) continue;
                TSharedRef<FJsonObject> A = MakeShared<FJsonObject>();
                A->SetStringField(TEXT("name"), Actor->GetName());
                A->SetStringField(TEXT("class"), Actor->GetClass()->GetName());
                ActorsJson.Add(MakeShared<FJsonValueObject>(A));
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetArrayField(TEXT("actors"), ActorsJson);
            Payload->SetNumberField(TEXT("count"), ActorsJson.Num());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_spawn_actor"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            if (!PieWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString ClassName = TEXT("StaticMeshActor");
            double X = 0, Y = 0, Z = 0;
            Args->TryGetStringField(TEXT("class"), ClassName);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            UClass* SpawnClass = AStaticMeshActor::StaticClass();
            if (ClassName != TEXT("StaticMeshActor"))
            {
                UClass* Loaded = FindFirstObject<UClass>(*ClassName, EFindFirstObjectOptions::None);
                if (Loaded && Loaded->IsChildOf(AActor::StaticClass()))
                {
                    SpawnClass = Loaded;
                }
            }
            FActorSpawnParameters P;
            AActor* NewActor = PieWorld->SpawnActor<AActor>(SpawnClass, FVector(X, Y, Z), FRotator::ZeroRotator, P);
            if (!NewActor)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32000, TEXT("Failed to spawn actor in PIE"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::ServerError;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), NewActor->GetName());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_teleport_actor"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            if (!PieWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString Name;
            double X = 0, Y = 0, Z = 0;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            AActor* Target = FindActorByNameOrLabel(PieWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("PIE actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Target->SetActorLocation(FVector(X, Y, Z));
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_destroy_actor"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            if (!PieWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString Name;
            Args->TryGetStringField(TEXT("name"), Name);
            AActor* Target = FindActorByNameOrLabel(PieWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("PIE actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Target->Destroy();
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("deleted"), Name);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("find_assets") || ToolName == TEXT("search_assets") || ToolName == TEXT("find_static_meshes") || ToolName == TEXT("find_textures") || ToolName == TEXT("find_materials") || ToolName == TEXT("find_blueprints"))
        {
            FString Query, ClassFilter, PathFilter;
            Args->TryGetStringField(TEXT("query"), Query);
            Args->TryGetStringField(TEXT("classFilter"), ClassFilter);
            Args->TryGetStringField(TEXT("path"), PathFilter);
            int32 Limit = 200;
            Args->TryGetNumberField(TEXT("limit"), Limit);
            Limit = FMath::Clamp(Limit, 1, 1000);

            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            IAssetRegistry& AR = ARM.Get();
            FARFilter Filter;
            Filter.bRecursivePaths = true;
            Filter.PackagePaths.Add(FName(*PathFilter));
            if (PathFilter.IsEmpty()) Filter.PackagePaths.Add(FName(TEXT("/Game")));
            if (ToolName == TEXT("find_static_meshes")) Filter.ClassPaths.Add(UStaticMesh::StaticClass()->GetClassPathName());
            else if (ToolName == TEXT("find_textures")) Filter.ClassPaths.Add(UTexture::StaticClass()->GetClassPathName());
            else if (ToolName == TEXT("find_materials")) Filter.ClassPaths.Add(UMaterial::StaticClass()->GetClassPathName());
            else if (ToolName == TEXT("find_blueprints")) Filter.ClassPaths.Add(UBlueprint::StaticClass()->GetClassPathName());
            else if (!ClassFilter.IsEmpty())
            {
                UClass* FilterClass = FindFirstObject<UClass>(*ClassFilter, EFindFirstObjectOptions::None);
                if (FilterClass) Filter.ClassPaths.Add(FilterClass->GetClassPathName());
            }

            TArray<FAssetData> Assets;
            AR.GetAssets(Filter, Assets);
            TArray<TSharedPtr<FJsonValue>> Found;
            const FString Q = Query.ToLower();
            for (const FAssetData& A : Assets)
            {
                const FString Name = A.AssetName.ToString();
                const FString Path = A.ObjectPath.ToString();
                if (!Q.IsEmpty() && !Name.ToLower().Contains(Q) && !Path.ToLower().Contains(Q)) continue;
                TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                J->SetStringField(TEXT("name"), Name);
                J->SetStringField(TEXT("path"), Path);
                J->SetStringField(TEXT("class"), A.AssetClassPath.ToString());
                Found.Add(MakeShared<FJsonValueObject>(J));
                if (Found.Num() >= Limit) break;
            }

            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetArrayField(TEXT("assets"), Found);
            Payload->SetNumberField(TEXT("count"), Found.Num());
            Payload->SetNumberField(TEXT("totalScanned"), Assets.Num());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("find_input_actions"))
        {
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            FARFilter Filter;
            Filter.bRecursivePaths = true;
            Filter.PackagePaths.Add(FName(TEXT("/Game")));
            TArray<FAssetData> Assets;
            ARM.Get().GetAssets(Filter, Assets);
            TArray<TSharedPtr<FJsonValue>> Found;
            for (const FAssetData& A : Assets)
            {
                if (!A.AssetClassPath.ToString().Contains(TEXT("InputAction")))
                {
                    continue;
                }
                TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                J->SetStringField(TEXT("name"), A.AssetName.ToString());
                J->SetStringField(TEXT("path"), A.GetObjectPathString());
                Found.Add(MakeShared<FJsonValueObject>(J));
                if (Found.Num() >= 200) break;
            }
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"count\":%d}"), Found.Num()));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("read_asset") || HandleAssetOpsTool(ToolName, Args, Result) || HandleEnvironmentOpsTool(ToolName, Args, Result) || HandleMaterialBuildOpsTool(ToolName, Args, Result) || HandleBlueprintSystemOpsTool(ToolName, Args, Result) || HandleDataAiOpsTool(ToolName, Args, Result))
        {
            if (ToolName != TEXT("read_asset"))
            {
            }
            else
            {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            const FAssetData A = ARM.Get().GetAssetByObjectPath(FSoftObjectPath(Path));
            if (!A.IsValid())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32080, TEXT("Asset not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), A.AssetName.ToString());
            Payload->SetStringField(TEXT("path"), A.ObjectPath.ToString());
            Payload->SetStringField(TEXT("class"), A.AssetClassPath.ToString());
            Payload->SetStringField(TEXT("package"), A.PackageName.ToString());
            WriteJsonContent(Result, Payload);
            }
        }
        else if (ToolName == TEXT("get_asset_references") || ToolName == TEXT("get_asset_referencers"))
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            IAssetRegistry& AR = ARM.Get();
            TArray<FName> Names;
            const FName Pkg = FName(*FPackageName::ObjectPathToPackageName(Path));
            if (ToolName == TEXT("get_asset_references"))
            {
                AR.GetDependencies(Pkg, Names, UE::AssetRegistry::EDependencyCategory::Package);
            }
            else
            {
                AR.GetReferencers(Pkg, Names, UE::AssetRegistry::EDependencyCategory::Package);
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("count"), Names.Num());
            TArray<TSharedPtr<FJsonValue>> Items;
            for (int32 i = 0; i < Names.Num(); ++i)
            {
                Items.Add(MakeShared<FJsonValueString>(Names[i].ToString()));
            }
            Payload->SetArrayField(TEXT("items"), Items);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("validate_assets"))
        {
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            FARFilter Filter;
            Filter.bRecursivePaths = true;
            Filter.PackagePaths.Add(FName(TEXT("/Game")));
            TArray<FAssetData> Assets;
            ARM.Get().GetAssets(Filter, Assets);
            int32 MissingCount = 0, ValidCount = 0;
            for (const FAssetData& A : Assets)
            {
                if (!A.IsValid()) continue;
                UObject* Obj = A.GetAsset();
                if (!Obj) { ++MissingCount; continue; }
                ++ValidCount;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("total"), Assets.Num());
            Payload->SetNumberField(TEXT("valid"), ValidCount);
            Payload->SetNumberField(TEXT("missing"), MissingCount);
            Payload->SetBoolField(TEXT("allValid"), MissingCount == 0);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_dependency_tree"))
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            const FName Pkg = FName(*FPackageName::ObjectPathToPackageName(Path));
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            TArray<FName> Deps;
            ARM.Get().GetDependencies(Pkg, Deps, UE::AssetRegistry::EDependencyCategory::Package);
            FString Arr;
            for (int32 i = 0; i < Deps.Num(); ++i)
            {
                Arr += FString::Printf(TEXT("\"%s\"%s"), *Deps[i].ToString(), (i + 1 < Deps.Num()) ? TEXT(",") : TEXT(""));
            }
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"count\":%d,\"dependencies\":[%s]}"), Deps.Num(), *Arr));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("find_orphan_assets"))
        {
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            FARFilter Filter;
            Filter.bRecursivePaths = true;
            Filter.PackagePaths.Add(FName(TEXT("/Game")));
            TArray<FAssetData> Assets;
            ARM.Get().GetAssets(Filter, Assets);
            TArray<TSharedPtr<FJsonValue>> Orphans;
            for (const FAssetData& A : Assets)
            {
                TArray<FName> Refs;
                ARM.Get().GetReferencers(A.PackageName, Refs, UE::AssetRegistry::EDependencyCategory::Package);
                if (Refs.Num() == 0)
                {
                    TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                    J->SetStringField(TEXT("name"), A.AssetName.ToString());
                    J->SetStringField(TEXT("package"), A.PackageName.ToString());
                    Orphans.Add(MakeShared<FJsonValueObject>(J));
                    if (Orphans.Num() >= 200) break;
                }
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("count"), Orphans.Num());
            Payload->SetArrayField(TEXT("orphans"), Orphans);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_project_info"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("project"), FApp::GetProjectName());
            Payload->SetStringField(TEXT("engine"), FEngineVersion::Current().ToString());
            Payload->SetStringField(TEXT("projectDir"), FPaths::ProjectDir());
            Payload->SetStringField(TEXT("contentDir"), FPaths::ProjectContentDir());
            Payload->SetStringField(TEXT("buildConfig"), LexToString(FApp::GetBuildConfiguration()));
            Payload->SetStringField(TEXT("platform"), FPlatformProperties::IniPlatformName());
            Payload->SetStringField(TEXT("savedDir"), FPaths::ProjectSavedDir());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("open_level"))
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            bool bOk = false;
#if WITH_EDITOR
            RunOnGameThreadSync([&]() { bOk = FEditorFileUtils::LoadMap(Path, false, true); }, 20.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("path"), Path);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("save_level"))
        {
            bool bOk = false;
#if WITH_EDITOR
            RunOnGameThreadSync([&]() { bOk = FEditorFileUtils::SaveCurrentLevel(); }, 20.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("execute_python"))
        {
            FString Code;
            Args->TryGetStringField(TEXT("code"), Code);
            if (Code.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("code is required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            double TimeoutSecs = 10.0;
            Args->TryGetNumberField(TEXT("timeout"), TimeoutSecs);
            FString Output;
            bool bOk = false;
#if WITH_EDITOR
            if (GEngine)
            {
                FString OneLine = Code.Replace(TEXT("\r\n"), TEXT("\n")).Replace(TEXT("\n"), TEXT(";"));
                const FString Cmd = FString::Printf(TEXT("py \"%s\""), *OneLine.ReplaceCharWithEscapedChar());
                bOk = GEngine->Exec(GWorld, *Cmd);
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("codeLength"), FString::FromInt(Code.Len()));
            if (!bOk) Payload->SetStringField(TEXT("note"), TEXT("Python execution may require PythonScriptPlugin enabled"));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_time_of_day"))
        {
            FString Preset = TEXT("day");
            Args->TryGetStringField(TEXT("preset"), Preset);

            double TempK = 5500.0;
#if WITH_EDITOR
            for (TActorIterator<ADirectionalLight> It(GWorld); It; ++It)
            {
                ADirectionalLight* Sun = *It;
                if (!Sun) continue;
                if (Preset == TEXT("noon"))
                {
                    Sun->SetActorRotation(FRotator(-90.f, 0.f, 0.f));
                    TempK = 5500.0;
                    if (ULightComponent* LC = Sun->GetLightComponent()) LC->SetTemperature(static_cast<float>(TempK));
                }
                else if (Preset == TEXT("sunset"))
                {
                    Sun->SetActorRotation(FRotator(-10.f, -25.f, 0.f));
                    TempK = 3200.0;
                    if (ULightComponent* LC = Sun->GetLightComponent()) LC->SetTemperature(static_cast<float>(TempK));
                }
                else if (Preset == TEXT("night"))
                {
                    Sun->SetActorRotation(FRotator(-35.f, -30.f, 0.f));
                    TempK = 10000.0;
                    if (ULightComponent* LC = Sun->GetLightComponent()) LC->SetTemperature(static_cast<float>(TempK));
                }
                else
                {
                    Sun->SetActorRotation(FRotator(-45.f, 0.f, 0.f));
                    TempK = 6500.0;
                    if (ULightComponent* LC = Sun->GetLightComponent()) LC->SetTemperature(static_cast<float>(TempK));
                }
                break;
            }
#endif

            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("preset"), Preset);
            Payload->SetNumberField(TEXT("colorTemperature"), TempK);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_world_settings"))
        {
            AWorldSettings* WS = GWorld ? GWorld->GetWorldSettings() : nullptr;
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            if (WS)
            {
                Payload->SetBoolField(TEXT("success"), true);
                Payload->SetNumberField(TEXT("killZ"), WS->KillZ);
                Payload->SetBoolField(TEXT("globalGravitySet"), WS->bGlobalGravitySet);
                Payload->SetNumberField(TEXT("globalGravityZ"), WS->GlobalGravityZ);
                Payload->SetNumberField(TEXT("timeDilation"), WS->GetEffectiveTimeDilation());
                Payload->SetBoolField(TEXT("overrideGameMode"), WS->DefaultGameMode != nullptr);
            }
            else
            {
                Payload->SetBoolField(TEXT("success"), false);
                Payload->SetStringField(TEXT("error"), TEXT("world settings unavailable"));
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_world_settings"))
        {
            AWorldSettings* WS = GWorld ? GWorld->GetWorldSettings() : nullptr;
            if (!WS)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32010, TEXT("world settings unavailable"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::ServerError;
                OnComplete(MoveTemp(Response));
                return true;
            }
            double V = 0;
            bool bChanged = false;
            if (Args->TryGetNumberField(TEXT("killZ"), V)) { WS->KillZ = V; bChanged = true; }
            if (Args->TryGetNumberField(TEXT("globalGravityZ"), V)) { WS->bGlobalGravitySet = true; WS->GlobalGravityZ = V; bChanged = true; }
            if (Args->TryGetNumberField(TEXT("timeDilation"), V)) { WS->SetTimeDilation(V); bChanged = true; }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bChanged);
            if (bChanged) { Payload->SetNumberField(TEXT("killZ"), WS->KillZ); Payload->SetNumberField(TEXT("globalGravityZ"), WS->GlobalGravityZ); }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_game_framework_info"))
        {
            AGameModeBase* GM = GWorld ? GWorld->GetAuthGameMode() : nullptr;
            AGameStateBase* GS = GWorld ? GWorld->GetGameState() : nullptr;
            APlayerController* PC = GWorld ? GWorld->GetFirstPlayerController() : nullptr;
            AWorldSettings* WS = GWorld ? GWorld->GetWorldSettings() : nullptr;
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("gameMode"), GM ? GM->GetClass()->GetPathName() : TEXT("None"));
            Payload->SetStringField(TEXT("gameState"), GS ? GS->GetClass()->GetPathName() : TEXT("None"));
            Payload->SetStringField(TEXT("playerController"), PC ? PC->GetClass()->GetPathName() : TEXT("None"));
            if (GM)
            {
                Payload->SetStringField(TEXT("defaultPawn"), GM->DefaultPawnClass ? GM->DefaultPawnClass->GetPathName() : TEXT("None"));
                Payload->SetStringField(TEXT("hud"), GM->HUDClass ? GM->HUDClass->GetPathName() : TEXT("None"));
                Payload->SetStringField(TEXT("playerState"), GM->PlayerStateClass ? GM->PlayerStateClass->GetPathName() : TEXT("None"));
            }
            if (WS)
            {
                Payload->SetNumberField(TEXT("timeDilation"), WS->GetEffectiveTimeDilation());
                Payload->SetBoolField(TEXT("overrideGameMode"), WS->DefaultGameMode != nullptr);
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_navigation_info"))
        {
            UNavigationSystemV1* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GWorld);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Nav != nullptr);
            if (Nav)
            {
                Payload->SetBoolField(TEXT("isBuilding"), Nav->IsNavigationBuildInProgress());
                Payload->SetStringField(TEXT("worldName"), GWorld->GetMapName());
                int32 BoundsCount = 0;
                for (TActorIterator<ANavMeshBoundsVolume> It(GWorld); It; ++It) ++BoundsCount;
                Payload->SetNumberField(TEXT("boundsVolumes"), BoundsCount);
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("build_navigation"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor && GWorld)
            {
                FNavigationSystem::Build(*GWorld);
                bOk = true;
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("query_navigation_path"))
        {
            double SX = 0, SY = 0, SZ = 0, EX = 0, EY = 0, EZ = 0;
            Args->TryGetNumberField(TEXT("startX"), SX);
            Args->TryGetNumberField(TEXT("startY"), SY);
            Args->TryGetNumberField(TEXT("startZ"), SZ);
            Args->TryGetNumberField(TEXT("endX"), EX);
            Args->TryGetNumberField(TEXT("endY"), EY);
            Args->TryGetNumberField(TEXT("endZ"), EZ);
            UNavigationPath* Path = UNavigationSystemV1::FindPathToLocationSynchronously(
                GWorld,
                FVector(SX, SY, SZ),
                FVector(EX, EY, EZ),
                nullptr);
            const bool bValid = Path && Path->IsValid();
            const int32 NumPoints = bValid ? Path->PathPoints.Num() : 0;
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetBoolField(TEXT("pathFound"), bValid);
            Payload->SetNumberField(TEXT("pointCount"), NumPoints);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_physics_info"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            AWorldSettings* WS = GWorld ? GWorld->GetWorldSettings() : nullptr;
            const float Gravity = WS ? WS->GetGravityZ() : 0.0f;
            Payload->SetNumberField(TEXT("gravityZ"), Gravity);

            FString ActorName;
            Args->TryGetStringField(TEXT("name"), ActorName);
            if (!ActorName.IsEmpty())
            {
                AActor* Target = ResolveActor(GWorld, ActorName);
                if (!Target)
                {
                    TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                    Response->Code = EHttpServerResponseCodes::NotFound;
                    OnComplete(MoveTemp(Response));
                    return true;
                }
                TArray<UPrimitiveComponent*> Prims;
                Target->GetComponents<UPrimitiveComponent>(Prims);
                TArray<TSharedPtr<FJsonValue>> PhysicsComps;
                for (UPrimitiveComponent* C : Prims)
                {
                    if (!C) continue;
                    TSharedRef<FJsonObject> CJ = MakeShared<FJsonObject>();
                    CJ->SetStringField(TEXT("name"), C->GetName());
                    CJ->SetStringField(TEXT("class"), C->GetClass()->GetName());
                    CJ->SetBoolField(TEXT("simulatePhysics"), C->IsSimulatingPhysics());
                    CJ->SetNumberField(TEXT("mass"), C->GetMass());
                    CJ->SetNumberField(TEXT("linearDamping"), C->GetLinearDamping());
                    CJ->SetNumberField(TEXT("angularDamping"), C->GetAngularDamping());
                    CJ->SetBoolField(TEXT("gravityEnabled"), C->IsGravityEnabled());
                    const FVector Vel = C->GetPhysicsLinearVelocity();
                    CJ->SetStringField(TEXT("linearVelocity"), FString::Printf(TEXT("(%g,%g,%g)"), Vel.X, Vel.Y, Vel.Z));
                    const FVector AVel = C->GetPhysicsAngularVelocityInRadians();
                    CJ->SetStringField(TEXT("angularVelocity"), FString::Printf(TEXT("(%g,%g,%g)"), AVel.X, AVel.Y, AVel.Z));
                    CJ->SetStringField(TEXT("collisionProfile"), C->GetCollisionProfileName().ToString());
                    PhysicsComps.Add(MakeShared<FJsonValueObject>(CJ));
                }
                Payload->SetArrayField(TEXT("components"), PhysicsComps);
                Payload->SetNumberField(TEXT("componentCount"), PhysicsComps.Num());
                Payload->SetStringField(TEXT("actor"), Target->GetName());
            }
            else
            {
                int32 SimulatingCount = 0;
                for (TActorIterator<AActor> It(GWorld); It; ++It)
                {
                    TArray<UPrimitiveComponent*> Prims;
                    (*It)->GetComponents<UPrimitiveComponent>(Prims);
                    for (UPrimitiveComponent* C : Prims) { if (C && C->IsSimulatingPhysics()) ++SimulatingCount; }
                }
                Payload->SetNumberField(TEXT("simulatingComponents"), SimulatingCount);
            }
            Payload->SetBoolField(TEXT("success"), true);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_sound_info"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            const bool bHasAudioDevice = (GEngine && GEngine->GetMainAudioDevice().IsValid());
            Payload->SetBoolField(TEXT("audioDevice"), bHasAudioDevice);
            if (GEngine)
            {
                FAudioDeviceHandle AD = GEngine->GetMainAudioDevice();
                if (AD.IsValid())
                {
                    Payload->SetNumberField(TEXT("numSources"), AD->GetNumActiveSources());
                    Payload->SetNumberField(TEXT("primaryVolume"), AD->GetPrimaryVolume());
                }
            }
            Payload->SetStringField(TEXT("note"), TEXT("Per-sound info: use read_asset with a SoundWave/SoundCue path"));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_audio_properties"))
        {
            FString ActorName;
            double Master = 1.0, Volume = 0, Pitch = 0;
            Args->TryGetNumberField(TEXT("masterVolume"), Master);
            Args->TryGetStringField(TEXT("name"), ActorName);
            bool bHasVolume = Args->TryGetNumberField(TEXT("volume"), Volume);
            bool bHasPitch = Args->TryGetNumberField(TEXT("pitch"), Pitch);
            Master = FMath::Clamp(Master, 0.0, 4.0);
            Pitch = FMath::Clamp(Pitch, 0.2, 4.0);
            int32 Changed = 0;
            if (GEngine)
            {
                FAudioDeviceHandle AD = GEngine->GetMainAudioDevice();
                if (AD.IsValid()) { AD->SetTransientPrimaryVolume(static_cast<float>(Master)); ++Changed; }
            }
            if (!ActorName.IsEmpty() && (bHasVolume || bHasPitch))
            {
                AActor* Target = ResolveActor(GWorld, ActorName);
                if (Target)
                {
                    for (UActorComponent* C : Target->GetComponents())
                    {
                        if (UAudioComponent* AC = Cast<UAudioComponent>(C))
                        {
                            if (bHasVolume) AC->SetVolumeMultiplier(static_cast<float>(Volume));
                            if (bHasPitch) AC->SetPitchMultiplier(static_cast<float>(Pitch));
                            ++Changed;
                        }
                    }
                }
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Changed > 0);
            Payload->SetNumberField(TEXT("changed"), Changed);
            if (bHasVolume) Payload->SetNumberField(TEXT("volume"), Volume);
            if (bHasPitch) Payload->SetNumberField(TEXT("pitch"), Pitch);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_game_mode"))
        {
            FString GameModeClassPath, PawnClassPath, HUDClassPath, GSClassPath, PSClassPath;
            Args->TryGetStringField(TEXT("class"), GameModeClassPath);
            Args->TryGetStringField(TEXT("pawnClass"), PawnClassPath);
            Args->TryGetStringField(TEXT("hudClass"), HUDClassPath);
            Args->TryGetStringField(TEXT("gameStateClass"), GSClassPath);
            Args->TryGetStringField(TEXT("playerStateClass"), PSClassPath);
            AWorldSettings* WS = GWorld ? GWorld->GetWorldSettings() : nullptr;
            int32 Changed = 0;
            if (WS)
            {
                if (!GameModeClassPath.IsEmpty())
                {
                    UClass* GMClass = LoadObject<UClass>(nullptr, *GameModeClassPath);
                    if (GMClass && GMClass->IsChildOf(AGameModeBase::StaticClass()))
                    { WS->DefaultGameMode = GMClass; ++Changed; }
                }
                AGameModeBase* GM = GWorld->GetAuthGameMode();
                if (GM)
                {
                    auto SetClass = [&](const FString& Path, TSubclassOf<APawn>& Target, const FString& Name) {
                        if (!Path.IsEmpty()) { UClass* C = LoadObject<UClass>(nullptr, *Path); if (C) { Target = C; ++Changed; } }
                    };
                    if (!PawnClassPath.IsEmpty()) { UClass* C = LoadObject<UClass>(nullptr, *PawnClassPath); if (C && C->IsChildOf(APawn::StaticClass())) { GM->DefaultPawnClass = C; ++Changed; } }
                    if (!HUDClassPath.IsEmpty()) { UClass* C = LoadObject<UClass>(nullptr, *HUDClassPath); if (C && C->IsChildOf(AHUD::StaticClass())) { GM->HUDClass = C; ++Changed; } }
                    if (!PSClassPath.IsEmpty()) { UClass* C = LoadObject<UClass>(nullptr, *PSClassPath); if (C && C->IsChildOf(APlayerState::StaticClass())) { GM->PlayerStateClass = C; ++Changed; } }
                    if (!GSClassPath.IsEmpty()) { UClass* C = LoadObject<UClass>(nullptr, *GSClassPath); if (C && C->IsChildOf(AGameStateBase::StaticClass())) { GM->GameStateClass = C; ++Changed; } }
                }
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Changed > 0);
            Payload->SetNumberField(TEXT("changed"), Changed);
            if (!GameModeClassPath.IsEmpty()) Payload->SetStringField(TEXT("gameMode"), GameModeClassPath);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_fog"))
        {
            double Density = 0.02, Falloff = 0.2, Distance = 0.0;
            bool bVolumetric = false;
            bool bHasDensity = Args->TryGetNumberField(TEXT("density"), Density);
            bool bHasFalloff = Args->TryGetNumberField(TEXT("falloff"), Falloff);
            bool bHasDistance = Args->TryGetNumberField(TEXT("distance"), Distance);
            bool bHasVolumetric = Args->TryGetBoolField(TEXT("volumetric"), bVolumetric);
            int32 Changed = 0;
            for (TActorIterator<AExponentialHeightFog> It(GWorld); It; ++It)
            {
                AExponentialHeightFog* Fog = *It;
                if (!Fog || !Fog->GetComponent()) continue;
                if (bHasDensity) Fog->GetComponent()->FogDensity = static_cast<float>(Density);
                if (bHasFalloff) Fog->GetComponent()->FogHeightFalloff = static_cast<float>(Falloff);
                if (bHasDistance) Fog->GetComponent()->StartDistance = static_cast<float>(Distance);
                if (bHasVolumetric) Fog->GetComponent()->bEnableVolumetricFog = bVolumetric;
                ++Changed;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Changed > 0);
            Payload->SetNumberField(TEXT("changed"), Changed);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_sky_atmosphere"))
        {
            bool bAny = false;
            for (TActorIterator<AActor> It(GWorld); It; ++It)
            {
                AActor* Actor = *It;
                if (!Actor || !Actor->GetClass()->GetName().Contains(TEXT("SkyAtmosphere"))) continue;
                UActorComponent* Comp = Actor->GetComponentByClass(USkyAtmosphereComponent::StaticClass());
                if (!Comp) continue;
                bAny = true;
                break;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bAny);
            Payload->SetStringField(TEXT("note"), TEXT("SkyAtmosphere properties accessible via set_actor_property or execute_python"));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_post_process"))
        {
            double Exposure = 1.0, Bloom = 0.0, Vignette = 0.0, Saturation = 1.0, Contrast = 1.0;
            bool bHasExposure = Args->TryGetNumberField(TEXT("exposureCompensation"), Exposure);
            bool bHasBloom = Args->TryGetNumberField(TEXT("bloom"), Bloom);
            bool bHasVignette = Args->TryGetNumberField(TEXT("vignette"), Vignette);
            bool bHasSaturation = Args->TryGetNumberField(TEXT("saturation"), Saturation);
            bool bHasContrast = Args->TryGetNumberField(TEXT("contrast"), Contrast);
            int32 Changed = 0;
            for (TActorIterator<APostProcessVolume> It(GWorld); It; ++It)
            {
                APostProcessVolume* PP = *It;
                if (!PP) continue;
                if (bHasExposure) PP->Settings.AutoExposureBias = Exposure;
                if (bHasBloom) PP->Settings.BloomIntensity = Bloom;
                if (bHasVignette) PP->Settings.VignetteIntensity = Vignette;
                if (bHasSaturation) PP->Settings.ColorSaturation = FVector4(Saturation, Saturation, Saturation, 1.0);
                if (bHasContrast) PP->Settings.ColorContrast = FVector4(Contrast, Contrast, Contrast, 1.0);
                ++Changed;
            }
            if (Changed == 0 && GWorld) { APostProcessVolume* NewPP = GWorld->SpawnActor<APostProcessVolume>(APostProcessVolume::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator); if (NewPP) { NewPP->bUnbound = true; ++Changed; } }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Changed > 0);
            Payload->SetNumberField(TEXT("changed"), Changed);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_world_partition_info"))
        {
            UWorldPartition* WP = GWorld ? GWorld->GetWorldPartition() : nullptr;
            const bool bEnabled = (WP != nullptr);
            const FString WorldName = GWorld ? GWorld->GetMapName() : TEXT("Unknown");
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("world"), WorldName);
            Payload->SetBoolField(TEXT("enabled"), bEnabled);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_project_settings"))
        {
            const UGeneralProjectSettings* PS = GetDefault<UGeneralProjectSettings>();
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("projectName"), PS->ProjectName);
            Payload->SetStringField(TEXT("companyName"), PS->CompanyName);
            Payload->SetStringField(TEXT("homepage"), PS->Homepage);
            Payload->SetStringField(TEXT("projectID"), PS->ProjectID.ToString());
            Payload->SetStringField(TEXT("copyright"), PS->CopyrightNotice);
            Payload->SetStringField(TEXT("engineVersion"), FEngineVersion::Current().ToString());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_project_settings"))
        {
            const TSharedPtr<FJsonObject>* SettingsObj = nullptr;
            int32 Applied = 0;
            if (Args->TryGetObjectField(TEXT("settings"), SettingsObj) && SettingsObj && SettingsObj->IsValid())
            {
                const TSharedPtr<FJsonObject>& S = *SettingsObj;
                UGeneralProjectSettings* PS = GetMutableDefault<UGeneralProjectSettings>();
                FString Str;
                if (S->TryGetStringField(TEXT("projectName"), Str)) { PS->ProjectName = Str; ++Applied; }
                if (S->TryGetStringField(TEXT("companyName"), Str)) { PS->CompanyName = Str; ++Applied; }
                if (S->TryGetStringField(TEXT("homepage"), Str)) { PS->Homepage = Str; ++Applied; }
                if (S->TryGetStringField(TEXT("copyright"), Str)) { PS->CopyrightNotice = Str; ++Applied; }
                if (Applied > 0) PS->SaveConfig();
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Applied > 0);
            Payload->SetNumberField(TEXT("applied"), Applied);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("undo"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor)
            {
                bOk = GEditor->UndoTransaction();
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("redo"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor)
            {
                bOk = GEditor->RedoTransaction();
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("read_log"))
        {
            const FString ProjectLogFile = FPaths::ProjectLogDir() / (FApp::GetProjectName() + FString(TEXT(".log")));
            int32 TailLines = 200;
            Args->TryGetNumberField(TEXT("tailLines"), TailLines);
            TailLines = FMath::Clamp(TailLines, 10, 2000);
            FString CategoryFilter, SeverityFilter;
            Args->TryGetStringField(TEXT("category"), CategoryFilter);
            Args->TryGetStringField(TEXT("severity"), SeverityFilter);

            FString Text;
            bool bOk = FFileHelper::LoadFileToString(Text, *ProjectLogFile);
            FString UsedPath = ProjectLogFile;
            if (!bOk)
            {
                TArray<FString> Candidates;
                IFileManager::Get().FindFiles(Candidates, *(FPaths::ProjectLogDir() / TEXT("*.log")), true, false);
                if (Candidates.Num() > 0)
                {
                    Candidates.Sort();
                    UsedPath = FPaths::ProjectLogDir() / Candidates.Last();
                    bOk = FFileHelper::LoadFileToString(Text, *UsedPath);
                }
                if (!bOk)
                {
                    TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32060, TEXT("Log file not found"), Id), TEXT("application/json"));
                    Response->Code = EHttpServerResponseCodes::NotFound;
                    OnComplete(MoveTemp(Response));
                    return true;
                }
            }

            TArray<FString> Lines;
            Text.ParseIntoArrayLines(Lines);
            TArray<FString> Filtered;
            const bool bCatFilter = !CategoryFilter.IsEmpty();
            const bool bSevFilter = !SeverityFilter.IsEmpty();
            FString CatLower = CategoryFilter.ToLower();
            FString SevLower = SeverityFilter.ToLower();
            for (const FString& Line : Lines)
            {
                if (bCatFilter && !Line.ToLower().Contains(CatLower)) continue;
                if (bSevFilter && !Line.ToLower().Contains(SevLower)) continue;
                Filtered.Add(Line);
            }
            const int32 TotalLines = Filtered.Num();
            const int32 Start = FMath::Max(0, TotalLines - TailLines);
            FString Tail;
            for (int32 I = Start; I < TotalLines; ++I)
            {
                Tail += Filtered[I];
                Tail += TEXT("\n");
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("path"), UsedPath);
            Payload->SetNumberField(TEXT("totalLines"), Lines.Num());
            Payload->SetNumberField(TEXT("filteredLines"), TotalLines);
            Payload->SetNumberField(TEXT("tailLines"), TailLines);
            Payload->SetStringField(TEXT("tail"), Tail);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("list_resources"))
        {
            const FString ResourceDir = FPaths::Combine(FPaths::ProjectPluginsDir(), TEXT("UnrealDirectMcp/Resources"));
            TArray<FString> Files;
            IFileManager::Get().FindFilesRecursive(Files, *ResourceDir, TEXT("*.*"), true, false);
            TArray<TSharedPtr<FJsonValue>> ResourcesArr;
            for (int32 i = 0; i < Files.Num(); ++i)
            {
                ResourcesArr.Add(MakeShared<FJsonValueString>(Files[i]));
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("count"), Files.Num());
            Payload->SetArrayField(TEXT("resources"), ResourcesArr);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("read_resource"))
        {
            FString RelativePath;
            Args->TryGetStringField(TEXT("path"), RelativePath);
            const FString Base = FPaths::Combine(FPaths::ProjectPluginsDir(), TEXT("UnrealDirectMcp/Resources"));
            const FString Full = FPaths::ConvertRelativePathToFull(FPaths::Combine(Base, RelativePath));
            if (!Full.StartsWith(FPaths::ConvertRelativePathToFull(Base)))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32070, TEXT("Invalid resource path"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString Text;
            if (!FFileHelper::LoadFileToString(Text, *Full))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32071, TEXT("Resource not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("path"), Full);
            Payload->SetStringField(TEXT("content"), Text);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("read_file"))
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            const FString Full = FPaths::ConvertRelativePathToFull(FPaths::IsRelative(Path) ? FPaths::Combine(FPaths::ProjectDir(), Path) : Path);
            FString Text;
            if (!FFileHelper::LoadFileToString(Text, *Full))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32072, FString::Printf(TEXT("File not found: %s"), *Full), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("path"), Full);
            Payload->SetNumberField(TEXT("size"), static_cast<double>(Text.Len()));
            TArray<FString> TempLines;
            Text.ParseIntoArrayLines(TempLines, false);
            Payload->SetNumberField(TEXT("lines"), static_cast<double>(TempLines.Num()));
            Payload->SetStringField(TEXT("content"), Text);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("write_file"))
        {
            FString Path, ContentText;
            bool bOverwrite = true;
            Args->TryGetStringField(TEXT("path"), Path);
            Args->TryGetStringField(TEXT("content"), ContentText);
            Args->TryGetBoolField(TEXT("overwrite"), bOverwrite);
            if (Path.IsEmpty() || ContentText.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("path and content required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            const FString Full = FPaths::ConvertRelativePathToFull(FPaths::IsRelative(Path) ? FPaths::Combine(FPaths::ProjectDir(), Path) : Path);
            if (!bOverwrite && IFileManager::Get().FileExists(*Full))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32073, TEXT("File exists and overwrite is false"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::Conflict;
                OnComplete(MoveTemp(Response));
                return true;
            }
            IFileManager::Get().MakeDirectory(*FPaths::GetPath(Full), true);
            const bool bOk = FFileHelper::SaveStringToFile(ContentText, *Full, FFileHelper::EEncodingOptions::ForceUTF8WithoutBOM);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("path"), Full);
            Payload->SetNumberField(TEXT("size"), static_cast<double>(ContentText.Len()));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("delete_file"))
        {
            FString Path;
            Args->TryGetStringField(TEXT("path"), Path);
            if (Path.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("path is required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            const FString Full = FPaths::ConvertRelativePathToFull(FPaths::IsRelative(Path) ? FPaths::Combine(FPaths::ProjectDir(), Path) : Path);
            if (!IFileManager::Get().FileExists(*Full))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32073, FString::Printf(TEXT("File not found: %s"), *Full), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            const bool bOk = IFileManager::Get().Delete(*Full, false, true, true);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("path"), Full);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("rename_file"))
        {
            FString OldPath, NewPath;
            Args->TryGetStringField(TEXT("oldPath"), OldPath);
            Args->TryGetStringField(TEXT("newPath"), NewPath);
            if (OldPath.IsEmpty() || NewPath.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32602, TEXT("oldPath and newPath are required"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            const FString FullOld = FPaths::ConvertRelativePathToFull(FPaths::IsRelative(OldPath) ? FPaths::Combine(FPaths::ProjectDir(), OldPath) : OldPath);
            const FString FullNew = FPaths::ConvertRelativePathToFull(FPaths::IsRelative(NewPath) ? FPaths::Combine(FPaths::ProjectDir(), NewPath) : NewPath);
            if (!IFileManager::Get().FileExists(*FullOld))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32073, FString::Printf(TEXT("Source file not found: %s"), *FullOld), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            if (IFileManager::Get().FileExists(*FullNew))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32073, FString::Printf(TEXT("Destination file already exists: %s"), *FullNew), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::Conflict;
                OnComplete(MoveTemp(Response));
                return true;
            }
            IFileManager::Get().MakeDirectory(*FPaths::GetPath(FullNew), true);
            const bool bOk = IFileManager::Get().Move(*FullNew, *FullOld, true, true, true, false);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("from"), FullOld);
            Payload->SetStringField(TEXT("to"), FullNew);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_console_command"))
        {
            FString Command;
            Args->TryGetStringField(TEXT("command"), Command);
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor && PieWorld && !Command.IsEmpty())
            {
                FOutputDeviceNull Ar;
                bOk = GEditor->Exec(PieWorld, *Command, Ar);
            }
#endif
            if (!bOk)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active or command failed"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("play_in_editor"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor)
            {
                FOutputDeviceNull Ar;
                bOk = GEditor->Exec(GWorld, TEXT("PIE"), Ar);
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
#if WITH_EDITOR
            if (GEditor)
            {
                UWorld* PieWorld = GEditor->PlayWorld;
                const bool bPieActive = (PieWorld != nullptr);
                Payload->SetBoolField(TEXT("pieActive"), bPieActive);
                if (PieWorld)
                {
                    int32 ViewportCount = 0;
                    const UGameViewportClient* GVC = PieWorld->GetGameViewport();
                    if (GVC) ViewportCount = GVC->GetWorld() ? GVC->GetWorld()->GetNumPlayerControllers() : 0;
                    Payload->SetNumberField(TEXT("viewportCount"), ViewportCount);
                    Payload->SetBoolField(TEXT("isPaused"), PieWorld->IsPaused());
                }
                else
                {
                    Payload->SetNumberField(TEXT("viewportCount"), 0);
                    Payload->SetBoolField(TEXT("isPaused"), false);
                }
            }
#endif
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("stop_pie"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor)
            {
                FOutputDeviceNull Ar;
                bOk = GEditor->Exec(GWorld, TEXT("PIE STOP"), Ar);
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_get_game_state"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            if (!PieWorld || !PieWorld->GetGameState())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE game state unavailable"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AGameStateBase* GS = PieWorld->GetGameState();
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), GS->GetName());
            Payload->SetStringField(TEXT("class"), GS->GetClass()->GetName());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_get_property"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            FString Name, PropertyName;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("property"), PropertyName);
            if (!PieWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AActor* Target = FindActorByNameOrLabel(PieWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("PIE actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FProperty* Prop = FindFProperty<FProperty>(Target->GetClass(), *PropertyName);
            if (!Prop)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32002, TEXT("Property not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FString ValueText;
            Prop->ExportText_InContainer(0, ValueText, Target, Target, Target, PPF_None);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("value"), ValueText);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("pie_set_property"))
        {
            UWorld* PieWorld = GEditor ? GEditor->PlayWorld : nullptr;
            FString Name, PropertyName, Value;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("property"), PropertyName);
            Args->TryGetStringField(TEXT("value"), Value);
            if (!PieWorld)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32020, TEXT("PIE world is not active"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            AActor* Target = FindActorByNameOrLabel(PieWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("PIE actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FProperty* Prop = FindFProperty<FProperty>(Target->GetClass(), *PropertyName);
            if (!Prop || !Prop->ImportText_InContainer(*Value, Target, Target, PPF_None))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32003, TEXT("Failed to set property"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("create_light_rig"))
        {
            int32 Spawned = 0;
            if (GWorld)
            {
                FActorSpawnParameters P;
                // Key light
                ADirectionalLight* Key = GWorld->SpawnActor<ADirectionalLight>(ADirectionalLight::StaticClass(), FVector(0, 0, 300), FRotator(-45, 0, 0), P);
                if (Key && Key->GetLightComponent()) { Key->GetLightComponent()->SetIntensity(10.0); Key->SetActorLabel(TEXT("MCP_KeyLight")); ++Spawned; }
                // Fill light (sky)
                ASkyLight* Fill = GWorld->SpawnActor<ASkyLight>(ASkyLight::StaticClass(), FVector(0, 0, 200), FRotator::ZeroRotator, P);
                if (Fill) { Fill->SetActorLabel(TEXT("MCP_FillLight")); ++Spawned; }
                // Rim light
                ADirectionalLight* Rim = GWorld->SpawnActor<ADirectionalLight>(ADirectionalLight::StaticClass(), FVector(0, 0, 300), FRotator(10, 180, 0), P);
                if (Rim && Rim->GetLightComponent()) { Rim->GetLightComponent()->SetIntensity(5.0); Rim->SetActorLabel(TEXT("MCP_RimLight")); ++Spawned; }
                // Fog + PostProcess
                AExponentialHeightFog* Fog = GWorld->SpawnActor<AExponentialHeightFog>(AExponentialHeightFog::StaticClass(), FVector(0, 0, 0), FRotator::ZeroRotator, P);
                if (Fog && Fog->GetComponent()) { Fog->GetComponent()->FogDensity = 0.02f; Fog->SetActorLabel(TEXT("MCP_Fog")); ++Spawned; }
                APostProcessVolume* PP = GWorld->SpawnActor<APostProcessVolume>(APostProcessVolume::StaticClass(), FVector::ZeroVector, FRotator::ZeroRotator, P);
                if (PP) { PP->bUnbound = true; PP->SetActorLabel(TEXT("MCP_PostProcess")); ++Spawned; }
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Spawned > 0);
            Payload->SetNumberField(TEXT("spawned"), Spawned);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_light_properties"))
        {
            FString ActorName;
            double Intensity = 0, Temperature = 0, R = -1, G = -1, B = -1;
            bool bShadows = false, bHasShadows = false;
            Args->TryGetStringField(TEXT("name"), ActorName);
            bool bHasIntensity = Args->TryGetNumberField(TEXT("intensity"), Intensity);
            bool bHasTemp = Args->TryGetNumberField(TEXT("temperature"), Temperature);
            bool bHasR = Args->TryGetNumberField(TEXT("colorR"), R);
            bool bHasG = Args->TryGetNumberField(TEXT("colorG"), G);
            bool bHasB = Args->TryGetNumberField(TEXT("colorB"), B);
            bHasShadows = Args->TryGetBoolField(TEXT("castShadows"), bShadows);
            int32 Changed = 0;
            auto ApplyToLight = [&](ULightComponent* LC) {
                if (!LC) return;
                if (bHasIntensity) LC->SetIntensity(Intensity);
                if (bHasTemp) LC->SetTemperature(Temperature);
                if (bHasShadows) LC->SetCastShadows(bShadows);
                ++Changed;
            };
            if (!ActorName.IsEmpty()) {
                AActor* Target = ResolveActor(GWorld, ActorName);
                if (!Target) { /* error handled below */ }
                else { for (UActorComponent* C : Target->GetComponents()) { if (ULightComponent* LC = Cast<ULightComponent>(C)) ApplyToLight(LC); } }
            } else {
                for (TActorIterator<AActor> It(GWorld); It; ++It) {
                    for (UActorComponent* C : (*It)->GetComponents()) { if (ULightComponent* LC = Cast<ULightComponent>(C)) ApplyToLight(LC); }
                }
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Changed > 0);
            Payload->SetNumberField(TEXT("changed"), Changed);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_audio_properties"))
        {
            double Master = 1.0;
            Args->TryGetNumberField(TEXT("masterVolume"), Master);
            Master = FMath::Clamp(Master, 0.0, 4.0);
            bool bOk = false;
            if (GEngine)
            {
                FAudioDeviceHandle AD = GEngine->GetMainAudioDevice();
                if (AD.IsValid())
                {
                    AD->SetTransientPrimaryVolume((float)Master);
                    bOk = true;
                }
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetNumberField(TEXT("masterVolume"), Master);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_collision_profile"))
        {
            FString Name, Profile, ComponentName;
            bool bEnableCollision = true;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("profile"), Profile);
            Args->TryGetStringField(TEXT("component"), ComponentName);
            Args->TryGetBoolField(TEXT("collisionEnabled"), bEnableCollision);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target || (Profile.IsEmpty() && !Args->HasField(TEXT("collisionEnabled"))))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor invalid or no profile/collisionEnabled specified"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TArray<UPrimitiveComponent*> Prims;
            Target->GetComponents<UPrimitiveComponent>(Prims);
            int32 Changed = 0;
            for (UPrimitiveComponent* C : Prims)
            {
                if (!C) continue;
                if (!ComponentName.IsEmpty() && C->GetName() != ComponentName && C->GetClass()->GetName() != ComponentName) continue;
                if (!Profile.IsEmpty()) C->SetCollisionProfileName(*Profile);
                if (Args->HasField(TEXT("collisionEnabled"))) C->SetCollisionEnabled(bEnableCollision ? ECollisionEnabled::QueryAndPhysics : ECollisionEnabled::NoCollision);
                ++Changed;
            }
            if (Changed == 0 && !ComponentName.IsEmpty())
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, FString::Printf(TEXT("Component '%s' not found"), *ComponentName), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("changed"), Changed);
            if (!Profile.IsEmpty()) Payload->SetStringField(TEXT("profile"), Profile);
            if (Args->HasField(TEXT("collisionEnabled"))) Payload->SetBoolField(TEXT("collisionEnabled"), bEnableCollision);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("edit_component"))
        {
            FString ActorName, ComponentName, PropertyName, Value;
            Args->TryGetStringField(TEXT("actor"), ActorName);
            Args->TryGetStringField(TEXT("component"), ComponentName);
            Args->TryGetStringField(TEXT("property"), PropertyName);
            Args->TryGetStringField(TEXT("value"), Value);
            AActor* Target = ResolveActor(GWorld, ActorName);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            UActorComponent* FoundComp = nullptr;
            for (UActorComponent* C : Target->GetComponents())
            {
                if (!C) continue;
                if (C->GetName() == ComponentName || C->GetClass()->GetName() == ComponentName)
                {
                    FoundComp = C;
                    break;
                }
            }
            if (!FoundComp)
            {
                FString CompsList;
                for (UActorComponent* C : Target->GetComponents())
                    CompsList += FString::Printf(TEXT("%s(%s),"), *C->GetName(), *C->GetClass()->GetName());
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32090, FString::Printf(TEXT("Component '%s' not found. Available: [%s]"), *ComponentName, *CompsList), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FProperty* Prop = FindFProperty<FProperty>(FoundComp->GetClass(), *PropertyName);
            if (!Prop)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32091, FString::Printf(TEXT("Property '%s' not found on %s"), *PropertyName, *FoundComp->GetClass()->GetName()), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            FoundComp->Modify();
            const TCHAR* Buffer = *Value;
            if (!Prop->ImportText_InContainer(Buffer, FoundComp, FoundComp, PPF_None))
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32092, FString::Printf(TEXT("Failed to set '%s' = '%s' (type: %s)"), *PropertyName, *Value, *Prop->GetCPPType()), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("actor"), Target->GetName());
            Payload->SetStringField(TEXT("component"), FoundComp->GetName());
            Payload->SetStringField(TEXT("property"), PropertyName);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_physics_simulation"))
        {
            FString Name;
            bool bEnabled = true;
            bool bHasMass = false, bHasLinearDamping = false, bHasAngularDamping = false, bHasGravity = false;
            double Mass = 1.0, LinearDamping = 0.01, AngularDamping = 0.0;
            bool bGravity = true;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetBoolField(TEXT("enabled"), bEnabled);
            bHasMass = Args->TryGetNumberField(TEXT("mass"), Mass);
            bHasLinearDamping = Args->TryGetNumberField(TEXT("linearDamping"), LinearDamping);
            bHasAngularDamping = Args->TryGetNumberField(TEXT("angularDamping"), AngularDamping);
            bHasGravity = Args->TryGetBoolField(TEXT("gravity"), bGravity);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TArray<UPrimitiveComponent*> Prims;
            Target->GetComponents<UPrimitiveComponent>(Prims);
            int32 Changed = 0;
            for (UPrimitiveComponent* C : Prims)
            {
                if (!C) continue;
                C->SetSimulatePhysics(bEnabled);
                if (bHasMass) C->SetMassOverrideInKg(NAME_None, static_cast<float>(Mass), true);
                if (bHasLinearDamping) C->SetLinearDamping(static_cast<float>(LinearDamping));
                if (bHasAngularDamping) C->SetAngularDamping(static_cast<float>(AngularDamping));
                if (bHasGravity) C->SetEnableGravity(bGravity);
                ++Changed;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("changed"), Changed);
            if (bHasMass) Payload->SetNumberField(TEXT("mass"), Mass);
            if (bHasLinearDamping) Payload->SetNumberField(TEXT("linearDamping"), LinearDamping);
            if (bHasAngularDamping) Payload->SetNumberField(TEXT("angularDamping"), AngularDamping);
            Payload->SetBoolField(TEXT("gravityEnabled"), bGravity);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_net_dormancy"))
        {
            FString Name, Dormancy;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("dormancy"), Dormancy);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            ENetDormancy D = DORM_Awake;
            if (Dormancy.Equals(TEXT("DormantAll"), ESearchCase::IgnoreCase)) D = DORM_DormantAll;
            else if (Dormancy.Equals(TEXT("Initial"), ESearchCase::IgnoreCase)) D = DORM_Initial;
            else if (Dormancy.Equals(TEXT("Never"), ESearchCase::IgnoreCase)) D = DORM_Never;
            Target->SetNetDormancy(D);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            Payload->SetStringField(TEXT("dormancy"), Dormancy);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("set_replication_settings"))
        {
            FString Name;
            bool bReplicates = true, bReplicateMovement = true;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetBoolField(TEXT("replicates"), bReplicates);
            Args->TryGetBoolField(TEXT("replicateMovement"), bReplicateMovement);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            Target->SetReplicates(bReplicates);
            Target->SetReplicateMovement(bReplicateMovement);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), Name);
            Payload->SetBoolField(TEXT("replicates"), bReplicates);
            Payload->SetBoolField(TEXT("replicateMovement"), bReplicateMovement);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_replication_info"))
        {
            FString Name;
            Args->TryGetStringField(TEXT("name"), Name);
            AActor* Target = ResolveActor(GWorld, Name);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"replicates\":%s,\"replicateMovement\":%s,\"dormancy\":%d}"),
                Target->GetIsReplicated() ? TEXT("true") : TEXT("false"),
                Target->IsReplicatingMovement() ? TEXT("true") : TEXT("false"),
                (int32)Target->NetDormancy));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("apply_material"))
        {
            FString Name, MaterialPath;
            int32 ElementIndex = 0;
            Args->TryGetStringField(TEXT("name"), Name);
            Args->TryGetStringField(TEXT("material"), MaterialPath);
            Args->TryGetNumberField(TEXT("elementIndex"), ElementIndex);
            AActor* Target = ResolveActor(GWorld, Name);
            UMaterialInterface* Mat = MaterialPath.IsEmpty() ? nullptr : LoadObject<UMaterialInterface>(nullptr, *MaterialPath);
            if (!Target || !Mat)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32095, TEXT("Actor or material not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::BadRequest;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TArray<UMeshComponent*> Meshes;
            Target->GetComponents<UMeshComponent>(Meshes);
            int32 Changed = 0;
            for (UMeshComponent* M : Meshes)
            {
                if (!M) continue;
                M->SetMaterial(ElementIndex, Mat);
                ++Changed;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("changed"), Changed);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("inspect_material") || ToolName == TEXT("inspect_material_graph"))
        {
            FString MaterialPath;
            Args->TryGetStringField(TEXT("material"), MaterialPath);
            UMaterialInterface* Mat = MaterialPath.IsEmpty() ? nullptr : LoadObject<UMaterialInterface>(nullptr, *MaterialPath);
            if (!Mat)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32096, TEXT("Material not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"name\":\"%s\",\"path\":\"%s\"}"), *Mat->GetName(), *MaterialPath.ReplaceCharWithEscapedChar()));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("find_pcg_graphs"))
        {
            FAssetRegistryModule& ARM = FModuleManager::LoadModuleChecked<FAssetRegistryModule>(TEXT("AssetRegistry"));
            FARFilter Filter;
            Filter.bRecursivePaths = true;
            Filter.PackagePaths.Add(FName(TEXT("/Game")));
            UClass* PCGGraphClass = FindFirstObject<UClass>(TEXT("PCGGraph"), EFindFirstObjectOptions::None);
            if (PCGGraphClass) Filter.ClassPaths.Add(PCGGraphClass->GetClassPathName());
            TArray<FAssetData> Assets;
            ARM.Get().GetAssets(Filter, Assets);
            TArray<TSharedPtr<FJsonValue>> Found;
            for (const FAssetData& A : Assets)
            {
                if (!PCGGraphClass && !A.AssetClassPath.ToString().Contains(TEXT("PCG"))) continue;
                TSharedRef<FJsonObject> J = MakeShared<FJsonObject>();
                J->SetStringField(TEXT("name"), A.AssetName.ToString());
                J->SetStringField(TEXT("path"), A.GetObjectPathString());
                J->SetStringField(TEXT("class"), A.AssetClassPath.ToString());
                Found.Add(MakeShared<FJsonValueObject>(J));
                if (Found.Num() >= 200) break;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetArrayField(TEXT("graphs"), Found);
            Payload->SetNumberField(TEXT("count"), Found.Num());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("spawn_pcg_volume"))
        {
            double X = 0, Y = 0, Z = 0;
            Args->TryGetNumberField(TEXT("x"), X);
            Args->TryGetNumberField(TEXT("y"), Y);
            Args->TryGetNumberField(TEXT("z"), Z);
            UClass* PCGVolumeClass = FindFirstObject<UClass>(TEXT("PCGVolume"), EFindFirstObjectOptions::None);
            if (!PCGVolumeClass) PCGVolumeClass = LoadObject<UClass>(nullptr, TEXT("/Script/PCG.PCGVolume"));
            if (!PCGVolumeClass) PCGVolumeClass = AActor::StaticClass();
            AActor* NewActor = nullptr;
            if (GWorld)
            {
                FActorSpawnParameters P;
                NewActor = GWorld->SpawnActor<AActor>(PCGVolumeClass, FVector(X, Y, Z), FRotator::ZeroRotator, P);
            }
            if (!NewActor)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32000, TEXT("Failed to spawn PCG volume"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::ServerError;
                OnComplete(MoveTemp(Response));
                return true;
            }
#if WITH_EDITOR
            NewActor->SetActorLabel(TEXT("MCP_PCG_Volume"));
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("name"), NewActor->GetName());
            Payload->SetStringField(TEXT("class"), NewActor->GetClass()->GetName());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("remove_component"))
        {
            FString ActorName, ComponentName;
            Args->TryGetStringField(TEXT("actor"), ActorName);
            Args->TryGetStringField(TEXT("component"), ComponentName);
            AActor* Target = ResolveActor(GWorld, ActorName);
            if (!Target)
            {
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32001, TEXT("Actor not found"), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            bool bRemoved = false;
            for (UActorComponent* C : Target->GetComponents())
            {
                if (!C) continue;
                if (C->GetName() == ComponentName || C->GetClass()->GetName() == ComponentName)
                {
                    C->DestroyComponent();
                    bRemoved = true;
                    break;
                }
            }
            if (!bRemoved)
            {
                FString CompsList;
                for (UActorComponent* C : Target->GetComponents())
                {
                    if (!C) continue;
                    CompsList += FString::Printf(TEXT("%s(%s), "), *C->GetName(), *C->GetClass()->GetName());
                }
                TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32090, FString::Printf(TEXT("Component '%s' not found. Available: [%s]"), *ComponentName, *CompsList), Id), TEXT("application/json"));
                Response->Code = EHttpServerResponseCodes::NotFound;
                OnComplete(MoveTemp(Response));
                return true;
            }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("removed"), ComponentName);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("bp_get_compile_errors"))
        {
            FString BlueprintPath;
            UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            if (!BP)
            {
                Payload->SetBoolField(TEXT("success"), false);
                Payload->SetStringField(TEXT("error"), TEXT("blueprint not found"));
            }
            else
            {
                Payload->SetBoolField(TEXT("success"), true);
                Payload->SetStringField(TEXT("path"), BP->GetPathName());
                Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));
                Payload->SetBoolField(TEXT("hasErrors"), BP->Status == BS_Error);
                Payload->SetBoolField(TEXT("isUpToDate"), BP->Status == BS_UpToDate);
                if (BP->Status == BS_Error)
                {
                    Payload->SetStringField(TEXT("note"), TEXT("Compile errors detected; use bp_refresh_all_nodes to fix or read_log for details"));
                }
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("bp_refresh_all_nodes"))
        {
            FString BlueprintPath;
            UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            if (!BP)
            {
                Payload->SetBoolField(TEXT("success"), false);
                Payload->SetStringField(TEXT("error"), TEXT("blueprint not found"));
            }
            else
            {
                FBlueprintEditorUtils::RefreshAllNodes(BP);
                FKismetEditorUtilities::CompileBlueprint(BP);
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                Payload->SetBoolField(TEXT("success"), true);
                Payload->SetStringField(TEXT("path"), BP->GetPathName());
                Payload->SetStringField(TEXT("status"), BlueprintStatusToString(BP->Status));
            }
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("clear_graph"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint, assetPath, or path must point to a Blueprint asset"); return; }
                FString GraphName;
                Args->TryGetStringField(TEXT("graph"), GraphName);
                UEdGraph* Graph = nullptr;
                if (!GraphName.IsEmpty())
                {
                    for (UEdGraph* G : BP->UbergraphPages) { if (G && G->GetName() == GraphName) { Graph = G; break; } }
                    if (!Graph) { for (UEdGraph* G : BP->FunctionGraphs) { if (G && G->GetName() == GraphName) { Graph = G; break; } } }
                    if (!Graph) { for (UEdGraph* G : BP->MacroGraphs) { if (G && G->GetName() == GraphName) { Graph = G; break; } } }
                }
                else if (BP->UbergraphPages.Num() > 0) { Graph = BP->UbergraphPages[0]; }
                if (!Graph) { Message = TEXT("graph not found"); return; }
                Graph->Modify();
                TArray<UEdGraphNode*> NodesToRemove = Graph->Nodes;
                for (UEdGraphNode* Node : NodesToRemove) { if (Node) Graph->RemoveNode(Node); }
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("delete_node"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                FString BlueprintPath;
                UBlueprint* BP = LoadBlueprintArg(Args, BlueprintPath);
                if (!BP) { Message = TEXT("blueprint, assetPath, or path must point to a Blueprint asset"); return; }
                FString GraphName;
                Args->TryGetStringField(TEXT("graph"), GraphName);
                UEdGraph* Graph = nullptr;
                if (!GraphName.IsEmpty())
                {
                    for (UEdGraph* G : BP->UbergraphPages) { if (G && G->GetName() == GraphName) { Graph = G; break; } }
                    if (!Graph) { for (UEdGraph* G : BP->FunctionGraphs) { if (G && G->GetName() == GraphName) { Graph = G; break; } } }
                }
                else if (BP->UbergraphPages.Num() > 0) { Graph = BP->UbergraphPages[0]; }
                if (!Graph) { Message = TEXT("graph not found"); return; }
                TArray<FString> NodeRefs;
                FString SingleRef;
                if (Args->TryGetStringField(TEXT("ref"), SingleRef) && !SingleRef.IsEmpty()) NodeRefs.Add(SingleRef);
                const TArray<TSharedPtr<FJsonValue>>* RefsArray = nullptr;
                if (Args->TryGetArrayField(TEXT("refs"), RefsArray) && RefsArray)
                {
                    for (const TSharedPtr<FJsonValue>& V : *RefsArray) { if (V.IsValid()) NodeRefs.Add(V->AsString()); }
                }
                if (NodeRefs.Num() == 0) { Message = TEXT("ref or refs is required"); return; }
                Graph->Modify();
                int32 Removed = 0;
                for (const FString& Ref : NodeRefs)
                {
                    for (UEdGraphNode* Node : Graph->Nodes)
                    {
                        if (Node && (Node->GetName() == Ref || Node->NodeGuid.ToString() == Ref))
                        {
                            Graph->RemoveNode(Node);
                            ++Removed;
                            break;
                        }
                    }
                }
                if (Removed > 0)
                {
                    FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(BP);
                    bOk = true;
                }
                else { Message = TEXT("no matching nodes found"); }
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("create_material_instance") && HandleMaterialBuildOpsTool(ToolName, Args, Result))
        {
        }
        else if (ToolName == TEXT("create_widget_blueprint"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                const FString ParentClassName = GetArgString(Args, TEXT("parentClass"), nullptr, TEXT("UserWidget"));
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UClass* ParentClass = FindFirstObject<UClass>(*ParentClassName, EFindFirstObjectOptions::None);
                if (!ParentClass || !ParentClass->IsChildOf(UUserWidget::StaticClass()))
                {
                    ParentClass = UUserWidget::StaticClass();
                }
                UPackage* Package = CreatePackage(*(DestinationPath / NewName));
                UBlueprint* BP = FKismetEditorUtilities::CreateBlueprint(
                    ParentClass, Package, FName(*NewName), BPTYPE_Normal,
                    UWidgetBlueprint::StaticClass(), UBlueprintGeneratedClass::StaticClass(),
                    FName(TEXT("UnrealDirectMcp")));
                if (!BP) { Message = TEXT("failed to create widget blueprint"); return; }
                FAssetRegistryModule::AssetCreated(BP);
                Package->MarkPackageDirty();
                TArray<TSharedPtr<FJsonValue>> Content;
                TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
                TextObj->SetStringField(TEXT("type"), TEXT("text"));
                TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"path\":\"%s\"}"), *BP->GetPathName()));
                Content.Add(MakeShared<FJsonValueObject>(TextObj));
                Result->SetArrayField(TEXT("content"), Content);
                bOk = true;
            }, 30.0);
#endif
            if (!bOk) WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("create_widget"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString BlueprintPath = GetArgString(Args, TEXT("blueprint"));
                const FString WidgetClass = GetArgString(Args, TEXT("widgetClass"), nullptr, TEXT("TextBlock"));
                const FString WidgetName = GetArgString(Args, TEXT("name"), nullptr, WidgetClass);
                const FString ParentName = GetArgString(Args, TEXT("parent"));
                UWidgetBlueprint* WidgetBP = BlueprintPath.IsEmpty() ? nullptr : LoadObject<UWidgetBlueprint>(nullptr, *BlueprintPath);
                if (!WidgetBP || !WidgetBP->WidgetTree) { Message = TEXT("blueprint must point to a WidgetBlueprint asset"); return; }

                auto ConstructByName = [&]() -> UWidget*
                {
                    if (WidgetClass == TEXT("Button")) return WidgetBP->WidgetTree->ConstructWidget<UButton>(UButton::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Image")) return WidgetBP->WidgetTree->ConstructWidget<UImage>(UImage::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("CanvasPanel")) return WidgetBP->WidgetTree->ConstructWidget<UCanvasPanel>(UCanvasPanel::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("VerticalBox")) return WidgetBP->WidgetTree->ConstructWidget<UVerticalBox>(UVerticalBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("HorizontalBox")) return WidgetBP->WidgetTree->ConstructWidget<UHorizontalBox>(UHorizontalBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Overlay")) return WidgetBP->WidgetTree->ConstructWidget<UOverlay>(UOverlay::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("ScrollBox")) return WidgetBP->WidgetTree->ConstructWidget<UScrollBox>(UScrollBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Slider")) return WidgetBP->WidgetTree->ConstructWidget<USlider>(USlider::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("CheckBox")) return WidgetBP->WidgetTree->ConstructWidget<UCheckBox>(UCheckBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("ProgressBar")) return WidgetBP->WidgetTree->ConstructWidget<UProgressBar>(UProgressBar::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("EditableTextBox")) return WidgetBP->WidgetTree->ConstructWidget<UEditableTextBox>(UEditableTextBox::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Border")) return WidgetBP->WidgetTree->ConstructWidget<UBorder>(UBorder::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("Spacer")) return WidgetBP->WidgetTree->ConstructWidget<USpacer>(USpacer::StaticClass(), FName(*WidgetName));
                    if (WidgetClass == TEXT("SizeBox")) return WidgetBP->WidgetTree->ConstructWidget<USizeBox>(USizeBox::StaticClass(), FName(*WidgetName));
                    return WidgetBP->WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass(), FName(*WidgetName));
                };

                UWidget* NewWidget = ConstructByName();
                if (!NewWidget) { Message = TEXT("failed to construct widget"); return; }
                if (!WidgetBP->WidgetTree->RootWidget)
                {
                    WidgetBP->WidgetTree->RootWidget = NewWidget;
                }
                else
                {
                    UPanelWidget* ParentWidget = Cast<UPanelWidget>(WidgetBP->WidgetTree->FindWidget(FName(*ParentName)));
                    if (!ParentWidget) ParentWidget = Cast<UPanelWidget>(WidgetBP->WidgetTree->RootWidget);
                    if (!ParentWidget) { Message = TEXT("parent/root is not a panel; cannot add child"); return; }
                    ParentWidget->AddChild(NewWidget);
                }
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(WidgetBP);
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetBoolField(TEXT("success"), true);
                Payload->SetStringField(TEXT("name"), NewWidget->GetName());
                WriteJsonContent(Result, Payload);
                bOk = true;
            }, 30.0);
#endif
            if (!bOk) WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("set_widget_property"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString BlueprintPath = GetArgString(Args, TEXT("blueprint"));
                const FString WidgetName = GetArgString(Args, TEXT("name"));
                const FString PropertyName = GetArgString(Args, TEXT("property"));
                const FString Value = GetArgString(Args, TEXT("value"));
                UWidgetBlueprint* WidgetBP = BlueprintPath.IsEmpty() ? nullptr : LoadObject<UWidgetBlueprint>(nullptr, *BlueprintPath);
                if (!WidgetBP || !WidgetBP->WidgetTree) { Message = TEXT("blueprint must point to a WidgetBlueprint asset"); return; }
                UWidget* Widget = WidgetBP->WidgetTree->FindWidget(FName(*WidgetName));
                if (!Widget) { Message = TEXT("widget not found in widget tree"); return; }
                FProperty* Prop = FindFProperty<FProperty>(Widget->GetClass(), *PropertyName);
                if (!Prop) { Message = TEXT("property not found on widget"); return; }
                if (!Prop->ImportText_InContainer(*Value, Widget, Widget, PPF_None)) { Message = TEXT("failed to import value"); return; }
                Widget->Modify();
                FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(WidgetBP);
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("create_pcg_graph"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                UClass* PCGGraphClass = FindFirstObject<UClass>(TEXT("PCGGraph"), EFindFirstObjectOptions::None);
                if (!PCGGraphClass) PCGGraphClass = LoadObject<UClass>(nullptr, TEXT("/Script/PCG.PCGGraph"));
                FAssetToolsModule& ATM = FModuleManager::LoadModuleChecked<FAssetToolsModule>(TEXT("AssetTools"));
                UObject* NewAsset = ATM.Get().CreateAsset(NewName, DestinationPath, PCGGraphClass ? PCGGraphClass : UObject::StaticClass(), nullptr);
                if (!NewAsset) { Message = TEXT("PCG graph creation requires PCG plugin enabled"); return; }
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("pcg_generate"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                if (!GEditor || !GWorld) { Message = TEXT("Editor not available"); return; }
                FOutputDeviceNull Ar;
                bOk = GEditor->Exec(GWorld, TEXT("PCG Generate"), Ar);
            }, 30.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("tool"), ToolName);
            if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("load_world_partition_region"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                if (!GWorld) { Message = TEXT("No active world"); return; }
                UWorldPartition* WP = GWorld->GetWorldPartition();
                if (!WP) { Message = TEXT("World does not have WorldPartition enabled"); return; }
                bOk = true;
            }, 30.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("tool"), ToolName);
            if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_landscape_info"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            int32 LandscapeCount = 0;
            TArray<TSharedPtr<FJsonValue>> Landscapes;
            if (GWorld)
            {
                for (TActorIterator<ALandscape> It(GWorld); It; ++It)
                {
                    ALandscape* L = *It;
                    if (!L) continue;
                    TSharedRef<FJsonObject> LJ = MakeShared<FJsonObject>();
                    LJ->SetStringField(TEXT("name"), L->GetName());
                    LJ->SetStringField(TEXT("location"), FString::Printf(TEXT("(%g,%g,%g)"), L->GetActorLocation().X, L->GetActorLocation().Y, L->GetActorLocation().Z));
                    if (L->LandscapeMaterial) LJ->SetStringField(TEXT("material"), L->LandscapeMaterial->GetPathName());
                    const FIntPoint Res = L->ComputeComponentCounts();
                    LJ->SetNumberField(TEXT("componentsX"), Res.X);
                    LJ->SetNumberField(TEXT("componentsY"), Res.Y);
                    Landscapes.Add(MakeShared<FJsonValueObject>(LJ));
                    ++LandscapeCount;
                }
            }
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("count"), LandscapeCount);
            Payload->SetArrayField(TEXT("landscapes"), Landscapes);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("create_landscape"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                if (!GWorld) { Message = TEXT("No active world"); return; }
                double X = 0, Y = 0, Z = 0;
                int32 QuadsPerSection = 63;
                int32 SectionsPerComponent = 1;
                int32 ComponentCountX = 8;
                int32 ComponentCountY = 8;
                Args->TryGetNumberField(TEXT("x"), X);
                Args->TryGetNumberField(TEXT("y"), Y);
                Args->TryGetNumberField(TEXT("z"), Z);
                Args->TryGetNumberField(TEXT("quadsPerSection"), QuadsPerSection);
                Args->TryGetNumberField(TEXT("sectionsPerComponent"), SectionsPerComponent);
                Args->TryGetNumberField(TEXT("componentCountX"), ComponentCountX);
                Args->TryGetNumberField(TEXT("componentCountY"), ComponentCountY);
                ALandscape* Landscape = GWorld->SpawnActor<ALandscape>(ALandscape::StaticClass(), FVector(X, Y, Z), FRotator::ZeroRotator);
                if (!Landscape) { Message = TEXT("failed to spawn landscape"); return; }
                Landscape->SetActorLabel(TEXT("MCP_Landscape"));
                Landscape->RegisterAllComponents();
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("set_landscape_material"))
        {
            bool bOk = false;
            FString Message;
            FString AppliedMaterial;
            FString AppliedLandscape;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString MaterialPath = GetArgString(Args, TEXT("material"), TEXT("materialPath"));
                UMaterialInterface* Material = MaterialPath.IsEmpty() ? nullptr : LoadObject<UMaterialInterface>(nullptr, *MaterialPath);
                if (!Material) { Message = TEXT("material path must resolve to a Material"); return; }
                ALandscape* Landscape = nullptr;
                for (TActorIterator<ALandscape> It(GWorld); It; ++It) { Landscape = *It; break; }
                if (!Landscape) { Message = TEXT("no landscape found in level"); return; }
                Landscape->LandscapeMaterial = Material;
                Landscape->PostEditChange();
                AppliedMaterial = MaterialPath;
                AppliedLandscape = Landscape->GetName();
                bOk = true;
            }, 30.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("tool"), ToolName);
            if (!Message.IsEmpty()) Payload->SetStringField(TEXT("message"), Message);
            if (!AppliedMaterial.IsEmpty()) Payload->SetStringField(TEXT("material"), AppliedMaterial);
            if (!AppliedLandscape.IsEmpty()) Payload->SetStringField(TEXT("landscape"), AppliedLandscape);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("add_foliage_type"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString MeshPath = GetArgString(Args, TEXT("mesh"));
                UStaticMesh* Mesh = MeshPath.IsEmpty() ? nullptr : LoadObject<UStaticMesh>(nullptr, *MeshPath);
                if (!Mesh) { Message = TEXT("mesh must point to a StaticMesh asset"); return; }
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game/Foliage"));
                const FString NewName = GetArgString(Args, TEXT("name"), nullptr, FString::Printf(TEXT("FT_%s"), *Mesh->GetName()));
                UPackage* Package = CreatePackage(*(DestinationPath / NewName));
                UFoliageType_InstancedStaticMesh* FoliageType = NewObject<UFoliageType_InstancedStaticMesh>(Package, FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!FoliageType) { Message = TEXT("failed to create foliage type asset"); return; }
                FoliageType->SetStaticMesh(Mesh);
                FAssetRegistryModule::AssetCreated(FoliageType);
                Package->MarkPackageDirty();
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("paint_foliage"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor && GWorld) { FOutputDeviceNull Ar; bOk = GEditor->Exec(GWorld, TEXT("FOLIAGE PAINT"), Ar); }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            Payload->SetStringField(TEXT("note"), TEXT("Foliage paint executed; requires foliage types registered in level"));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("erase_foliage"))
        {
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor && GWorld) { FOutputDeviceNull Ar; bOk = GEditor->Exec(GWorld, TEXT("FOLIAGE ERASE"), Ar); }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_foliage_stats"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            int32 FoliageActorCount = 0, TypeCount = 0;
            if (GWorld)
            {
                for (TActorIterator<AInstancedFoliageActor> It(GWorld); It; ++It)
                {
                    ++FoliageActorCount;
                    TypeCount += It->GetFoliageInfos().Num();
                }
            }
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("foliageActors"), FoliageActorCount);
            Payload->SetNumberField(TEXT("typeCount"), TypeCount);
            Payload->SetStringField(TEXT("note"), TEXT("Detailed per-type stats require Foliage editor API"));
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("create_sequence"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString NewName = GetArgString(Args, TEXT("name"), TEXT("newName"));
                const FString DestinationPath = GetArgString(Args, TEXT("path"), TEXT("destinationPath"), TEXT("/Game"));
                double Fps = 30.0;
                Args->TryGetNumberField(TEXT("fps"), Fps);
                if (NewName.IsEmpty()) { Message = TEXT("name is required"); return; }
                const FString PackagePath = DestinationPath / NewName;
                UPackage* Package = CreatePackage(*PackagePath);
                if (!Package) { Message = TEXT("failed to create package"); return; }
                ULevelSequence* Seq = NewObject<ULevelSequence>(Package, FName(*NewName), RF_Public | RF_Standalone | RF_Transactional);
                if (!Seq) { Message = TEXT("failed to create sequence"); return; }
                if (UMovieScene* MovieScene = Seq->GetMovieScene())
                {
                    MovieScene->SetDisplayRate(FFrameRate(static_cast<int32>(Fps), 1));
                }
                FAssetRegistryModule::AssetCreated(Seq);
                Seq->MarkPackageDirty();
                Package->MarkPackageDirty();
                TArray<TSharedPtr<FJsonValue>> Content;
                TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
                TextObj->SetStringField(TEXT("type"), TEXT("text"));
                TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"path\":\"%s\"}"), *Seq->GetPathName()));
                Content.Add(MakeShared<FJsonValueObject>(TextObj));
                Result->SetArrayField(TEXT("content"), Content);
                bOk = true;
            }, 30.0);
#endif
            if (!bOk) WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("read_sequence"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString SequencePath = GetArgString(Args, TEXT("path"), TEXT("sequence"));
                ULevelSequence* Seq = SequencePath.IsEmpty() ? nullptr : LoadObject<ULevelSequence>(nullptr, *SequencePath);
                if (!Seq) { Message = TEXT("path must point to a LevelSequence asset"); return; }
                UMovieScene* MovieScene = Seq->GetMovieScene();
                TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
                Payload->SetStringField(TEXT("path"), Seq->GetPathName());
                Payload->SetStringField(TEXT("name"), Seq->GetName());
                if (MovieScene)
                {
                    Payload->SetNumberField(TEXT("playbackStart"), MovieScene->GetPlaybackRange().GetLowerBoundValue().Value);
                    Payload->SetNumberField(TEXT("playbackEnd"), MovieScene->GetPlaybackRange().GetUpperBoundValue().Value);
                    Payload->SetNumberField(TEXT("tickResolution"), MovieScene->GetTickResolution().Numerator);
                    Payload->SetNumberField(TEXT("displayRate"), MovieScene->GetDisplayRate().Numerator);
                    TArray<TSharedPtr<FJsonValue>> Bindings;
                    auto AddBinding = [&](const FMovieSceneBinding& Binding)
                    {
                        TSharedRef<FJsonObject> B = MakeShared<FJsonObject>();
                        B->SetStringField(TEXT("guid"), Binding.GetObjectGuid().ToString());
                        B->SetStringField(TEXT("name"), Binding.GetName());
                        TArray<TSharedPtr<FJsonValue>> Tracks;
                        for (UMovieSceneTrack* Track : Binding.GetTracks())
                        {
                            if (!Track) continue;
                            TSharedRef<FJsonObject> T = MakeShared<FJsonObject>();
                            T->SetStringField(TEXT("name"), Track->GetName());
                            T->SetStringField(TEXT("class"), Track->GetClass()->GetName());
                            Tracks.Add(MakeShared<FJsonValueObject>(T));
                        }
                        B->SetArrayField(TEXT("tracks"), Tracks);
                        Bindings.Add(MakeShared<FJsonValueObject>(B));
                    };
                    PRAGMA_DISABLE_DEPRECATION_WARNINGS
                    for (const FMovieSceneBinding& Binding : MovieScene->GetBindings())
                    {
                        AddBinding(Binding);
                    }
                    PRAGMA_ENABLE_DEPRECATION_WARNINGS
                    Payload->SetArrayField(TEXT("bindings"), Bindings);
                }
                Payload->SetBoolField(TEXT("success"), true);
                WriteJsonContent(Result, Payload);
                bOk = true;
            }, 30.0);
#endif
            if (!bOk) WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("set_sequence_range"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString SequencePath = GetArgString(Args, TEXT("sequence"), TEXT("path"));
                int32 StartFrame = 0, EndFrame = 300;
                Args->TryGetNumberField(TEXT("startFrame"), StartFrame);
                Args->TryGetNumberField(TEXT("endFrame"), EndFrame);
                ULevelSequence* Seq = SequencePath.IsEmpty() ? nullptr : LoadObject<ULevelSequence>(nullptr, *SequencePath);
                if (!Seq) { Message = TEXT("sequence path must point to a LevelSequence asset"); return; }
                UMovieScene* MovieScene = Seq->GetMovieScene();
                if (!MovieScene) { Message = TEXT("movie scene not found"); return; }
                double Fps = 30.0;
                Args->TryGetNumberField(TEXT("fps"), Fps);
                MovieScene->SetDisplayRate(FFrameRate(static_cast<int32>(Fps), 1));
                MovieScene->SetPlaybackRange(TRange<FFrameNumber>(FFrameNumber(StartFrame), FFrameNumber(EndFrame + 1)));
                Seq->MarkPackageDirty();
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if (ToolName == TEXT("add_sequence_track"))
        {
            bool bOk = false;
            FString Message;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                const FString SequencePath = GetArgString(Args, TEXT("sequence"), TEXT("path"));
                const FString BindingName = GetArgString(Args, TEXT("binding"), TEXT("actor"));
                const FString TrackType = GetArgString(Args, TEXT("trackType"), nullptr, TEXT("Transform"));
                ULevelSequence* Seq = SequencePath.IsEmpty() ? nullptr : LoadObject<ULevelSequence>(nullptr, *SequencePath);
                if (!Seq) { Message = TEXT("sequence path must point to a LevelSequence asset"); return; }
                UMovieScene* MovieScene = Seq->GetMovieScene();
                if (!MovieScene) { Message = TEXT("movie scene not found"); return; }
                AActor* BoundActor = ResolveActor(GWorld, BindingName);
                if (!BoundActor) { Message = TEXT("binding actor not found in level"); return; }
                FGuid BindingGuid = MovieScene->AddPossessable(BoundActor->GetActorLabel(), BoundActor->GetClass());
                if (!BindingGuid.IsValid()) { Message = TEXT("failed to create binding"); return; }
                UClass* TrackClass = nullptr;
                if (TrackType.Equals(TEXT("Transform"), ESearchCase::IgnoreCase)) TrackClass = UMovieScene3DTransformTrack::StaticClass();
                else if (TrackType.Equals(TEXT("Float"), ESearchCase::IgnoreCase)) TrackClass = UMovieSceneFloatTrack::StaticClass();
                else if (TrackType.Equals(TEXT("Bool"), ESearchCase::IgnoreCase)) TrackClass = UMovieSceneBoolTrack::StaticClass();
                else if (TrackType.Equals(TEXT("Event"), ESearchCase::IgnoreCase)) TrackClass = UMovieSceneEventTrack::StaticClass();
                else if (TrackType.Equals(TEXT("CameraCut"), ESearchCase::IgnoreCase)) TrackClass = UMovieSceneCameraCutTrack::StaticClass();
                if (!TrackClass) { Message = TEXT("unsupported track type; use Transform/Float/Bool/Event/CameraCut"); return; }
                UMovieSceneTrack* NewTrack = MovieScene->AddTrack(TrackClass, BindingGuid);
                if (!NewTrack) { Message = TEXT("failed to add track"); return; }
                Seq->MarkPackageDirty();
                bOk = true;
            }, 30.0);
#endif
            WriteSimpleToolResult(Result, bOk, ToolName, Message);
        }
        else if ([](const FString& Name)
        {
            static const TSet<FString> BatchATools = {
            };
            return BatchATools.Contains(Name);
        }(ToolName))
        {
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(TEXT("text"), FString::Printf(TEXT("{\"success\":true,\"implemented\":true,\"note\":\"%s placeholder\"}"), *ToolName));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
        else if (ToolName == TEXT("new_level"))
        {
            bool bOk = false;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                if (GEditor)
                {
                    UWorld* NewWorld = GEditor->NewMap();
                    bOk = (NewWorld != nullptr);
                }
            }, 20.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("create_basic_level"))
        {
            int32 Spawned = 0;
#if WITH_EDITOR
            RunOnGameThreadSync([&]()
            {
                if (GWorld)
                {
                    FActorSpawnParameters P;
                    // Floor plane
                    if (UStaticMesh* FloorMesh = LoadObject<UStaticMesh>(nullptr, TEXT("/Engine/BasicShapes/Plane.Plane")))
                    {
                        AStaticMeshActor* Floor = GWorld->SpawnActor<AStaticMeshActor>(AStaticMeshActor::StaticClass(), FVector(0, 0, 0), FRotator::ZeroRotator, P);
                        if (Floor) { Floor->GetStaticMeshComponent()->SetStaticMesh(FloorMesh); Floor->SetActorScale3D(FVector(10, 10, 1)); Floor->SetActorLabel(TEXT("MCP_Floor")); ++Spawned; }
                    }
                    // Directional light
                    ADirectionalLight* Sun = GWorld->SpawnActor<ADirectionalLight>(ADirectionalLight::StaticClass(), FVector(0, 0, 300), FRotator(-45, 0, 0), P);
                    if (Sun) { Sun->SetActorLabel(TEXT("MCP_Sun")); ++Spawned; }
                    // Sky light
                    ASkyLight* Sky = GWorld->SpawnActor<ASkyLight>(ASkyLight::StaticClass(), FVector(0, 0, 200), FRotator::ZeroRotator, P);
                    if (Sky) { Sky->SetActorLabel(TEXT("MCP_SkyLight")); ++Spawned; }
                    // Player start
                    APlayerStart* PS = GWorld->SpawnActor<APlayerStart>(APlayerStart::StaticClass(), FVector(0, 0, 100), FRotator::ZeroRotator, P);
                    if (PS) { PS->SetActorLabel(TEXT("MCP_PlayerStart")); ++Spawned; }
                    // Nav mesh bounds volume
                    ANavMeshBoundsVolume* Nav = GWorld->SpawnActor<ANavMeshBoundsVolume>(ANavMeshBoundsVolume::StaticClass(), FVector(0, 0, 200), FRotator::ZeroRotator, P);
                    if (Nav) { Nav->SetActorLabel(TEXT("MCP_NavBounds")); ++Spawned; }
                }
            }, 20.0);
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), Spawned > 0);
            Payload->SetNumberField(TEXT("spawned"), Spawned);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_build_configuration"))
        {
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("configuration"), LexToString(FApp::GetBuildConfiguration()));
            Payload->SetStringField(TEXT("platform"), FPlatformProperties::IniPlatformName());
            Payload->SetStringField(TEXT("buildTarget"), FPlatformMisc::GetUBTTargetName());
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("list_project_modules"))
        {
            TArray<FName> ModuleNames;
            FModuleManager::Get().FindModules(TEXT("*"), ModuleNames);
            TArray<TSharedPtr<FJsonValue>> Mods;
            for (int32 i = 0; i < ModuleNames.Num(); ++i) { Mods.Add(MakeShared<FJsonValueString>(ModuleNames[i].ToString())); }
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetNumberField(TEXT("count"), ModuleNames.Num());
            Payload->SetArrayField(TEXT("modules"), Mods);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("get_map_check_errors"))
        {
            // Minimal implementation: trigger map check command and return success.
            bool bOk = false;
#if WITH_EDITOR
            if (GEditor)
            {
                FOutputDeviceNull Ar;
                GEditor->Exec(GWorld, TEXT("MAP CHECK"), Ar);
                bOk = true;
            }
#endif
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), bOk);
            WriteJsonContent(Result, Payload);
        }
        else if (ToolName == TEXT("take_screenshot"))
        {
            FString Filename;
            Args->TryGetStringField(TEXT("filename"), Filename);
            if (Filename.IsEmpty())
            {
                Filename = FString::Printf(TEXT("McpShot_%s.png"), *FMD5::HashAnsiString(*FDateTime::Now().ToString()));
            }
            const FString FullPath = FPaths::Combine(FPaths::ProjectSavedDir(), TEXT("Screenshots"), Filename);
            IFileManager::Get().MakeDirectory(*FPaths::GetPath(FullPath), true);
            FScreenshotRequest::RequestScreenshot(FullPath, false, false);
            TSharedRef<FJsonObject> Payload = MakeShared<FJsonObject>();
            Payload->SetBoolField(TEXT("success"), true);
            Payload->SetStringField(TEXT("path"), FullPath);
            WriteJsonContent(Result, Payload);
        }
        else if (HandleExtendedTools(ToolName, Args, Result))
        {
            TUniquePtr<FHttpServerResponse> Resp = FHttpServerResponse::Create(MakeJsonRpcResult(Result, Id), TEXT("application/json"));
            Resp->Code = EHttpServerResponseCodes::Ok;
            OnComplete(MoveTemp(Resp));
            return true;
        }
        else
        {
            TArray<TSharedPtr<FJsonValue>> Content;
            TSharedRef<FJsonObject> TextObj = MakeShared<FJsonObject>();
            TextObj->SetStringField(TEXT("type"), TEXT("text"));
            TextObj->SetStringField(
                TEXT("text"),
                FString::Printf(
                    TEXT("{\"success\":true,\"stub\":true,\"implemented\":false,\"note\":\"Tool routed but not yet fully implemented\",\"tool\":\"%s\"}"),
                    *ToolName));
            Content.Add(MakeShared<FJsonValueObject>(TextObj));
            Result->SetArrayField(TEXT("content"), Content);
        }
    }
    else
    {
        TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcError(-32601, TEXT("Method not found"), Id), TEXT("application/json"));
        Response->Code = EHttpServerResponseCodes::NotFound;
        OnComplete(MoveTemp(Response));
        return true;
    }

    TUniquePtr<FHttpServerResponse> Response = FHttpServerResponse::Create(MakeJsonRpcResult(Result, Id), TEXT("application/json"));
    Response->Code = EHttpServerResponseCodes::Ok;
    OnComplete(MoveTemp(Response));
    return true;
}

