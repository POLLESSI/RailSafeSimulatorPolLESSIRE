CREATE TABLE [dbo].[Audit]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[AuditType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[Latitude] DECIMAL(9,6) NULL,
	[Longitude] DECIMAL(9,6) NULL,	
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Audit_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_Audit PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteAudit]
	ON [dbo].[Audit]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Au
		SET [Active] = 0
		FROM [dbo].[Audit] AS Au
		INNER JOIN deleted AS D
			ON D.[Id] = Au.[Id];
	END

GO
