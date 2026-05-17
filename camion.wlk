import cosas.*
import caminos.*
import destino.*

object camion {
	const property cosas = #{}
	const pesoCamion=1000
	const pesoMaximo= 2500
		
	method cargar(unaCosa) {
		if(cosas.contains(unaCosa)){
			self.error("El elemento ya esta cargado en el camion")
		}
		else{
			cosas.add(unaCosa)
		}
	}

	method descargar(unaCosa) {
		if(not cosas.contains(unaCosa)){
		self.error("El elemento no esta en el camion")}
		else{
			cosas.remove(unaCosa)
		}
	}

	method todoPesoEsPar() {
	  return cosas.all({c => self.esPar(c.peso()) })	//dentro de esPar() verificamos que cada cosa tengo un peso par
	}

	method esPar(peso) = (peso %2) == 0

	method algoPesa(peso) = cosas.any({c => c.peso() == peso})

	method pesoTotalCamion() = pesoCamion + cosas.sum({c => c.peso()})

	method estaExcedidoDePeso() = self.pesoTotalCamion() > pesoMaximo

	method cosaConNivel(nivel) = cosas.find({c => c.nivelPeligrosidad() == nivel})

	method cosasQueSuperanPeligrosidad(nivel) = cosas.filter({c => c.nivelPeligrosidad() > nivel})

	method cosasMasPeligrosasQue(unaCosa) = self.cosasQueSuperanPeligrosidad(unaCosa.nivelPeligrosidad())

	method puedeCircularEn(camino) = camino.puedePasar(self)

	method tieneCosaConPesoEntre(valorMinimo,valorMaximo) = cosas.any({c => c.peso().between(valorMinimo, valorMaximo)})

	method cosaMasPesada() = if (cosas.isEmpty()) self.error("No hay elementos en el camion") else cosas.max({c => c.peso()})

	method pesoDeLasCosas() = cosas.map({c => c.peso()})

	method totalBultos() = cosas.sum({c=> c.bultos()})

	method sufrirAccidente() {
	  cosas.forEach({c=> c.reaccionarAlAccidente()})
	}

	method transportar(destino, camino) {
        if (not camino.puedePasar(self)) {
            self.error("El camion no puede circular por este camino")
        }
		
		destino.recibirCarga(self.cosas())
        cosas.clear() // El camión queda vacío
    }

}
 