CREATE TABLE [dbo].[RailwaySignal]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[RailwaySignalType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_RailwaySignal_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_RailwaySignal PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteRailwaySignal]
	ON [dbo].[RailwaySignal]	
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Rs
		SET [Active] = 0
		FROM [dbo].[RailwaySignal] AS Rs
		INNER JOIN deleted AS D
			ON D.[Id] = Rs.[Id];
	END

GO