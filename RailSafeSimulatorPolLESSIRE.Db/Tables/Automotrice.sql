CREATE TABLE [dbo].[Automotrice]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[AutomotriceType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,	
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Automotrice_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1


	CONSTRAINT PK_Automotrice PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteAutomotrice]
	ON [dbo].[Automotrice]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Atm
		SET [Active] = 0
		FROM [dbo].[Automotrice] AS Atm
		INNER JOIN deleted AS D
			ON D.[Id] = Atm.[Id];
	END

GO