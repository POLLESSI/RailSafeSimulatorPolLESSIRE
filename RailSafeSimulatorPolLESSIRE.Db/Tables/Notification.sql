CREATE TABLE [dbo].[Notification]
(
	[Id] INT IDENTITY(1,1),
	[Name] NVARCHAR(128) NOT NULL,
	[NotificationType] INT NOT NULL,
	[Description] NVARCHAR(256) NULL,
	[CreatedAtUtc] DATETIME2(3) NOT NULL CONSTRAINT DF_Notification_CreatedAtUtc DEFAULT SYSUTCDATETIME(),
	[UpdatedAtUtc] DATETIME2(3) NULL,
	[Active] BIT NOT NULL DEFAULT 1

	CONSTRAINT PK_Notification PRIMARY KEY CLUSTERED ([Id]),
)

GO

CREATE TRIGGER [dbo].[OnDeleteNotification]
	ON [dbo].[Notification]
	INSTEAD OF DELETE
	AS 
	BEGIN
		SET NOCOUNT ON;

		UPDATE Nt
		SET [Active] = 0
		FROM [dbo].[Notification] AS Nt
		INNER JOIN deleted AS D
			ON D.[Id] = Nt.[Id];
	END

GO