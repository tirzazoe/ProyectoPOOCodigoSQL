CREATE SCHEMA sales

--Tabla de producto

create table sales.product(
    code int IDENTITY(1,1) PRIMARY KEY
    , name_product nvarchar(100) not null 
    , price DECIMAL(10,2)not null
)

ALTER TABLE sales.product
DROP COLUMN price;

ALTER TABLE sales.product
ADD descripcion nvarchar (200) not null;

--Tabla de proveedor

create table sales.supplier(
    id_supplier int IDENTITY(1,1) PRIMARY KEY
    , name_supplier nvarchar(100) not null 
    , addresss nvarchar(100) not null
)

ALTER TABLE sales.supplier
ADD phone nvarchar (100) null;

ALTER TABLE sales.supplier
ALTER COLUMN phone nvarchar(100) NOT NULL;


--Tabla de Inventario

create table sales.inventory(
    id_inventory int IDENTITY(1,1) PRIMARY KEY
    , id_product int not null
    , sale_price DECIMAL (10,2) NOT NULL
    , quantity int not null
)


--Tabla de compra (producto_proveedor)

create table sales.purchase(
    supplier_id int NOT NULL
    , code_product int NOT NULL
    , purchase_price DECIMAL (10,2) NOT NULL
    , delivery_date DATE NOT NULL
)

ALTER TABLE sales.purchase
DROP COLUMN code_product;

ALTER TABLE sales.purchase
ADD code_product int;

ALTER TABLE sales.purchase
ADD PRIMARY KEY (supplier_id, code_product);

EXEC sp_help 'sales.product';

ALTER TABLE sales.product
DROP CONSTRAINT PK__product__357D4CF86F682959;

--Agregar la clave foranea para la tabla de inventario

ALTER TABLE sales.inventory
ADD CONSTRAINT FK_id_product
FOREIGN KEY (id_product) REFERENCES sales.product (code)

--Agregar las claves foraneas para la table de compra


ALTER TABLE sales.purchase
ADD CONSTRAINT FK_purchase_product
FOREIGN KEY (code_product) REFERENCES sales.product(code)

ALTER TABLE sales.purchase
ADD CONSTRAINT FK_purchase_supplier
FOREIGN KEY (supplier_id) REFERENCES sales.supplier(id_supplier)

EXEC sp_help 'sales.purchase';

ALTER TABLE sales.purchase
DROP CONSTRAINT FK_purchase_product; 

ALTER TABLE sales.product
DROP CONSTRAINT PK__product__357D4CF86F682959; 

ALTER TABLE sales.product
DROP COLUMN code;

ALTER TABLE sales.product
ADD code int IDENTITY(1,1) PRIMARY KEY

EXEC sp_help 'sales.supplier';

EXEC sp_help 'sales.inventory';

ALTER TABLE sales.purchase
DROP CONSTRAINT FK_purchase_product;

ALTER TABLE sales.purchase
DROP CONSTRAINT PK__purchase__3213E83F47101A71;
