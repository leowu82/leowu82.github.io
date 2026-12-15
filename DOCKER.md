# Preview with Docker

Run these commands from this repository with Docker Desktop running:

```sh
docker compose up --build -d
docker compose logs -f jekyll
```

Open http://localhost:4008 after the build finishes. Press Ctrl+C to stop
following logs; the server keeps running.

Edit the template files normally. Jekyll watches for changes. After editing
`_config.yml`, restart the server:

```sh
docker compose restart jekyll
```

Stop the server:

```sh
docker compose down
```

Ruby and gems run inside Docker. Images, installed gems, caches, and generated
pages still occupy local disk space managed by Docker. The source files and
`Gemfile.lock` remain in this repository.

To remove this project's containers and volumes, including installed gems:

```sh
docker compose down --volumes --rmi local
```

The original template instructions are in README.md. The lab submission URL
after publishing to GitHub Pages is https://leowu82.github.io.
