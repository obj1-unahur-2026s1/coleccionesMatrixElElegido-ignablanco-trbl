object neo {
  var energia = 100

    method esElElegido() = true
    method saltar() {energia = energia * 0.5}
    method vitalidad() = energia * 0.1
}

object morfeo {
  var vitalidad = 8
  var estaCansado = false
    
    method esElElegido() = false
    method vitalidad() = vitalidad
    method saltar() {
        vitalidad = 0.max(vitalidad - 1)
        estaCansado = !estaCansado
    }
    method estaCansado() = estaCansado
}

object trinity {
    method vitalidad() = 0
    method saltar() {}
    method estaCansado() = false
}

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
    
}