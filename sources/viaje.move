module viaje::consumo_gasolina {
    use std::string;
    use std::debug;

    public struct ConsumoGasolina has key {
        id: sui::object::UID,
        conductor: string::String,
        vehiculo: string::String,
        km_recorridos: u64,
        rendimiento_km_por_litro: u64,
        precio_por_litro: u64,
        litros_consumidos: u64,
        gasto_total: u64,
    }

    public entry fun registrar_consumo(
        conductor: string::String,
        vehiculo: string::String,
        km_recorridos: u64,
        rendimiento_km_por_litro: u64,
        precio_por_litro: u64,
        ctx: &mut sui::tx_context::TxContext
    ) {
        assert!(rendimiento_km_por_litro > 0, 1);
        assert!(precio_por_litro > 0, 2);
        let litros = km_recorridos / rendimiento_km_por_litro;
        let gasto = litros * precio_por_litro;
        let id = sui::object::new(ctx);
        let consumo = ConsumoGasolina {
            id,
            conductor,
            vehiculo,
            km_recorridos,
            rendimiento_km_por_litro,
            precio_por_litro,
            litros_consumidos: litros,
            gasto_total: gasto,
        };
        sui::transfer::transfer(consumo, sui::tx_context::sender(ctx));
    }

    public fun mostrar_consumo(consumo: &ConsumoGasolina) {
        debug::print(&string::utf8(b"Conductor: "));
        debug::print(&consumo.conductor);
        debug::print(&string::utf8(b"Vehículo: "));
        debug::print(&consumo.vehiculo);
        debug::print(&string::utf8(b"Kilómetros recorridos: "));
        debug::print<u64>(&consumo.km_recorridos);
        debug::print(&string::utf8(b"Rendimiento (km/l): "));
        debug::print<u64>(&consumo.rendimiento_km_por_litro);
        debug::print(&string::utf8(b"Precio por litro: "));
        debug::print<u64>(&consumo.precio_por_litro);
        debug::print(&string::utf8(b"Litros consumidos: "));
        debug::print<u64>(&consumo.litros_consumidos);
        debug::print(&string::utf8(b"Gasto total: "));
        debug::print<u64>(&consumo.gasto_total);
    }

    public entry fun actualizar_precio(consumo: &mut ConsumoGasolina, nuevo_precio: u64) {
        assert!(nuevo_precio > 0, 3);
        consumo.precio_por_litro = nuevo_precio;
        consumo.gasto_total = consumo.litros_consumidos * nuevo_precio;
    }

    public fun comparar_gastos(c1: &ConsumoGasolina, c2: &ConsumoGasolina): u64 {
        if (c1.gasto_total > c2.gasto_total) {
            c1.gasto_total
        } else {
            c2.gasto_total
        }
    }

    public fun es_economico(consumo: &ConsumoGasolina, umbral: u64): bool {
        consumo.gasto_total < umbral
    }

    public fun generar_descripcion(consumo: &ConsumoGasolina): string::String {
        let mut desc = string::utf8(b"El conductor ");
        string::append(&mut desc, consumo.conductor);
        string::append(&mut desc, string::utf8(b" manejó un "));
        string::append(&mut desc, consumo.vehiculo);
        string::append(&mut desc, string::utf8(b" por muchos kilómetros. Gasto total: "));
        // En lugar de convertir el número, lo mostramos por separado
        debug::print<u64>(&consumo.gasto_total);
        desc
    }

    public entry fun duplicar_consumo(original: &ConsumoGasolina, ctx: &mut sui::tx_context::TxContext) {
        let nuevo_id = sui::object::new(ctx);
        let copia = ConsumoGasolina {
            id: nuevo_id,
            conductor: original.conductor,
            vehiculo: original.vehiculo,
            km_recorridos: original.km_recorridos,
            rendimiento_km_por_litro: original.rendimiento_km_por_litro,
            precio_por_litro: original.precio_por_litro,
            litros_consumidos: original.litros_consumidos,
            gasto_total: original.gasto_total,
        };
        sui::transfer::transfer(copia, sui::tx_context::sender(ctx));
    }
}
