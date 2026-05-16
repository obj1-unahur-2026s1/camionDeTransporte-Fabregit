import camionDeTransporte-Fabregit.cosas.*
object camion {
    const cosasCargadas = []

    method cosasCargadas() = cosasCargadas
    method cargarCosa(unaCosa) {cosasCargadas.add(unaCosa)}
    method descargarCosa(unaCosa) {cosasCargadas.remove(unaCosa)}

    method pesoTotal() = 1000 + cosasCargadas.sum({c => c.peso()})

    method sonParesLosPesosDeLasCosas() = cosasCargadas.all({c => c.peso().even()})

    method hayUnaCosaDelPeso(unPeso) = cosasCargadas.any({c => c.peso() == unPeso})

    method obtenerLaPrimeraCosaConNivelDePeligro(unNivelDePeligro) = cosasCargadas.find({c => c.nivelDePeligro() == unNivelDePeligro})

    method obtenerTodasLasCosasConUnNivelDePeligro(unNivelDePeligro) = cosasCargadas.filter({c => c.nivelDePeligro() == unNivelDePeligro })

    method listaDeCosasQueSuperenUnNivelDePeligro(unNivelDePeligro) = cosasCargadas.filter({c => c.nivelDePeligro() > unNivelDePeligro })

    method hayAlgunaCosaQueExcedaUnNivelDePeligro(unNivelDePeligro) = cosasCargadas.any({c => c.unNivelDePeligro() > unNivelDePeligro})

    method estaExcedidoDePeso() = self.pesoTotal() >= 2500

    method puedeCircularEnRuta(unNivelDePeligro) = not self.estaExcedidoDePeso() and not self.hayAlgunaCosaQueExcedaUnNivelDePeligro(unNivelDePeligro)

    method hayAlgunaCosaDePesoEntre(valorMinimo, valorMaximo) = cosasCargadas.any({c => c.peso().between(valorMinimo, valorMaximo)})
  //method cosaMasPesada() = cosasCargadas({})
}