CREATE TABLE [dbo].[Sensor]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[SensorType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Sensor_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_Sensor PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteSensor]
	ON [dbo].[Sensor]	
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE S
		SET [Active] = 0
		FROM [dbo].[Sensor] AS S
		INNER JOIN deleted AS D
			ON D.[Id] = S.[Id];
	END

GO