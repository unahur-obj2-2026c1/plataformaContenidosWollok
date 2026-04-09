class Contenido {
  const property titulo
  var costoBase
  method modificarCostoBase(unValor) {
    costoBase = unValor
  } 
  method costoBase()
}

class Pelicula inherits Contenido {
  override method costoBase() = costoBase
}

class Serie inherits Contenido {
  const temporadas = []

  override method costoBase() = costoBase +
  temporadas.average{t=>t.costo()}

  method agregarTemporada(nroTemp) {
    if(self.nrosTemporadas().contains(nroTemp)) {
      self.error("ya existe else nro de temporada")      
    }
    temporadas.add(new Temporada(numero=nroTemp))
  }
  method nrosTemporadas() = temporadas.map{t=>t.numero()}
  method agregarEpisodio(nroTemp,numeroEp,tituloEp,costoEp) {
    if(!self.nrosTemporadas().contains(nroTemp)) {
      self.error("no existe el número de temporada para el episodio que se quiere agregar")
    }
    temporadas.find({t=>t.numero() ==  nroTemp}).agregarEpisodio(numeroEp,tituloEp,costoEp)
  }
}

class Temporada {
  const property numero
  const episodios = []
  method costo() = episodios.average{e=>e.costo()}
  method agregarEpisodio(numeroEp,titulo,costo) {
    episodios.add(new Episodio(numero=numeroEp,titulo=titulo,costo=costo))
  }
}

class Episodio {
  const property numero
  const property titulo
  const property costo
}

class Documental inherits Contenido {
  override method costoBase() = costoBase + idra.canon()
}

object idra {
  var property canon = 0.5
}

class Plan {
  const property valorFijo = 5
  method costoMensual(unUsuario)
}

class PlanBasico inherits Plan {
  const property limiteContenidos
  override method costoMensual(unUsuario) {
    return valorFijo + self.contenidoExcedente(unUsuario)
  }
  method contenidoExcedente(unUsuario) = if(unUsuario.excedeContenido()) unUsuario.valorExcedente() else 0
}

class PlanPremium inherits Plan {
  override method costoMensual(unUsuario) = valorFijo
}

class PlanFamiliar inherits PlanBasico {
  override method costoMensual(unUsuario) = super(unUsuario) * 0.85
}

object planNulo inherits Plan {
  override method costoMensual(unUsuario) = 0
}

class Usuario {
  const property contenidoConsumido = []
  var plan = planNulo
  method cambiarDePlan(nuevoPlan) {plan=nuevoPlan}
  method excedeContenido() = contenidoConsumido.size() > plan.limiteContenidos()
  method valorExcedente() = contenidoConsumido.drop(plan.limiteContenidos()).sum({c=>c.costoBase()})
  method importeAPagar() = plan.costoMensual(self)
  method limpiarContenidos() {contenidoConsumido.clear()}
  method verContenido(unContenido) {contenidoConsumido.add(unContenido)}
}

object plataforma {
  const property usuarios = []
  method agregarListaDeUsuario(unaLista) {usuarios.addAll(unaLista)}
  method importeACobrar(unUsuario) = unUsuario.importeAPagar()
  method facturacionTotal() = usuarios.sum{u=>u.costoMensual()}
  method reiniciarPeriodo() {usuarios.forEach{u=>u.limpiarContenidos()}}
}