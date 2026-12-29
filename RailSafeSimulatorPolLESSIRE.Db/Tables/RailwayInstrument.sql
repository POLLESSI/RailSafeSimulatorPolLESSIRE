CREATE TABLE [dbo].[RailwayInstrument]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[RailwayInstrumentType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,	
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_RailwayInstrument_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_RailwayInstrument PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteRailwayInstrument]
	ON [dbo].[RailwayInstrument]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Ri
		SET [Active] = 0
		FROM [dbo].[RailwayInstrument] AS Ri
		INNER JOIN deleted AS D
			ON D.[Id] = Ri.[Id];
	END

GO
