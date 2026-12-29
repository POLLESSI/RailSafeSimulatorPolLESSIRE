CREATE TABLE [dbo].[RailwayBuilding]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[RailwayBuildingType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_RailwayBuilding_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_RailwayBuilding PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteRailwayBuilding]
	ON [dbo].[RailwayBuilding]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Rb
		SET [Active] = 0
		FROM [dbo].[RailwayBuilding] AS Rb
		INNER JOIN deleted AS D
			ON D.[Id] = Rb.[Id];
	END

GO
