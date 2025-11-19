# justfile for Antigravity Flatpak

# Install dependencies (Electron BaseApp)
deps:
    flatpak install --user flathub org.electronjs.Electron2.BaseApp//25.08

# Create a bundle file
bundle:
    flatpak run org.flatpak.Builder --user --repo=repo --force-clean build-dir com.google.antigravity.yml
    flatpak build-bundle repo antigravity.flatpak com.google.antigravity

# Build the Flatpak without installing
build:
    flatpak run org.flatpak.Builder --user --force-clean build-dir com.google.antigravity.yml

# Build and install the Flatpak locally
install:
    flatpak run org.flatpak.Builder --user --install --force-clean build-dir com.google.antigravity.yml

# Run the installed Flatpak
run:
    flatpak run com.google.antigravity

# Uninstall the Flatpak
uninstall:
    flatpak uninstall --user com.google.antigravity

# Clean build artifacts
clean:
    rm -rf build-dir .flatpak-builder
