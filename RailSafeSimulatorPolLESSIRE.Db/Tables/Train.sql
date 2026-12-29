CREATE TABLE [dbo].[Train]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[TrainType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,
	[SpeedKmh] DECIMAL(7,3) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Train_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_Train PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteTrain]
	ON [dbo].[Train]	
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE T
		SET [Active] = 0
		FROM [dbo].[Train] AS T
		INNER JOIN deleted AS D
			ON D.[Id] = T.[Id];
	END

GO