# Installation

There are four methods available for installing this application, each catering to different needs:

1. [Installing from source code](./installation/Installation-from-source-code)
2. [Installing from release binaries](./installation/Installation-using-the-release-binaries)
3. [Installing using custom Docker images (built from source)](./installation/Installation-using-docker)
4. [Installing using the official Docker Hub images](./installation/Installation-using-docker-hub)

## Choosing the right installation method

| Method | Best for | Stability |
|--------|----------|-----------|
| Source code | Developers, contributors, testing the latest features | May be unstable — not recommended for live tournaments |
| Release binaries | Users who prefer not to use Docker | Stable |
| Custom Docker images | Users familiar with Docker who want to customise the images | Stable |
| Official Docker Hub images | Fastest deployment, no build step required | Stable |

If you are familiar with Docker, opting for the **official Docker Hub images** method is the most straightforward.
For those new to Docker but eager to learn, explore the [official Docker page](https://www.docker.com/) —
it is a valuable skill that will simplify many deployment tasks.

To quickly test whether the application suits your requirements:

- **Release binaries** or **source code** are good options for a local trial.
- The **official Docker Hub images** method is ideal for a quick production-like setup.
- Source code offers the latest features but may be less stable and is not suitable for production use (e.g., in a real tournament setting).

## Minimum system requirements

| Component | Minimum |
|-----------|---------|
| CPU | 1 core (Raspberry Pi 3 or equivalent) |
| RAM | 1 GB |
| Disk | 2 GB (plus database growth) |
| Java (standalone) | JRE 25 or higher |
| Docker | 20.10 or higher |
| Database | MySQL 9.7 LTS or PostgreSQL 19 |
