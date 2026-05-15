object knightRider {
    method peso() = 500
    method nivelDePeligro() = 10  
}

object bumblebee {
    var esUnAuto = true

    method transformar(){esUnAuto = !esUnAuto}
    method peso() = 800
    method nivelDePeligro(){
        if (esUnAuto){
            return 15
        }
        else{
            return 30
        }
    }  
}

object paqueteDeLadrillos {
    var ladrillos = 0

    method agregarLadrillos(cantLadrillos) {
      ladrillos =+ cantLadrillos
    }
    method peso() = ladrillos * 2 
    method nivelDePeligro() = 2
}

object arenaAGranel {
    var peso = 0

    method pesoNuevo(unPeso){
        peso = unPeso
    } 
    method peso() = peso
    method nivelDePeligro() = 1  
}

object bateriaAntiarea {
    var estaConLosMisiles = false
    
    method ponerMisiles() {estaConLosMisiles = !estaConLosMisiles}
    method peso(){
        if (estaConLosMisiles){
            return 300
        }else{
            return 200
        }
    }
    method nivelDePeligro(){
        if (estaConLosMisiles){
            return 100
        }else{
            return 0
        }
    }
}

object contenedorPortuario {
    const cosasAdentro = []

    method peso() = 100 + cosasAdentro.sum({c => c.peso()})
    method nivelDePeligro() = cosasAdentro.max({c => c.unNivelDePeligro()})
    method cargarCosa(unaCosa) {cosasAdentro.add(unaCosa)}
}

object residuosRadioactivos {
    var peso = 30

    method pesoNuevo(unPeso){
        peso = unPeso
    } 
    method peso() = peso
    method nivelDePeligro() = 200  
}
object embalajeDeSeguridad {
    const unaCosaAdentro = []
    var peso = 0

    method cosaAdentro() = unaCosaAdentro
    method peso() = unaCosaAdentro.max({c => c.peso()}).peso() 
    method nivelDePeligro() = unaCosaAdentro.anyOne({c => c.unNivelDePeligro()}) / 2
    method cargarCosa(unaCosa) {unaCosaAdentro.add(unaCosa)}
}