/* Parte 1: Barbies 
Se requiere conocer el brillo de cada invitado. La barbie presidenta tiene brillo 100 de base y se le suman 5 
por cada año que fue presidenta, la barbie sirena tiene un brillo diferente y la barbie astronauta es 10 por cada 
misión espacial que haya cumplido. Una Barbie puede no tener profesión (en ese caso su brillo es 0), y podría 
cambiar de profesión. Alan es único, no hay otro como él, y su brillo es siempre 1. A la fiesta se pueden sumar 
invitados. 
Se tiene la siguiente solución en Wollok:

class Presidenta { 
    var aniosPresidenta = 0 
    method brillo() = 100 + 5 * aniosPresidenta 
} 
class Sirena { 
    var brillo = 60 
    method brillo() = brillo 
} 
class Astronauta { 
    var cantMisiones = 0 
    method brillo() = 10 * cantMisiones 
}   
object alan { 
    method brillo() = 1 
} 

class Barbie { 
    method brillo() = 0 
} 
class Fiesta { 
    const invitados = [] 
    method agregarInvitado(inv) { 
        invitados.add(inv) 
    } 
}

// Consola 
var ariel = new Sirena(brillo=80) 
var fiestita = new Fiesta() 
fiestita.agregarInvitado(ariel) 

    /* 1. Realizar 3 diagramas dinámicos: cómo se vería el estado luego de cada línea de la consola. 
    2. Responder Verdadero o Falso y justificar en todos los casos: 
    a. En esta solución pueden existir las barbies sin profesión. 
    b. Falta que la Presidenta, Sirena y Astronauta hereden de Barbie. 
    c. En esta solución hay clases abstractas. 
    d. Con esta solución es posible que una barbie cambie de profesión. (Si lo es, mostrar cómo, si 
    no lo es, justificar) 
    3. De acuerdo a las respuestas anteriores,  
    a. codificar en Wollok una solución que resuelva los problemas encontrados.  
    b. Incluir la nueva versión de la consola para agregar a ariel a la fiestita (si es que cambia). 
    c. Hacer el diagrama dinámico final nuevamente.

RTAS PUNTOS:
 2a - Verdadero, simplemente se puede hacer const barbie = new Barbie()
 2b - Falso, no haria falta ya que todas ya tienen definidas el mismo metodo que se necesita
 2c - Falso no hay ninguna clase abstracta porque no hay ninguna clase aparte que herede los atributos de una hipotetica clase abstracta
 2d - Falso, porque si generacemos una barbie sin profesion esta no tiene ningun metodo para que cambie de profesion, se podria generar un nuevo objeto con la clase de profesion que se quiera pero no seria el mismo objeto. Una solucion seria definirle un atributo profesion que pueda ser cambiado cuando se quiera con su correspondiente metodo

 3a y 3b */

object sinProfesion{
    method brillo() = 0
}

class Presidenta { 
    var aniosPresidenta = 0 
    method brillo() = 100 + 5 * aniosPresidenta 
} 
class Sirena { 
    var brillo = 60 
    method brillo() = brillo 
} 
class Astronauta { 
    var cantMisiones = 0 
    method brillo() = 10 * cantMisiones 
} 
object alan { 
    method brillo() = 1 
} 

class Barbie {
    var profesion = sinProfesion

    method brillo() = profesion.brillo()

    method cambiarProfesion(nuevaProfesion){
        profesion = nuevaProfesion
    }
} 
class Fiesta { 
    const invitados = [] 
    method agregarInvitado(inv) { 
        invitados.add(inv) 
    } 

// Consola 
var ariel = new Barbie(profesion = new Sirena()) 
var fiestita = new Fiesta() 
fiestita.agregarInvitado(ariel) 

} */

/* Parte 2: Las fiestas 

Se desea saber cuándo una fiesta es épica: esto ocurre cuando todos sus integrantes tienen más de 50 de 
brillo. Además, ahora sabemos que no cualquiera debe poder entrar a una fiesta. A las fiestas exclusivas sólo 
pueden entrar aquellos que tengan cierto brillo, a las fiestas con cupo sólo se puede ingresar si no se supera 
el cupo, y a las fiestas vip sólo pueden entrar invitados fashion. Los invitados fashion son todas las barbies 
con algo de brillo (mayor a 0). Alan no es fashion. 
Se tiene el siguiente código incompleto: 

class Fiesta { 
const invitados = [] 
    method agregarInvitado(inv) { 
        if (self.admite(inv)){ 
            invitados.add(inv) 
        } 
    }

    method esEpica(){ 
        var epica = true 
        invitados.forEach({inv => 
            if(inv.brillo() < 50) epica = false 
        }) 
        return epica 
    } 
} // sigue, está incompleto... 

    4. Responder Verdadero o Falso y justificar: 
        a. Debería lanzarse una excepción en el método agregarInvitado(inv). 
        b. El método esEpica() tiene problemas de declaratividad. 
        c. Se pueden agregar los requisitos para las distintas fiestas sin cambiar el código existente. 
    5. De acuerdo a las respuestas anteriores, codificar una solución en Wollok que resuelva todos los 
    problemas planteados, incluyendo los requisitos de admisión.

RESPUESTAS

 4a - Falso, el texto no dice explicitamente que se deba advertir cuando un invitado no es aceptado. Si llegara a pasar que un invitado no es aceptado simplemente no se agrega
 4b - Verdadero, seria mucho mas declarativo simplemente hacer un return invitados.all({inv => inv.brillo() > 50}), lo que describe mas facilmente que todos cumplan dicha condicion
 4c - Verdadero si heredamos a la class Fiesta y overrideamos el metodo admite(invitado) segun las condiciones de cada fiesta particular

 5:
*/

class Fiesta { 
    const invitados = [] 
    method agregarInvitado(inv) { 
        if (self.admite(inv)){ 
            invitados.add(inv) 
        } 
    }

    method esEpica(){ 
        return invitados.all({inv => inv.brillo() > 50})
    }

    method admite(inv) = true
}

class FiestaExclusiva inherits Fiesta{
    var brilloNecesario = 0

    override method admite(inv){
        return inv.brillo() >= brilloNecesario
    }
}

class FiestaConCupo inherits Fiesta{
    var cupo = 0
    override method admite(inv){
        return invitados.size() < cupo
    }
}

class FiestaVIP inherits Fiesta{

    override method admite(inv){
        return inv.esFashion()
    }

    //Suponiendo que class Barbie tiene el method esFashion() = self.brillo() > 0 y Alan el method esFashion() = false
}


/* 
Parte 3: Los grupos 
Los invitados pueden juntarse en grupos para ir juntos a una fiesta.  
● Los grupos cuentan en el cupo como 1 sola persona (o sea, en una fiesta por cupo, si el cupo es 3, 
tranquilamente admite a un grupo de 10 personas). 
● El brillo de un grupo es el doble de la suma del brillo de todos sus integrantes, ya que al juntarse se 
potencian. 
● Un grupo es fashion cuando hay más integrantes fashion que no fashion. 

    6. Responder justificando conceptualmente: en la solución del punto anterior, ¿es posible agregar este 
    nuevo requerimiento sin modificar el código existente?. 
    7. Codificarlo en Wollok. 
    8. Hacer un diagrama estático de las partes 2 y 3.

Respuestas

 6 - Si es posible, todo si utilizamos el polimorfimo, incluyendo en la deficion de Grupo los metodos (Como brillo(), esFashion(), etc) necesarios para que una Fiesta lo reconozca como un invitado mas

 7:

*/

class Grupo{

    const integrantes = []

    method brillo() = integrantes.sum({int => int.brillo()}) * 2

    method esFashion() {
        const intFashion = integrantes.filter({int => int.esFashion()})
        const intNoFashion = integrantes.filter({int => !(int.esFashion())})
        return intFashion.size() > intNoFashion.size()
    }
}