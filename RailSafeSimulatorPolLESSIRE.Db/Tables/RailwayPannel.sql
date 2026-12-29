CREATE TABLE [dbo].[RailwayPannel]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[RailwayPannelType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,	
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_RailwayPannel_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_RailwayPannel PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteRailwayPannel]
	ON [dbo].[RailwayPannel]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Rp
		SET [Active] = 0
		FROM [dbo].[RailwayPannel] AS Rp
		INNER JOIN deleted AS D
			ON D.[Id] = Rp.[Id];
	END

GO