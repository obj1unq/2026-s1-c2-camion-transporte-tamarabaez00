import camion.*
import caminos.*
import destino.*

object knightRider {
	method peso() { return 500 }
	method nivelPeligrosidad() { return 10 }
	method bultos() { return 1 }
	method reaccionarAlAccidente() {  }
}

object arenaAGranel {
  var peso = 0

  method cambiarPeso(_peso) {
	peso=_peso
  }

  method peso() { return peso } 
  method nivelPeligrosidad() { return 1 }
  method bultos() { return 1 }
  method reaccionarAlAccidente() { peso= peso +20 }
}

object robot {
  method nivelPeligrosidad() { return 30 }
}

object auto {
  method nivelPeligrosidad() { return 15 }
}

object bumblebee {
  var modo= robot
  method peso() { return 800 }
  method nivelPeligrosidad() =modo.nivelPeligrosidad()

  method modo() { return modo }

  method cambiarModo(nuevoModo) {
	modo= nuevoModo
  }

  method bultos() { return 2 }

  method reaccionarAlAccidente() { 
	if (modo == robot){ modo=auto }
	else modo = robot
	}
}

object paqueteDeLadrillos {
  var cantLadrillos = 1

  method peso() = 2*cantLadrillos
  method nivelPeligrosidad() { return 2 }

  method cambiarCantidadDeLadrillos(nuevaCantidad) {
	cantLadrillos=nuevaCantidad
  }

  method cantidadDeLadrillos() = cantLadrillos 

  method bultos() {
	return if (cantLadrillos <= 100) 1
			else if (cantLadrillos <= 300) 2
			else 3
  }

  method reaccionarAlAccidente() {
	cantLadrillos= (cantLadrillos - 12).max(0)	//si el valor es negativo se queda con el mayor(0 en este caso)
  }
}

object bateriaAntiaerea {
  var estado= conMisiles

  method peso() = estado.peso()

  method nivelPeligrosidad() = estado.nivelPeligrosidad()

  method tieneMisiles() = (estado == conMisiles)

  method tieneMisiles(valor) {
    estado = if (valor) conMisiles else sinMisiles
  }

  method bultos() = estado.bultos()

  method reaccionarAlAccidente() { estado=sinMisiles }
}

object conMisiles {
  method nivelPeligrosidad() = 100

  method peso() = 300

  method bultos() = 2
}

object sinMisiles {
  method nivelPeligrosidad() = 0

  method peso() = 200

  method bultos() = 1  
}

object residuosRadiactivos {
  var peso= 0
  method peso() { return peso }
  method cambiarPeso(_peso) {
	peso=_peso
  }

  method nivelPeligrosidad() { return 200 }
  method bultos() { return 1 }
  method reaccionarAlAccidente() {
	peso= peso + 15
  }
}

object contenedorPortuario {
	var peso = 100 
	const cosasDentro=#{}

	method peso() = peso + cosasDentro.sum({c => c.peso()})

	method agregarCosa(unaCosa){
		cosasDentro.add(unaCosa)
	}

	method nivelPeligrosidad() {
	  return if (cosasDentro.isEmpty()) 0 else cosasDentro.max({c => c.nivelPeligrosidad()}).nivelPeligrosidad()
	}

	method bultos() = 1 + cosasDentro.sum({c => c.bultos()})

	method reaccionarAlAccidente() {
	  cosasDentro.forEach({c => c.reaccionarAlAccidente()})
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

  method bultos() { return 2 }
  method reaccionarAlAccidente() {  }
}

