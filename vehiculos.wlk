import pasajeros.*


object nave {
    const property pasajeros = [neo,morfeo,trinity]

    method subirA(unPasajero){
        pasajeros.add(unPasajero)
    }
    method bajarA(unPasajero) {
        pasajeros.remove(unPasajero)
    }

    method cuantosPasajeros() = pasajeros.size()
    method pasajeroMasVital() = pasajeros.max({P => P.vitalidad()})

    method estaElElegido() = pasajeros.any({P => P.esElElegido()})
    
    method chocar(){
    pasajeros.forEach({P => P.saltar()})
    pasajeros.clear()
    }
}
