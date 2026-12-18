using OrderApp.Discounts;

decimal price = 200m;
Console.WriteLine($"Price: {price}, you pay: {Discount.Apply(price)}");