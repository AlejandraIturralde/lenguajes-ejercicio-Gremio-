<div align="center">

# ⚔️ Gremio lógico

### Personajes, inventarios y misiones en Prolog

Una base de conocimiento para consultar qué lleva cada aventurero, comparar personajes y determinar quién puede aceptar una misión.

**`Prolog` · `SWI-Prolog` · `Programación lógica`**

[Presentación](#presentación) · [Galería](#galería) · [Ejecución](#ejecución) · [Aprendizajes](#aprendizajes)

</div>

---

## Presentación

**Gremio lógico** es un ejercicio académico que modela un gremio de aventureros mediante hechos y reglas. Los hechos describen personajes, misiones, armas e inventarios. Las reglas permiten combinar esa información para responder consultas desde SWI-Prolog.

| Materia | Periodo | Estado |
|:---:|:---:|:---:|
| Lenguajes de Programación | 2026-2 | Completado |

| Funcionalidad | Qué permite consultar |
|---|---|
| **Personajes y misiones** | Nivel y vida de un personaje, dificultad y recompensa de una misión. |
| **Armas e inventarios** | Objetos de un personaje y características de su arma. |
| **Experiencia y vida** | Experiencia necesaria para subir de nivel, vida restante y cálculos acumulados. |
| **Comparación** | Si dos personajes tienen el mismo nivel o si un personaje cumple la regla de equilibrio. |
| **Requisitos** | Si un personaje cuenta con los objetos y el nivel requeridos para aceptar una misión. |
| **Equipo y reportes** | Combinar inventarios y generar un mensaje sobre una misión que el personaje puede aceptar. |

## Galería

<div align="center">

### Personajes, inventarios y misiones

Las consultas recuperan el nivel y la vida de un personaje, los objetos de su inventario y los datos de una misión.

<a href="screenshots/personajes-y-misiones.png">
  <img src="screenshots/personajes-y-misiones.png" alt="Hechos y consultas de personajes, inventarios y misiones en SWI-Prolog" width="820">
</a>

*Pulsa sobre una captura para verla en tamaño completo.*

</div>

### 🔎 Consultar hechos

<table>
  <tr>
    <th width="50%" align="center">Hechos y alternativas</th>
    <th width="50%" align="center">Características de un arma</th>
  </tr>
  <tr>
    <td align="center">
      <a href="screenshots/hechos-y-consultas.png">
        <img src="screenshots/hechos-y-consultas.png" alt="Ejercicio introductorio que muestra dos respuestas para una consulta" width="400">
      </a>
      <br><br>
      <sub>Ejercicio introductorio que recupera varias respuestas para una misma consulta.</sub>
    </td>
    <td align="center">
      <a href="screenshots/consulta-de-armas.png">
        <img src="screenshots/consulta-de-armas.png" alt="Consulta del nombre, daño y elemento de un arma" width="400">
      </a>
      <br><br>
      <sub>Consulta del nombre, el daño y el elemento de un arma.</sub>
    </td>
  </tr>
</table>

### 🧮 Aplicar reglas

<table>
  <tr>
    <th width="50%" align="center">Experiencia y vida</th>
    <th width="50%" align="center">Comparación de personajes</th>
  </tr>
  <tr>
    <td align="center">
      <a href="screenshots/experiencia-y-vida.png">
        <img src="screenshots/experiencia-y-vida.png" alt="Consultas que calculan experiencia y vida restante" width="400">
      </a>
      <br><br>
      <sub>Cálculo de experiencia para subir de nivel y de vida restante tras recibir daño.</sub>
    </td>
    <td align="center">
      <a href="screenshots/comparacion-personajes.png">
        <img src="screenshots/comparacion-personajes.png" alt="Consultas sobre personajes del mismo nivel y la regla de equilibrio" width="400">
      </a>
      <br><br>
      <sub>Comprobación de nivel compartido y de la condición de equilibrio.</sub>
    </td>
  </tr>
</table>

### 🎒 Preparar una misión

<table>
  <tr>
    <th width="50%" align="center">Verificar un objeto</th>
    <th width="50%" align="center">Combinar equipo y generar reportes</th>
  </tr>
  <tr>
    <td align="center">
      <a href="screenshots/consulta-de-inventario.png">
        <img src="screenshots/consulta-de-inventario.png" alt="Verificación de la presencia de una poción en distintos inventarios" width="400">
      </a>
      <br><br>
      <sub>Uso de member/2 para comprobar si un objeto está en el inventario.</sub>
    </td>
    <td align="center">
      <a href="screenshots/equipo-y-reporte.png">
        <img src="screenshots/equipo-y-reporte.png" alt="Consultas de fusión de inventarios y generación de un reporte de misión" width="400">
      </a>
      <br><br>
      <sub>Combinación de inventarios y generación de un mensaje con la misión y su recompensa.</sub>
    </td>
  </tr>
</table>

---

## Ejecución

Instala **SWI-Prolog**, abre una terminal y clona el repositorio.

```bash
git clone https://github.com/AlejandraIturralde/lenguajes-ejercicio-Gremio-.git
cd lenguajes-ejercicio-Gremio-
```

Desde la carpeta que contiene `gremio.pl`, carga el archivo con este comando:

```bash
swipl -s gremio.pl
```

Escribe las consultas en la consola de Prolog y termina cada una con un punto.

```prolog
% Consultar los objetos de Kael
inventario('Kael', Objetos).

% Obtener el nombre, la dificultad y la recompensa de la misión m2
mision(m2, Nombre, Dificultad, XP).

% Calcular la experiencia necesaria para subir desde el nivel 5
xp_para_subir(5, XP).

% Calcular la vida restante al recibir 35 puntos de daño
vida_restante(100, 35, Vida).

% Comprobar si Ale puede aceptar la misión m2
puede_aceptar('Ale', m2).

% Generar un mensaje sobre la misión
generar_reporte('Ale', m2, Mensaje).
```

Si una consulta tiene varias soluciones, pulsa `;` para pedir la siguiente. Para salir de SWI-Prolog, escribe `halt.`.

## Tecnologías

| Herramienta | Uso |
|---|---|
| **Prolog** | Definición de hechos, reglas y consultas. |
| **SWI-Prolog** | Carga del programa y ejecución de consultas. |
| **Visual Studio Code** | Edición del código y uso de la terminal. |
| **Git y GitHub** | Control de versiones y documentación del ejercicio. |

## Aprendizajes

- **Habilidades desarrolladas.** Aprendí a modelar un escenario mediante hechos y a utilizar variables en consultas para recuperar información.
- **Qué funcionó bien.** Separar las misiones de sus requisitos permitió reutilizar el inventario de cada personaje para comprobar qué misiones podía aceptar.
- **Qué se podría mejorar.** Agregaría pruebas para misiones con y sin requisitos y mejoraría el espaciado de los mensajes generados.
- **Conceptos aplicados.** Hechos, reglas, unificación, recursión, predicados sobre listas y búsqueda de soluciones.

## Métricas de progreso

| Indicador | Valor |
|---|---|
| Commits totales | 3 |
| Issues cerrados / PRs fusionados | 0/0|
| Cobertura de pruebas | 0/0 |
| Última actualización | 2026-09-15 |

## Equipo de trabajo

- [Alejandra Iturralde](https://github.com/AlejandraIturralde)

---

<div align="center">

**⚔️ Gremio lógico · Portafolio académico**

[Ver portafolio](https://alejandraiturralde.github.io/)

</div>
