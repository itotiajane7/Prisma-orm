BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[Departments] (
    [DepartmentID] NVARCHAR(1000) NOT NULL,
    [DepartmentName] NVARCHAR(1000) NOT NULL,
    [DepartmentLocation] NVARCHAR(1000) NOT NULL,
    CONSTRAINT [Departments_pkey] PRIMARY KEY CLUSTERED ([DepartmentID]),
    CONSTRAINT [Departments_DepartmentName_key] UNIQUE NONCLUSTERED ([DepartmentName])
);

-- CreateTable
CREATE TABLE [dbo].[Employees] (
    [EmployeeID] NVARCHAR(1000) NOT NULL,
    [FirstName] NVARCHAR(1000) NOT NULL,
    [LastName] NVARCHAR(1000) NOT NULL,
    [EmailAddress] NVARCHAR(1000) NOT NULL,
    [Salary] DECIMAL(32,16) NOT NULL,
    [DepartmentID] NVARCHAR(1000) NOT NULL,
    CONSTRAINT [Employees_pkey] PRIMARY KEY CLUSTERED ([EmployeeID]),
    CONSTRAINT [Employees_EmailAddress_key] UNIQUE NONCLUSTERED ([EmailAddress])
);

-- AddForeignKey
ALTER TABLE [dbo].[Employees] ADD CONSTRAINT [Employees_DepartmentID_fkey] FOREIGN KEY ([DepartmentID]) REFERENCES [dbo].[Departments]([DepartmentID]) ON DELETE NO ACTION ON UPDATE CASCADE;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
