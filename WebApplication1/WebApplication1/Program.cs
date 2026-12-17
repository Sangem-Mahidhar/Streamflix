
using Microsoft.EntityFrameworkCore;
using WebApplication1.Data;

var builder = WebApplication.CreateBuilder(args);

// Read database details from ConfigMap and Secret
var databaseServer = builder.Configuration["DATABASE_SERVER"];
var databasePort = builder.Configuration["DATABASE_PORT"];
var databaseName = builder.Configuration["DATABASE_NAME"];
var mysqlUsername = builder.Configuration["MYSQL_USERNAME"];
var mysqlPassword = builder.Configuration["MYSQL_PASSWORD"];

// Build the MySQL connection string
var connectionString =
    $"Server={databaseServer};" +
    $"Port={databasePort};" +
    $"Database={databaseName};" +
    $"User={mysqlUsername};" +
    $"Password={mysqlPassword};";

// Add services to the container.
builder.Services.AddRazorPages();

// Configure MySQL database
builder.Services.AddDbContext<ApplicationDbContext>(options =>
    options.UseMySQL(connectionString)
);

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error");
}

app.UseRouting();

app.UseAuthorization();

app.MapStaticAssets();
app.MapRazorPages()
   .WithStaticAssets();

// Health endpoint for Kubernetes
app.MapGet("/health", () => "Healthy");

app.Run();
