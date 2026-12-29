using Microsoft.AspNetCore.Authentication;
using RailSafeSimulatorPolLESSIRE.Application.Interfaces;
using RailSafeSimulatorPolLESSIRE.Domain.Entities;
using RailSafeSimulatorPolLESSIRE.Domain.Interfaces;
using RailSafeSimulatorPolLESSIRE.Infrastructure.Repositories;
using RailSafeSimulatorPolLESSIRE.Infrastructure.Services;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddScoped<IAuditService, AuditService>();
builder.Services.AddScoped<IAuthorizationService, AuthorizationService>();
builder.Services.AddScoped<IAuthenticationService, AuthenticationService>();
builder.Services.AddScoped<IAutomotriceService, AutomotriceService>();
builder.Services.AddScoped<IMonitoringService, MonitoringService>();
builder.Services.AddScoped<INotificationService, NotificationService>();
builder.Services.AddScoped<INUserService, NUserService>();
builder.Services.AddScoped<IRailwayBuildingService, RailwayBuildingService>();
builder.Services.AddScoped<IRailwayInstrumentService, RailwayInstrumentService>();
builder.Services.AddScoped<IRailwayPannelService, RailwayPannelService>();
builder.Services.AddScoped<IRailwayService, RailwayService>();
builder.Services.AddScoped<IRailwaySignalService, RailwaySignalService>();
builder.Services.AddScoped<ISensorService, SensorService>();
builder.Services.AddScoped<ITrainService, TrainService>();
builder.Services.AddScoped<IWaggonService, WaggonService>();

// Add repositories to the container.
builder.Services.AddScoped<IAuditRepository, AuditRepository>();
builder.Services.AddScoped<IAuthorizationRepository, AuthorizationRepository>();
builder.Services.AddScoped<IAuthenticationRepository, AuthenticationRepository>();
builder.Services.AddScoped<IAutomotriceRepository, AutomotriceRepository>();
builder.Services.AddScoped<IMonitoringRepository, MonitoringRepository>();
builder.Services.AddScoped<INotificationRepository, NotificationRepository>();
builder.Services.AddScoped<INUserRepository, NUserRepository>();
builder.Services.AddScoped<IRailwayBuildingRepository, RailwayBuildingRepository>();
builder.Services.AddScoped<IRailwayInstrumentRepository, RailwayInstrumentRepository>();
builder.Services.AddScoped<IRailwayPannelRepository, RailwayPannelRepository>();
builder.Services.AddScoped<IRailwayRepository, RailwayRepository>();
builder.Services.AddScoped<IRailwaySignalRepository, RailwaySignalRepository>();
builder.Services.AddScoped<ISensorRepository, SensorRepository>();
builder.Services.AddScoped<ITrainRepository, TrainRepository>();
builder.Services.AddScoped<IWaggonRepository, WaggonRepository>();

// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddAuthorization(options =>
{
    options.AddPolicy("CanRunSimulation", policy =>
        policy.RequireRole(
            "Operator",
            "Engineer",
            "Admin"));

    options.AddPolicy("CanInjectFault", policy =>
        policy.RequireRole(
            "Engineer",
            "Admin"));

    options.AddPolicy("CanReadAudit", policy =>
        policy.RequireRole("Admin"));
});

builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

var summaries = new[]
{
    "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
};

app.MapGet("/weatherforecast", () =>
{
    var forecast = Enumerable.Range(1, 5).Select(index =>
        new WeatherForecast
        (
            DateOnly.FromDateTime(DateTime.Now.AddDays(index)),
            Random.Shared.Next(-20, 55),
            summaries[Random.Shared.Next(summaries.Length)]
        ))
        .ToArray();
    return forecast;
})
.WithName("GetWeatherForecast")
.WithOpenApi();

app.Run();

internal record WeatherForecast(DateOnly Date, int TemperatureC, string? Summary)
{
    public int TemperatureF => 32 + (int)(TemperatureC / 0.5556);
}
