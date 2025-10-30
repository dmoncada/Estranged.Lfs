#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_PROJECT="$REPO_ROOT/hosting/Estranged.Lfs.Hosting.Lambda/Estranged.Lfs.Hosting.Lambda.csproj"
OUTPUT_FOLDER="$REPO_ROOT/hosting/Estranged.Lfs.Hosting.Lambda/bin/Release/net8.0/linux-x64/publish"
OUTPUT_FILE="$REPO_ROOT/infra/Estranged.Lfs.Hosting.Lambda.zip"

rm -fr "$OUTPUT_FOLDER"
rm -f "$OUTPUT_FILE"

# Build.
dotnet publish "$INPUT_PROJECT" \
    --configuration Release \
    --framework net8.0 \
    --runtime linux-x64 \
    --self-contained true \
    -p:TieredCompilation=false \
    -p:OptimizationPreference=Speed \
    -p:GenerateRuntimeConfigurationFiles=true \
    -p:IncludeAllContentForSelfExtract=true

# Package.
cd "$OUTPUT_FOLDER"
zip -r "$OUTPUT_FILE" .
cd -

# Deploy.
cd "$REPO_ROOT"/infra
tofu init
tofu apply -auto-approve
cd -
