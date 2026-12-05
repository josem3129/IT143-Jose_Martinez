DROP TABLE IF EXISTS dbo.t_total_pizza_types;
GO

CREATE TABLE dbo.t_total_pizza_types
(
    pizza_names INT NOT NULL,

    current_date_time DATETIME NOT NULL
        DEFAULT GETDATE(),

    CONSTRAINT PK_total_pizza_types
        PRIMARY KEY CLUSTERED (pizza_names ASC)
);
GO