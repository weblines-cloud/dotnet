var builder = WebApplication.CreateBuilder(args);

// Weblines sends the port in PORT (3000 for this template).
var port = Environment.GetEnvironmentVariable("PORT") ?? "3000";
builder.WebHost.UseUrls($"http://0.0.0.0:{port}");

var app = builder.Build();

app.MapGet("/health", () => Results.Ok(new { status = "ok" }));

app.MapGet("/", () => new { message = "Hello from Weblines", framework = "aspnetcore", dotnet = Environment.Version.ToString() });

app.MapGet("/api/greeting", (string? name) =>
{
    var greeting = Environment.GetEnvironmentVariable("GREETING") ?? "Hello";
    name = string.IsNullOrWhiteSpace(name) ? "world" : name[..Math.Min(name.Length, 50)];
    return new { greeting = $"{greeting}, {name}!" };
});

app.Run();
