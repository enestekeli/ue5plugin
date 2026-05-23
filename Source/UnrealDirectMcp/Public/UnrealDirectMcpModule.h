#pragma once

#include "CoreMinimal.h"
#include "Modules/ModuleManager.h"
#include "HttpResultCallback.h"
#include "HttpServerRequest.h"

class IHttpRouter;

class FUnrealDirectMcpModule : public IModuleInterface
{
public:
    virtual void StartupModule() override;
    virtual void ShutdownModule() override;

private:
    bool HandleMcpRequest(const FHttpServerRequest& Request, const FHttpResultCallback& OnComplete);
    bool LoadToolCatalog(TArray<TSharedPtr<FJsonValue>>& OutTools) const;

    TSharedPtr<IHttpRouter> Router;
    uint32 Port = 5354;
};
