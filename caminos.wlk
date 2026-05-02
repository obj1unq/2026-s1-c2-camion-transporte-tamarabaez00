import camion.*
import cosas.*
import destino.*

object ruta9 {
    const peligrosidadMaxima = 20 

    method puedePasar(unCamion) {
        return (not unCamion.estaExcedidoDePeso()) && unCamion.cosas().all({c => c.nivelPeligrosidad() < peligrosidadMaxima})
    }
}

object caminosVecinales {
    var pesoMaximoSoportado = 1000 

    method cambiarPesoMaximo(nuevoPeso){
        pesoMaximoSoportado= nuevoPeso
    }

    method puedePasar(unCamion) {
        return unCamion.pesoTotalCamion() <= pesoMaximoSoportado
    }
}