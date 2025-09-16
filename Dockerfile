# Use Red Hat Universal Base Image 8
FROM registry1.dso.mil/ironbank/opensource/nodejs/nodejs-current:v24.8.0

LABEL maintainer="Amentum CMS NISSC2" \
      description="Containerized NodeJS Semantic-versioning tool on UBI"
USER root

# Install required packages
RUN microdnf install -y \
    git git-lfs jq unzip tar pigz gzip \
    && microdnf clean all

# Install semantic-release and plugins globally
RUN npm init -y &&\
    npm install -g semantic-release \
    @semantic-release/commit-analyzer \
    @semantic-release/release-notes-generator \
    @semantic-release/git\
    @semantic-release/changelog
    # Optional: @semantic-release/changelog if you want CHANGELOG.md

# Optional: working directory
WORKDIR /workspace

# Check that stuff runs
RUN semantic-release --version

# Default entrypoint
# USER node
ENTRYPOINT ["/bin/bash"]
