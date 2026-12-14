# Análisis de ventas en PostgreSQL de un local de comida asiática

Una sucursal de comida asiática en Capital Federal quiere realizar un análisis de su negocio para mejorar el estado de ventas, identificar temporadas altas y saber dónde asignar mejor sus recursos.

1. Problemas de negocio  
   1. Ranking de platos por categoría  
   2. ¿Cuáles son los clientes con mayor consumo?  
   3. ¿Por cuál medio se realizan más ventas?   
   4. ¿Cómo evolucionan por mes las ventas del negocio?

2. Base de datos   
   1. Tablas:   
      1. Clientes: 20 valores cargados (6 sin localidad, 5 sin mail registrado).  
      2. Productos: 32 valores cargados (2 sin categoría, 2 sin precio).  
      3. Pedidos: 85 valores cargados (3 sin fecha registrada).

3. Limpieza de datos  
   1. Se registraron 2 productos sin categoría, por lo cual no se toman en cuenta dentro del ranking por categoría.   
   2. Se encontraron 2 productos sin precio, los cuales se registraron con 0 con Coalesce. 

4. Conclusiones principales  
   1. Se distingue el plato Sushi Surtido, sin categoría asignada, es el más vendido, con un total de ventas de \$364.000, Kazuma (vt:\$182.000) lidera en categoría de Sushi y Shogun Mixto (\$135.000) en Teppan.

   2. Martina Alvarez se establece como el cliente con mayor consumo en el local con un total de \$414.000, consumiendo casi el doble del segundo cliente en el top, se podría ofrecerle algún beneficio para mantener los clientes e incentivar al consumo. 

   3. Se identifica que el mes de Noviembre (\$678.500) y Diciembre (\$445.000) son las temporadas de mayor consumo, puede llegar a tener cierta relación por temporada alta de turismo en la estación de verano y parada de cruceros. 

   4. PedidosYa encabeza como la aplicación y el medio por el cual se realizan más ventas en el local con un total de \$1.138.000, por sucursal se verifica que es el medio con menor venta con \$309.500, es recomendable ofrecer promociones y descuentos por el local para aumentar ventas o reforzar el marketing para promocionar la marca. 

5. Cómo ejecutar scripts con DBeaver

   1. Luego de ejecutar la creación de la base de datos Capstone\_project, renovar, luego en postgres \> bases de datos \> capstone\_project (establecer como predeterminado).

   2. Estructura.sql: Crear la base de datos y el esquema, ejecutar SET search\_path to public para conectar al esquema, crear las tablas de clientes, productos y pedidos, realizar la inserción de datos dentro la transacción de Begin; Commit;

   3. Analisis.sql: Ejecutar conexión a esquema son SET search\_path to public, ejecuta las cuatro sentencias comentadas.

