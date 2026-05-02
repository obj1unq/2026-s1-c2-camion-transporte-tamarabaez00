import camion.*
import cosas.*
import caminos.*

object almacen {
    const cosasDentro = #{}

    method cosasDentro() = cosasDentro

    method cosasEnAlmacen(agregarCosas) {
      cosasDentro.addAll(agregarCosas)
    }

    method recibirCarga(nuevaCarga) {
        cosasDentro.addAll(nuevaCarga)
    }
}


