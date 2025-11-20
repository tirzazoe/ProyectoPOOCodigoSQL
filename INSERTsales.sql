

--Agregar informacion a la tabla de producto

INSERT into sales.product (
    name_product,
    descripcion
)values(
    'Jabon Dove',
    'Barra de belleza que se diferencia por su fórmula con un 1/4 de crema humectante 
    que no reseca la piel, dejándola suave, tersa y visiblemente saludable'
)

SELECT *from sales.product

UPDATE sales.product
SET descripcion =  'Barra humectante de 90g que no reseca la piel, 
                    dejándola suave, tersa y visiblemente saludable'
WHERE code = 1

--Agregar informacion a la tabla de proveedor


INSERT into sales.supplier(
    name_supplier,
    addresss
)values(
    'UNILEVER',
    'Colonia Girasoles calle 8'
)

SELECT *from sales.supplier

UPDATE sales.supplier
SET phone = '78453621'
WHERE id_supplier = 1;

--Agregar informacion a la tabla de inventario

INSERT into sales.inventory(
    id_product,
    sale_price,
    quantity
)values(
    '1',
    '25.60',
    '50'
)

SELECT *from sales.inventory

--Agregar informacion a la tabla de compras

INSERT into sales.purchase(
    supplier_id,
    code_product,
    purchase_price,
    delivery_date
)values(
    '1',
    '1',
    '9.50',
    '2025-05-22'
)


SELECT *from sales.purchase