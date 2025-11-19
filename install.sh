#!/bin/bash
set -euo pipefail

# Antigravity
# https://antigravity.google/docs/get-started

# Download Antigravity gzipped tarball
# https://antigravity.google/download/linux
# https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.11.3-6583016683339776/linux-x64/Antigravity.tar.gz

# Add the Antigravity RPM repository
sudo <<'EOF' | sudo tee /etc/yum.repos.d/antigravity.repo
[antigravity]
name=Antigravity Repository
baseurl=https://us-central1-yum.pkg.dev/projects/antigravity-auto-updater-dev/antigravity-rpm
enabled=1
gpgcheck=0
EOF

# Install Antigravity
sudo dnf makecache --refresh
sudo dnf install -y antigravity

# Download Gemini CLI
# https://github.com/google-gemini/gemini-cli

# Install Node.js
sudo dnf install -y nodejs

# Install Gemini CLI globally with npm
npm install -g @google/gemini-cli

# Configure Gemini settings
mkdir -p ~/.gemini
cat <<'EOF' | tee ~/.gemini/settings.json
{
  "general": {
    "preferredEditor": "antigravity",
    "previewFeatures": "true"
  },
  "security": {
    "auth": {
      "selectedType": "oauth-personal"
    }
  },
  "ui": {
    "theme": "Dracula"
  }
}
EOF

# https://aistudio.google.com/app/api-keys
#export GOOGLE_API_KEY="YOUR_API_KEY"
#export GOOGLE_GENAI_USE_VERTEXAI=true
#gemini
