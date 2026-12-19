# OrderApp: instructions for Copilot

OrderApp is a .NET 10 web API. `/total?amount=100` returns 90. The 10% discount is in `src/OrderApp.Discounts`.

- Build and test with `dotnet build OrderApp.slnx` and `dotnet test OrderApp.slnx`. Every change must pass the tests.
- For every bug you fix, add an MSTest test in `tests/OrderApp.Tests`, named like `Total_of_100_is_90`.
- Keep the price rules in `OrderApp.Discounts`. Keep `Program.cs` short.
- Do not change the workflows in `.github/workflows`, the Bicep files in `infra`, or `azure-pipelines.yml`.
- Do not add NuGet packages.
- Write comments and pull request text in plain English, with short sentences.