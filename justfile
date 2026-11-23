set shell := ["bash", "-euo", "pipefail", "-c"]
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# List the recipes (default).
help:
    @just --list --unsorted

# Install the Python dependencies (uv sync).
setup:
    uv sync

# Convert the glossary to all formats (HTML, PDF, Moodle XML).
build:
    uv run scripts/build.py

# Check that the committed exports match the sources (what CI runs).
check:
    uv run scripts/build.py --check
