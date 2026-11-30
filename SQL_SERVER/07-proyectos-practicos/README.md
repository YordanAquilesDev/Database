# 🚀 Proyectos Prácticos de Bases de Datos (SQL Server)

Casos de estudio aplicados de extremo a extremo que integran modelado relacional, reglas de negocio, integridad referencial y consultas operativas.

---

## 1. Sistema de Gestión para el Sector Textil (`DB_Textil`)

Base de datos relacional diseñada para administrar la operación integral de una empresa textil, conectando tres procesos principales[cite: 1]:
* **Abastecimiento:** Registro de proveedores, compras y catálogo de materias primas con unidades de medida (`Metros`, `Kilos`, `Rollos`, `Unidades`)[cite: 1].
* **Producción:** Control de órdenes de fabricación por prenda y talla (`SKU`), supervisores asignados y consumo de insumos por lote[cite: 1].
* **Comercialización:** Gestión de ventas por sucursal, clientes, métodos de pago y control de inventario por tienda[cite: 1].

### Diagrama Entidad-Relación (ERD)

![Diagrama ER Sector Textil](../02-modelado-y-ddl/ER-Database.png)

*(Si prefieres centrar la imagen o ajustar su tamaño en GitHub, también puedes usar HTML:)*
<!-- <p align="center"><img src="../02-modelado-y-ddl/ER-Database.png" alt="Diagrama ER Sector Textil" width="800"></p> -->

---

## 2. Sistema de Monitoreo de Granja (`DB_Granja`)

Modelo relacional enfocado en el registro, trazabilidad y supervisión operativa de una granja, permitiendo controlar recursos, producción y estado general de las unidades monitoreadas.

### Diagrama Entidad-Relación (ERD)

![Diagrama ER Monitoreo Granja](./DB_Granja.jpg)
