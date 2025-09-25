# CAP Project in Docker 🐳

This is a sample project for **SAP CAP (Cloud Application Programming Model)**.  
#### It follows the YouTube playlist tutorial:
👉 [CAP Tutorial Playlist](https://www.youtube.com/playlist?list=PL6RpkC85SLQBHPdfHQ0Ry2TMdsT-muECx)

#### And the blog post:
1. [Blog: Tutorial 1](https://qmacro.org/blog/posts/2024/01/15/developing-cap-in-containers-three-ways/)
---
File or Folder | Purpose
---------|----------
`app/` | content for UI frontends goes here
`db/` | your domain models and data go here
`srv/` | your service models and code go here
`package.json` | project metadata and configuration
`readme.md` | this getting started guide
---

## 📦 Docker Setup

### 1. Build Dockerfile
The Dockerfile is configured to provide a development environment for CAP:

- **Node.js 20**
- Dev tools: `curl`, `git`, `sqlite3`, `entr`, `source-highlight`, `tree`
- Install CAP SDK (`@sap/cds-dk`) globally
- Set `/workspace` as the working directory inside the container
- Add a non-root user and switch to it
  > ⚠️ Note: Global npm packages must be installed before switching users, otherwise the non-root user won’t have permission to access them.

---

### 2. Run the Dockerfile

#### a. Build the image
```bash
docker build -t cap-project .
```
- `-t cap-project` → tags the image as `cap-project`
#### b. Run the container
```bash
docker run -it --rm -v "$PWD":/workspace -p 4004:4004 cap-project bash 
``` 
- `-it` → runs the container in interactive mode with a terminal
- `--rm` → automatically removes the container when it exits
- `-v "$PWD":/workspace` → mounts the current directory into `/workspace` inside the container
- `-p 4004:4004` → maps CAP’s default port **4004** from the container to your host
- `bash` → starts an interactive **bash shell** inside the container

### Notes
- **CDS Add:** `add` in cds add features as we grow. 
- **Lint in CDS:** 
  - To add lint `cds add lint`.
  - Added packages - `eslint` and `@sap/eslint-plugin-cds`.
  - To run lint with output: `DEBUG=all cds lint .`
- `grep` - search for a pattern in a file.
  - To find where the template Jane. `grep -R -l "Jane" $(cds env get _home_cds-dk)`
- `cds env ls`
- **Runtime:** `cds run` is sugar coat of `cds serve all`.  (DEBUG=all) `cds serve` can run different services.
  - If no root is there (cds env get roots), this command throws errors. watch will not. 
- **Design time:** `cds watch`- watch for changes and restart the server.
  - Sugar coat of ` cds serve --watch`.
  - part of `cds-dk`, not `cds`.
- By default, all the services are odata. `@rest` makes it rest.
- **Action and function:** Functions are for get and no side effects. Actions are for post and side effects.
- CDS will not allow you to call a action with get.
- **Define a Service in CDS:** Each service should have `.js`(service handler) and `.cds` (service interface (entities, functions, actions, types)) (Like a API Spec).
  - Either both should have same name at same folder or mention @impl: 'filename.js(/.ts)' in `.cds`.