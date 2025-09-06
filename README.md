🛣️ Módulo Sui: Simulador de Consumo de Gasolina  
Este módulo en Move para Sui representa un viaje en automóvil como un objeto único en la blockchain. Calcula automáticamente el consumo de gasolina y el gasto total según los kilómetros recorridos, el rendimiento del vehículo y el precio por litro. Permite registrar, visualizar, duplicar y actualizar viajes mediante funciones invocables y transacciones programables.

❓ Problemática que resuelve  
En el desarrollo de dApps sobre Sui, modelar actividades cotidianas con lógica matemática y trazabilidad es complejo. Este módulo resuelve:

📦 Registro único del viaje: Cada objeto tiene identidad propia (has key)  
⛽ Cálculo automático del consumo: Litros consumidos y gasto total  
🔄 Actualización dinámica: Modifica el precio por litro y recalcula el gasto  
🧾 Visualización clara: Imprime los datos del viaje y genera descripciones  
📊 Comparación entre viajes: Evalúa eficiencia y economía

🧩 Estructura del módulo  
🚗 ConsumoGasolina  
\```move  
public struct ConsumoGasolina has key {  
  id: sui::object::UID,  
  conductor: string::String,  
  vehiculo: string::String,  
  km_recorridos: u64,  
  rendimiento_km_por_litro: u64,  
  precio_por_litro: u64,  
  litros_consumidos: u64,  
  gasto_total: u64  
}  
\```

⚙️ Funciones invocables  
🛠 Creación  
\```move  
public entry fun registrar_consumo(..., ctx: &mut TxContext)  
\```

🔧 Actualización  
\```move  
public entry fun actualizar_precio(consumo: &mut ConsumoGasolina, nuevo_precio: u64)  
\```

🔁 Duplicación  
\```move  
public entry fun duplicar_consumo(original: &ConsumoGasolina, ctx: &mut TxContext)  
\```

🧾 Visualización  
\```move  
public fun mostrar_consumo(consumo: &ConsumoGasolina)  
public fun generar_descripcion(consumo: &ConsumoGasolina): string::String  
\```

📊 Lógica de análisis  
\```move  
public fun comparar_gastos(c1: &ConsumoGasolina, c2: &ConsumoGasolina): u64  
public fun es_economico(consumo: &ConsumoGasolina, umbral: u64): bool  
\```

🧪 Comandos de prueba (CLI)  
Registrar viaje  
\```bash  
sui client call \  
--package <package_id> \  
--module consumo_gasolina \  
--function registrar_consumo \  
--args "Emmanuel" "Camioneta" 180 12 24 \  
--gas-budget 100000000  
\```

Actualizar precio por litro  
\```bash  
sui client call \  
--package <package_id> \  
--module consumo_gasolina \  
--function actualizar_precio \  
--args <object_id> 26 \  
--gas-budget 100000000  
\```

Duplicar viaje  
\```bash  
sui client call \  
--package <package_id> \  
--module consumo_gasolina \  
--function duplicar_consumo \  
--args <object_id> \  
--gas-budget 100000000  
\```

📦 Notas finales  
Este módulo demuestra:

✅ Dominio del lenguaje Move y el modelo de objetos en Sui  
✅ Aplicación de lógica matemática en blockchain  
✅ Compatibilidad con transacciones programables  
✅ Extensibilidad para agregar más atributos o tipos de transporte  

Ideal para portafolio, certificación, simuladores descentralizados o como base para dApps educativas y logísticas.

Desarrollado por **Emmanuel Juárez Pérez**  
Instituto Tecnológico de Aguascalientes
