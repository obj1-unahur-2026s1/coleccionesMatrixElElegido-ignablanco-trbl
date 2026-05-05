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
    method esElElegido() = false
}