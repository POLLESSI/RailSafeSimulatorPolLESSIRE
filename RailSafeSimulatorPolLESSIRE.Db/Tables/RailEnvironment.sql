CREATE TABLE [dbo].[RailEnvironment]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[RailEnvironmentType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude1] DECIMAL(9,6) NULL,
	[Longitude1] DECIMAL(9,6) NULL,
	[Latitude2] DECIMAL(9,6) NULL,
	[Longitude2] DECIMAL(9,6) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_RailEnvironment_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_RailEnvironment PRIMARY KEY CLUSTERED ([Id])
)

GO

CREATE TRIGGER [dbo].[OnDeleteRailEnvironment]
	ON [dbo].[RailEnvironment]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Re
		SET [Active] = 0
		FROM [dbo].[RailEnvironment] AS Re
		INNER JOIN deleted AS D
			ON D.[Id] = Re.[Id];
	END

GO