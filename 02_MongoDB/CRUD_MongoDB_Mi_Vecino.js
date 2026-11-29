/*
 MI VECINO - SCRIPT CRUD COMPLETO EN MONGODB (mongosh)
*/
// -----------------------------------------------------------
// 01. PREPARACION DEL ENTORNO
// -----------------------------------------------------------
use('mi_vecino_nosql');

db.productos_crud_prueba.drop(); // Elimina SOLO datos de prueba de esta coleccion.
db.createCollection('productos_crud_prueba');
db.productos_crud_prueba.createIndex({ codigo: 1 }, { unique: true });
print('Coleccion de practica lista.');
printjson(db.productos_crud_prueba.getIndexes());

// -----------------------------------------------------------
// 02. CREATE - INSERTAR 15 PRODUCTOS FICTICIOS
// -----------------------------------------------------------
const insercion = db.productos_crud_prueba.insertMany([
  { codigo: 'P001', nombre: 'Arroz Costeno Extra 1 kg', categoria: 'Abarrotes', precio: 4.50, stock: 50 },
  { codigo: 'P002', nombre: 'Azucar rubia 1 kg', categoria: 'Abarrotes', precio: 4.20, stock: 40 },
  { codigo: 'P003', nombre: 'Leche Gloria Evaporada 400 g', categoria: 'Lacteos', precio: 4.00, stock: 25 },
  { codigo: 'P004', nombre: 'Aceite Primor Vegetal 1 L', categoria: 'Abarrotes', precio: 10.00, stock: 30 },
  { codigo: 'P005', nombre: 'Fideos Don Vittorio 500 g', categoria: 'Abarrotes', precio: 3.50, stock: 32 },
  { codigo: 'P006', nombre: 'Gaseosa Coca-Cola 500 ml', categoria: 'Bebidas', precio: 3.00, stock: 45 },
  { codigo: 'P007', nombre: 'Gaseosa Inca Kola 500 ml', categoria: 'Bebidas', precio: 3.00, stock: 38 },
  { codigo: 'P008', nombre: 'Agua San Luis 625 ml', categoria: 'Bebidas', precio: 2.00, stock: 60 },
  { codigo: 'P009', nombre: 'Galletas Oreo 108 g', categoria: 'Snacks', precio: 2.80, stock: 28 },
  { codigo: 'P010', nombre: 'Cafe Altomayo 200 g', categoria: 'Abarrotes', precio: 15.00, stock: 24 },
  { codigo: 'P011', nombre: 'Papel higienico 4 rollos', categoria: 'Higiene', precio: 7.50, stock: 21 },
  { codigo: 'P012', nombre: 'Detergente 500 g', categoria: 'Limpieza', precio: 5.50, stock: 30 },
  { codigo: 'P013', nombre: 'Jabon de tocador', categoria: 'Higiene', precio: 2.20, stock: 12 },
  { codigo: 'P014', nombre: 'Chocolate para taza', categoria: 'Snacks', precio: 4.20, stock: 16 },
  { codigo: 'P015', nombre: 'Chocolate Sublime 30 g', categoria: 'Snacks', precio: 2.50, stock: 35 }
]);
print('CREATE - Documentos insertados: ' + Object.keys(insercion.insertedIds).length);
print('Total actual: ' + db.productos_crud_prueba.countDocuments({})); // 15

// -----------------------------------------------------------
// 03. READ - CONSULTAS DE PRODUCTOS
// -----------------------------------------------------------
print('\nREAD - Todos los productos:');
printjson(db.productos_crud_prueba.find({}, { _id: 0 }).sort({ codigo: 1 }).toArray());

print('\nREAD - Producto por codigo P001:');
printjson(db.productos_crud_prueba.findOne({ codigo: 'P001' }, { projection: { _id: 0 } }));

print('\nREAD - Productos categoria Bebidas:');
printjson(db.productos_crud_prueba.find({ categoria: 'Bebidas' }, { _id: 0 }).toArray());

print('\nREAD - Productos con stock menor que 30:');
printjson(db.productos_crud_prueba.find({ stock: { $lt: 30 } }, { _id: 0 }).toArray());

// -----------------------------------------------------------
// 04. UPDATE - ACTUALIZACIONES INDIVIDUALES Y MASIVAS
// -----------------------------------------------------------
print('\nUPDATE 1 - Cambiar precio P001 (4.50 a 5.00):');
printjson(db.productos_crud_prueba.updateOne(
  { codigo: 'P001' },
  { $set: { precio: 5.00 } }
));
printjson(db.productos_crud_prueba.findOne({ codigo: 'P001' }, { projection: { _id: 0 } }));

print('\nUPDATE 2 - Aumentar 20 unidades de stock P003:');
printjson(db.productos_crud_prueba.updateOne(
  { codigo: 'P003' },
  { $inc: { stock: 20 } }
));
printjson(db.productos_crud_prueba.findOne({ codigo: 'P003' }, { projection: { _id: 0 } }));

print('\nUPDATE 3 - Cambiar precio y stock de P004:');
printjson(db.productos_crud_prueba.updateOne(
  { codigo: 'P004' },
  { $set: { precio: 10.50, stock: 35 } }
));
printjson(db.productos_crud_prueba.findOne({ codigo: 'P004' }, { projection: { _id: 0 } }));

print('\nUPDATE 4 - Aumentar 10 unidades a todos los productos Bebidas:');
printjson(db.productos_crud_prueba.updateMany(
  { categoria: 'Bebidas' },
  { $inc: { stock: 10 } }
));
printjson(db.productos_crud_prueba.find({ categoria: 'Bebidas' }, { _id: 0 }).toArray());

// -----------------------------------------------------------
// 05. DELETE - ELIMINACIONES CONTROLADAS SOLO EN PRUEBAS
// -----------------------------------------------------------
print('\nDELETE 1 - Eliminar el producto P015:');
printjson(db.productos_crud_prueba.deleteOne({ codigo: 'P015' }));
printjson(db.productos_crud_prueba.findOne({ codigo: 'P015' })); // null
print('Total despues de deleteOne: ' + db.productos_crud_prueba.countDocuments({})); // 14

print('\nDELETE 2 - Eliminar productos con stock inferior a 20:');
printjson(db.productos_crud_prueba.deleteMany({ stock: { $lt: 20 } }));
print('Total despues de deleteMany: ' + db.productos_crud_prueba.countDocuments({})); // 12

// -----------------------------------------------------------
// 06. VERIFICACION FINAL
// -----------------------------------------------------------
print('\nVERIFICACION FINAL CRUD:');
print('Documentos restantes en la coleccion de prueba: ' +
      db.productos_crud_prueba.countDocuments({}));
printjson(db.productos_crud_prueba.find({}, { _id: 0 }).sort({ codigo: 1 }).toArray());

print('\nLa coleccion original productos NO se ha modificado por este script.');
print('Conteo en productos (solo lectura): ' + db.productos.countDocuments({}));
print('Conteo en productos_integracion_prueba (solo lectura): ' +
      db.productos_integracion_prueba.countDocuments({}));


