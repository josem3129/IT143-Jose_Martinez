DROP TABLE IF EXISTS dbo.t_category_item_count;
GO

CREATE TABLE dbo.t_category_item_count
(
    category VARCHAR(50) NOT NULL,

    total_items INT NOT NULL,

    current_date_time DATETIME NOT NULL
        DEFAULT GETDATE(),

    CONSTRAINT PK_category_item_count
        PRIMARY KEY CLUSTERED (category ASC)
);
GO