# <span style="color: blue;">PRACTICA 01: ANÁLISIS DE UNA RED DE SENSORES DE CALIDAD DEL AIRE <spain>

## 1. COMPRENSÍON DEL PROBLEMA
## 1.1 ¿QUIEN UTILIZARA ESTOS DATOS?
####  

<div align="justify"> Los principales usuarios serán el ayuntamiento, los técnicos de medio ambiente, los responsables de movilidad y los servicios encargados de la salud pública. También podrán utilizar la información los responsables de mantenimiento de los sensores para detectar fallos y mejorar el funcionamiento de la red." </div>

## 1.2. ¿QUE DECISIONES SE PUEDEN TOMAR CON ELLOS?
####  

<div align="justify">  Los datos permiten detectar concentraciones elevadas de partículas PM2.5 y PM10, generar alertas sobre posibles episodios de contaminación y decidir dónde aplicar medidas de movilidad, como restricciones de tráfico o desvíos. También ayudan a identificar zonas con poca cobertura, planificar la instalación de nuevos sensores y estudiar la evolución de la calidad del aire a lo largo del tiempo. </div>

## 1.3. ¿DIDERENECIA ENTRE UNA ALERTA INMEDIATA Y UN INFORME HISTORICO?
#### 
<div align="justify"> Una alerta inmediata sirve para reaccionar rápidamente ante una posible situación de riesgo. Necesita datos recientes y un procesamiento rápido, por ejemplo, para avisar de un aumento importante de partículas contaminantes. En cambio, un informe histórico analiza los datos acumulados durante horas, días o meses. Permite identificar tendencias, comparar distritos, evaluar medidas de movilidad y planificar actuaciones a largo plazo. Para elaborarlo es importante revisar y corregir los problemas de calidad de los datos. </div>

## 2. ANÁISIS DE COBERTURA Y CALIDAD
## 2.1 IDENTIFICACIÓN DE DOS PROBLEMAS DE CALIDAD

#### Problema 1: Datos ausentes.

<div align="justify">Se han detectado 186 mediciones incompletas, algunas de ellas con el campo pm25 ausente. Esto impide conocer la concentración de PM2.5 en esos registros y puede dificultar el cálculo de promedios y la detección de episodios de contaminación. Si los datos ausentes se concentran en determinados momentos o zonas, el análisis podría ofrecer una imagen incompleta de la situación real.</div>

#### Problema 2: Valores extremos fuera del rango físico.

<div align="justify"> El dossier recoge 21 registros fuera de rango físico, como valores negativos de PM10. Estas mediciones no son válidas como concentraciones reales de partículas y podrían distorsionar los resultados estadísticos o generar alertas incorrectas. Por ello, deben revisarse antes de utilizarlas.</div>

<div align="justify"> Además, se han detectado 14 temperaturas registradas en Fahrenheit en lugar de grados Celsius, lo que puede provocar comparaciones erróneas si no se identifican y convierten correctamente las unidades.</div>

## 2.2 ¿QUE DISTRITO NECESITA MAYOR ATENCIÓN?

#### 
<div align="justify"> El distrito que necesita mayor atención es D6 Parque Natural, porque no dispone de ningún sensor, a pesar de tener una superficie de 30 km². Esta ausencia impide observar directamente la calidad del aire en esa zona y dificulta detectar posibles episodios de contaminación. También destaca D4 Sur Industrial, que cuenta con cinco sensores para 180.000 habitantes y una superficie de 18 km². Su densidad es de solo 2,8 sensores por cada 100.000 habitantes. Además, concentra mucha población, tráfico y actividad industrial, por lo que sería prioritario revisar si su cobertura permite detectar adecuadamente los episodios de contaminación. Como primera actuación, propondría instalar sensores en D6 y evaluar la necesidad de reforzar la red en D4. La prioridad concreta entre ambos debería tener en cuenta el riesgo ambiental, la población expuesta y los recursos disponibles.</div>

## 2.3 ANÁLISIS DE UNA ANOMLÍA

####
<div align="justify"> Elegiría los 21 registros con valores fuera del rango físico, como el caso de PM10 negativo Mi decisión sería marcar inicialmente estos registros como dudosos y excluirlos del cálculo de concentraciones válidas mientras se investigan. Un valor negativo de PM10 no representa una concentración física válida, pero eliminarlo sin dejar constancia podría hacer perder información útil para diagnosticar un fallo del sensor. Si se confirma que se trata de un error de medición o transmisión, se excluiría definitivamente de los análisis de concentraciones. No sustituiría el valor por cero, porque eso introduciría un dato inventado y podría reducir artificialmente la contaminación media calculada.</div>

## 3. COMPARACIÓN DE ARQUITECTURA

| Criterio | Batch | Streaming |
|---|---|---|
| Rapidez para generar alertas | Menor rapidez; procesa los datos por lotes y puede tardar minutos u horas. | Alta rapidez; procesa los eventos cuando llegan y permite alertas en segundos o pocos minutos. |
| Coste y complejidad | Generalmente menores y más sencillo de mantener. | Mayores, porque necesita gestionar eventos continuos, datos tardíos y ventanas temporales. |
| Informes históricos | Muy adecuado para analizar grandes cantidades de datos acumulados. | Adecuado, aunque puede requerir más complejidad para consolidar y revisar los resultados históricos. |
| Picos de datos | Puede acumular los datos y procesarlos posteriormente, aunque necesita capacidad suficiente para completar los lotes. | Debe gestionar las variaciones de entrada y disponer de recursos suficientes para procesar los eventos sin retrasos excesivos. |

#### ARQUITECTURA RECOMENDADA
####
<div align="justify">Para las alertas de contaminación utilizaría streaming, porque permite analizar las mediciones a medida que llegan y avisar con rapidez cuando se detecta una situación potencialmente peligrosa.</div>

<div align="justify">Para los informes históricos utilizaría batch, porque facilita procesar los registros acumulados, revisar anomalías, eliminar duplicados y calcular indicadores por distrito y periodo.</div>

<div align="justify">Una combinación de ambas arquitecturas sería la opción más adecuada: streaming para la respuesta rápida y batch para los análisis históricos y la planificación municipal.</div>

## 4. RECOMENDACIÓN PARA EL AYUNTAMIENTO

#### 4.1 RIESGO MÁS URGENTE

<div align="justify">El riesgo más urgente es la falta de cobertura en D6 Parque Natural, que no dispone de sensores, junto con la baja densidad de sensores en D4 Sur Industrial, una zona con elevada población, tráfico y actividad industrial. Esta situación puede impedir detectar episodios de contaminación en zonas relevantes.</div>

<div align="justify">A ello se añade la presencia de errores de calidad que podrían producir conclusiones incorrectas o alertas poco fiables.</div>


#### 4.2 ACTUACIÓN PROPUESTA

<div align="justify">Establecer un plan de mejora de la red que incluya la instalación de sensores en D6, la evaluación de la cobertura en D4 y la implantación de controles automáticos de calidad de los datos.</div>

<div align="justify">Estos controles deberían identificar mediciones ausentes, valores fuera de rango, duplicados, unidades incorrectas y lecturas congeladas. También se debería comprobar el inventario de sensores para investigar los siete registros de S025, que no aparece en el catálogo.</div>

<div align="justify">Para gestionar las alertas, utilizaría streaming y reservaría el procesamiento batch para generar informes históricos fiables.</div>

#### 4.3 RAZONES BASADAS EN DOSSIER

<div align="justify"> La recomendación se apoya en dos razones principales:</div>

<div align="justify"> Cobertura insuficiente: D6 tiene 30 km2 de superficie y ningún sensor, por lo que no se dispone de mediciones directas de la calidad del aire en ese distrito. Además, D4 presenta solo 2,8 sensores por cada 100.000 habitantes y concentra población, tráfico y actividad industrial.</div>

<div align="justify"> Problemas de calidad de los datos: se han detectado 186 mediciones incompletas, 21 registros fuera de rango físico, 32 duplicados y 14 temperaturas en Fahrenheit. Estos problemas pueden distorsionar los indicadores y afectar a la fiabilidad de las alertas y de los informes.</div>

#### 4.4 PROBLEMAS QUE SEGUIRIAN PENDIENTES

<div align="justify">Seguiría pendiente determinar si la distribución actual de los sensores representa adecuadamente las distintas zonas de cada distrito y si las mediciones son suficientemente fiables para caracterizar la exposición de la población. Instalar más sensores no garantiza por sí solo una cobertura adecuada: también habría que estudiar su ubicación, comprobar su funcionamiento y evaluar la continuidad de las mediciones durante periodos más largos.</div>

#### 4.5 MEDIDAS DE PRIVACIDAD

<div align="justify">Aplicaría el principio de minimización de datos. Las coordenadas precisas de las estaciones móviles solo deberían recogerse cuando sean necesarias para el objetivo del proyecto. Para los informes generales se utilizarían ubicaciones agregadas por zona o distrito, evitando publicar recorridos detallados que pudieran revelar hábitos, horarios o presencia continuada de personas. Además, se limitaría el acceso a los datos de ubicación, se establecerían plazos de conservación y se protegería la información mediante controles de acceso adecuados.</div>

## 5. CONCLUSIÓN

<div align="justify">La prueba demuestra que una red de sensores puede ayudar a mejorar la gestión de la calidad del aire, pero su utilidad depende tanto de la cobertura territorial como de la fiabilidad de las mediciones.</div>

<div align="justify">Los datos observados muestran una ausencia total de sensores en D6, una densidad reducida en D4 y varios problemas de calidad, como valores fuera de rango, datos ausentes y duplicados. A partir de estos hechos, recomiendo mejorar la cobertura, implantar controles de calidad y combinar streaming para las alertas con batch para los informes históricos.</div>

<div align="justify">Estas actuaciones permitirían disponer de información más fiable para tomar decisiones ambientales y de movilidad. No obstante, sería necesario continuar evaluando la representatividad de la red y mantener medidas de privacidad, especialmente cuando se registren coordenadas precisas.</div>


