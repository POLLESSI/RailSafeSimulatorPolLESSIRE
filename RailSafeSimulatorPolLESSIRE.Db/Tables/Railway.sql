CREATE TABLE [dbo].[Railway]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[RailwayType] INT NOT NULL,
	[Length] DECIMAL(12,3) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,
	[Description] NVARCHAR(256) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Railway_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_Railway PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteRailway]
	ON [dbo].[Railway]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Rw
		SET [Active] = 0
		FROM [dbo].[Railway] AS Rw
		INNER JOIN deleted AS D
			ON D.[Id] = Rw.[Id];
	END

GO