object knightRider {
	method peso() { return 500 }
	method nivelPeligrosidad() { return 10 }
}

object arenaAGranel {
  var peso = 0

  method cambiarPeso(_peso) {
	peso=_peso
  }
  method peso() { return peso } 
  method nivelPeligrosidad() { return 1 }
}

object bumblebee {
  var esRobot=true
  method peso() { return 800 }
  method nivelPeligrosidad() {
	return if (esRobot) 30 else 15
  }

  method esRobot(valor) {
	esRobot=valor
  }
}

object paqueteDeLadrillos {
  var cantLadrillos = 1

  method peso() {
	return 2*cantLadrillos
  }
  method nivelPeligrosidad() { return 2 }

  method cambiarCantidadDeLadrillos(nuevaCantidad) {
	cantLadrillos=nuevaCantidad
  }
}

object bateriaAntiaerea {
  var tieneMisiles= true

  method peso() {
	return if (tieneMisiles) 300 else 200
  }

  method nivelPeligrosidad() {
	return if(tieneMisiles) 100 else 0
  }

  method tieneMisiles(valor) {
	tieneMisiles=valor
  }
}

object residuosRadiactivos {
  var peso= 0
  method peso() { return peso }
  method cambiarPeso(_peso) {
	peso=_peso
  }

  method nivelPeligrosidad() { return 200 }
}

object contenedorPortuario {
	var peso = 100 
	const cosasDentro=#{}
	method peso() {
	  return peso + cosasDentro.sum({c => c.peso()})
	}

	method agregrarCosa(unaCosa){
		cosasDentro.add(unaCosa)
	}

	method nivelPeligrosidad() {
	  return if (cosasDentro.isEmpty()) 0 else cosasDentro.map({c=> c.nivelPeligrosidad()}).max()
	}
  
}

object embalaje {
	var cosaEnvuelta = bumblebee 
	method envolver(unaCosa) {
	  cosaEnvuelta= unaCosa
	}
  method peso() { return cosaEnvuelta.peso() }

  method nivelPeligrosidad() {
	return cosaEnvuelta.nivelPeligrosidad() / 2
  }
}

