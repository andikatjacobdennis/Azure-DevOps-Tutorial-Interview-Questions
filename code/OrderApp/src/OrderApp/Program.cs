using Azure.Identity;
using Microsoft.Extensions.Configuration.AzureAppConfiguration;
using Microsoft.FeatureManagement;
using Microsoft.OpenTelemetry;
using OrderApp.Discounts;

var builder = WebApplication.CreateBuilder(args);

// In Azure, the app sends requests, dependencies, logs and metrics to Application Insights.
// The Bicep file sets APPLICATIONINSIGHTS_CONNECTION_STRING. On your PC it is empty, so nothing is sent.
if (!string.IsNullOrEmpty(builder.Configuration["APPLICATIONINSIGHTS_CONNECTION_STRING"]))
{
    builder.UseMicrosoftOpenTelemetry(options => options.Exporters = ExportTarget.AzureMonitor);
}
builder.Services.AddHttpClient();

// In Azure, feature flags come from Azure App Configuration, read with the app's own identity (no secret).
// On your PC there is no endpoint, so the flags in appsettings.json are used.
// optional: true means the app still starts if the flags cannot be read. Every flag is then off.
string? appConfig = builder.Configuration["AppConfig:Endpoint"];
string label = builder.Configuration["AppConfig:Label"] ?? LabelFilter.Null;
if (!string.IsNullOrEmpty(appConfig))
{
    builder.Configuration.AddAzureAppConfiguration(options => options
        .Connect(new Uri(appConfig), new ManagedIdentityCredential(ManagedIdentityId.SystemAssigned))
        .ConfigureStartupOptions(startup => startup.Timeout = TimeSpan.FromSeconds(15))
        .UseFeatureFlags(flags =>
        {
            flags.Select(KeyFilter.Any, label);
            flags.SetRefreshInterval(TimeSpan.FromSeconds(30));
        }), optional: true);
    builder.Services.AddAzureAppConfiguration();
}
builder.Services.AddFeatureManagement();

var app = builder.Build();
if (!string.IsNullOrEmpty(appConfig))
{
    app.UseAzureAppConfiguration();
}

// The home page shows a banner when the Banner flag is on.
app.MapGet("/", async (IFeatureManager features) =>
    await features.IsEnabledAsync("Banner")
        ? "OrderApp. This week only: 10% off every order!"
        : "OrderApp");

// /total?amount=100 returns the total after the discount: 90
app.MapGet("/total", (decimal amount) => Discount.Apply(amount));

// /receipt?amount=100 makes a receipt. It asks /total for the price, so one trace holds two requests.
// The wait stands in for a slow payment service: this is the slow request we find in Application Insights.
app.MapGet("/receipt", async (decimal amount, HttpRequest request, IHttpClientFactory http) =>
{
    var client = http.CreateClient();
    var total = await client.GetStringAsync($"{request.Scheme}://{request.Host}/total?amount={amount}");
    await Task.Delay(TimeSpan.FromSeconds(1.5));
    return $"Receipt: amount {amount}, total {total}";
});

// Which build is running here: set by the pipeline.
app.MapGet("/version", () => builder.Configuration["APP_VERSION"] ?? "local");

app.Run();
