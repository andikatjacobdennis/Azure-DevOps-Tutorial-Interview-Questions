using OrderApp.Discounts;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

// /total?amount=100 returns the total after the discount: 90
app.MapGet("/total", (decimal amount) => Discount.Apply(amount));

app.Run();
