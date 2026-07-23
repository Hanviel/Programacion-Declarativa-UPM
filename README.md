# Programación Declarativa: Lógica y Restricciones (UPM)

Este repositorio contiene las soluciones desarrolladas para las dos prácticas de la asignatura **Programación Declarativa: Lógica y Restricciones** impartida en la Universidad Politécnica de Madrid (UPM).

Las prácticas han sido desarrolladas en el lenguaje **Ciao Prolog**, abarcando desde la programación lógica pura hasta la manipulación de grafos y recursión avanzada en ISO-Prolog.

---

## 🛠️ Tecnologías y Entorno de Ejecución

* **Lenguaje:** Ciao Prolog / Ciao Language
* **Documentación y Test:** Generación de manuales mediante `lpdoc` y aserciones de prueba (`test`).
* **Entornos recomendados:**
  * Sitio oficial: [ciao-lang.org](https://ciao-lang.org/)
  * Playground online (para probar código en el navegador): [ciao-lang.org/playground](https://ciao-lang.org/playground)

---

## 📁 Estructura del Repositorio

```text
.
├── Practica1_LogicaPura/
│   └── code1.pl
└── Practica2_ISOProlog/
    └── code2.pl

```
---

## 📋 Contenido de las Prácticas

### 🔹 Práctica 1: Autómatas Celulares Reversibles (Programación Lógica Pura)
* **Directorio:** `Practica1_LogicaPura/`
* **Conceptos clave:** Programación lógica pura, aritmética de Peano, unificación, reversibilidad.
* **Descripción:** 
  Simulador del comportamiento y evolución de un autómata celular finito. Desarrollado exclusivamente con reglas y hechos dentro del paquete `pure` de Ciao (sin hacer uso de predicados predefinidos ni aritmética ISO):
  * `cells/3`: Computa un paso de evolución del autómata a partir de una configuración inicial y un conjunto de reglas.
  * `evol/3`: Genera la secuencia para $N$ pasos de evolución utilizando aritmética de Peano.
  * `ruleset/2` y `steps/2`: Algoritmo de búsqueda inversa para descubrir las reglas de evolución a partir de un estado dado.

### 🔹 Práctica 2: ISO-Prolog (Grafos y Sumaciones de Grado G)
* **Directorio:** `Practica2_ISOProlog/`
* **Conceptos clave:** Base de datos dinámica (`assert`/`retract`), teoría de grafos, evaluación aritmética (`is/2`), *backtracking*.
* **Descripción:** 
  Implementada en ISO-Prolog mediante el paquete `classic`, estructurada en dos módulos independientes:
  * **Búsqueda de Trípticos en Grafos:** Almacenamiento dinámico de grafos no dirigidos (`save_graph/1`) y algoritmo de detección de subárboles conexos donde a lo sumo un nodo supera el grado 2 (`triptych/0`).
  * **Sumaciones de Grado G:** Generación mediante *backtracking* de particiones de un número entero en potencias de grado $G$ (`pow_list/3`, `summ_g/3`) y cálculo optimizado del número de combinaciones válidas (`n_summ/3`).

---

## 🚀 Cómo Ejecutar el Código

### Opción 1: En línea (Sin instalación)
1. Abre el [Ciao Playground](https://ciao-lang.org/playground).
2. Copia el código de cualquiera de los archivos `code.pl`.
3. Pégalo en el editor del playground y ejecuta las consultas en la consola.

### Opción 2: Localmente
1. Descarga e instala Ciao Prolog desde [ciao-lang.org](https://ciao-lang.org/).
2. Inicia el entorno desde la consola dentro de la carpeta correspondiente:
   ```bash
   ciao
3. Carga el archivo `.pl` correspondiente:
   ```prolog
   ?- use_module('code1.pl'). % o code2.pl
