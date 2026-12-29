CREATE TABLE [dbo].[Weather]
(
	[Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,

	[TemperatureCelsius] DECIMAL(6,2),
	[HumidityPercentage] DECIMAL(9,6) NULL,
	[WindSpeedKmh] DECIMAL(9,6) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Weather_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL
)
