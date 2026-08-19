object luisa{
    var personajeActivo = mario
    method cambiarPersonajeActivo(nuevoPersonaje){personajeActivo = nuevoPersonaje}
    method aparece(unElemento){
        personajeActivo.encontrar(unElemento)
    }
}
object floki{
    var armaEquipada = ballesta
    method cambiarArmaEquipada(nuevaArma){armaEquipada = nuevaArma}
    method encontrar(elemento){
        elemento.recibirAtaque(armaEquipada.potencia())
        if (elemento.estaCargado()){
            elemento.registraruso()
            }
    } 
}
object mario{
    var valorRecolectado = 0
    var elementosEncontrados = []
    method encontrar(elemento){
        valorRecolectado = valorRecolectado + elemento.valor()
        elemento.recibirTrabajo(){
        }
        elementosEncontrados = elementosEncontrados.add(elemento)
    }
    method ultimoElementoEncontrado(){
        return  elementosEncontrados.last() 
    }
    method esFeliz() = valorRecolectado >= 50 || self.ultimoElementoEncontrado().altura() >= 10
}
object ballesta{
    var flechas = 10
    const potencia = 4
    method estaCargada() = flechas >= 1
    method usar() {flechas = flechas -1 }
    method potencia() = potencia
}
object jabalina{
    const potencia = 30
    method estaCargada() = true
    method usar(){!self.estaCargada()}
    method potencia() = potencia
}
object castillo{
    var altura = 20
    var defensa = 150
    method altura() = altura
    method recibirAtaque(potencia){
        defensa = defensa - potencia
    }
    method valor() = defensa/5
    method recibirTrabajo(){
        defensa = defensa+20.min(200)
    }
}
object aurora{
    var altura = 1
    var estaViva = true 
    method altura() = altura
    method recibirAtaque(potencia){
        if (potencia > 10){
            estaViva = false
        }
    }
    method valor() = 15
    method recibirTrabajo(){}
}
object tipa{
    var altura = 8
    method altura() = altura
    method cambiarAltura(nuevoAltura) {altura = nuevoAltura}
    method recibirAtaque(potencia){}
    method valor() = altura * 2
    method recibirTrabajo(){altura = altura + 1}
}