import cosas.*

object camion {
	const property cosas = #{}
	const pesoCamion=1000
	const pesoMaximo= 2500
	const peligrosidadMaxima= 20 // hasta ahora no se menciono que pued cambiar
		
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

	method esPar(peso) {
	  return (peso %2) == 0
	}

	method algoPesa(peso) {
	  return cosas.any({c => c.peso() == peso})
	}

	method pesoTotalCamion() {
	  return pesoCamion + cosas.sum({c => c.peso()})
	}

	method estaExcedidoDePeso() {
	  return self.pesoTotalCamion() > pesoMaximo
	}

	method cosaConNivel(nivel) {
	  return cosas.find({c => c.nivelPeligrosidad() == nivel})
	}

	method cosasQueSuperanPeligrosidad(nivel) {
	  return cosas.filter({c => c.nivelPeligrosidad() > nivel})
	}

	method cosasMasPeligrosasQue(unaCosa) {
	  return self.cosasQueSuperanPeligrosidad(unaCosa.nivelPeligrosidad())
	}

	method puedeCircular() {
	  return (not self.estaExcedidoDePeso()) && cosas.all({c => c.nivelPeligrosidad() < peligrosidadMaxima})
	}

}
