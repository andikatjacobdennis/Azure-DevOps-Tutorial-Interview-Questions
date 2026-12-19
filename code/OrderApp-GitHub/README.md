# OrderApp on GitHub (videos 9 and 12)

These are the files that the public repository [andikatjacobdennis/OrderApp](https://github.com/andikatjacobdennis/OrderApp)
adds to the OrderApp code in [`../OrderApp`](../OrderApp):

- [`.github/workflows/build.yml`](.github/workflows/build.yml): a reusable workflow (`on: workflow_call`) that builds,
  tests and publishes OrderApp, and keeps it as the artifact `app`.
- [`.github/workflows/ci.yml`](.github/workflows/ci.yml): CI/CD. Builds every push and pull request to `main`, and
  deploys `main` to the dev web app with OpenID Connect (no secret), after an approval on the `dev` environment.
- [`azure-pipelines.yml`](azure-pipelines.yml): the same build and tests in Azure Pipelines, for the code in GitHub.
- [`.github/copilot-instructions.md`](.github/copilot-instructions.md): the project's rules for GitHub Copilot (video 12).
- [`.github/workflows/copilot-setup-steps.yml`](.github/workflows/copilot-setup-steps.yml): prepares the computer the
  Copilot coding agent works on. The job must be called `copilot-setup-steps` (video 12).
- [`.vscode/mcp.json`](.vscode/mcp.json): the Azure DevOps and GitHub MCP servers for agent mode in VS Code (video 12).

GitHub runs workflows only from `.github/workflows` at the root of a repository, so copy these files to the root of
your own repository. See [lab 9](../../labs/09-github.md).
