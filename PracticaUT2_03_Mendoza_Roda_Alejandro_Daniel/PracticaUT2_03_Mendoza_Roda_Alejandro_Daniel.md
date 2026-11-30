# Práctica 03 · El misterio de la Espada Omega

##  Informe Pericial de Investigación Forense · Caso 07-OMEGA

- **Estudiante / Analista:** Mendoza Roda Alejandro Daniel
- **Fecha de emisión:** [2026-11-15]
- **Caso:** Sustracción de la Espada Omega en ÁgoraCraft
- **Fuente de auditoría:** Tabla `EscapeRoomMinecraft` (Amazon DynamoDB, región `us-east-1`)

---

## 1. Misión 1 · Los sospechosos

**Contexto:** Los moderadores afirman que entre las 22:10 y las 22:20 hubo movimientos inusuales cerca del área noble. Averigua qué cuentas tuvieron actividad registrada en esa ventana temporal.

**Objetivo:** Identificar qué cuentas del servidor presentan eventos entre las 22:10:00 y las 22:20:00 y anotar sus alias.

1. **Preguntas a Resolver:**
   - ¿Cuántas cuentas presentan actividad en esa franja?
   - ¿Qué jugadores quedan descartados al no tener ningún evento en ese intervalo?
   - ¿Estar activo en esa ventana temporal implica culpabilidad? Razona la respuesta.

 El analisis realizado se basa en consultar individualmente cada cuenta en el horario especifico, desde P003 hasta P011:

 **P003:** este jugadoe estuvo activo y cerca del castillo a las `22:10:00 y 22:14:05`.
 | ip | nombre | evento | jugadorId | fechaHora | zona | objeto |
|----|--------|--------|-----------|-----------|------|--------|
| 203.0.113.23 | LunaByte | OBSERVAR_PUERTA | P003 | 2026-11-02T22:10:00 | Castillo | |
| 203.0.113.23 | LunaByte | EXTRAER_MINERAL | P003 | 2026-11-02T22:11:33 | Aldea | |
| 203.0.113.23 | LunaByte | ABRIR_COFRE | P003 | 2026-11-02T22:11:56 | Aldea | ESPADA_ACERO |
| 203.0.113.23 | LunaByte | COMPRAR_OBJETO | P003 | 2026-11-02T22:12:52 | Nether | ARCO |
| 203.0.113.23 | LunaByte | COMPRAR_OBJETO | P003 | 2026-11-02T22:13:31 | Mercado | ESPADA_ACERO |
| 203.0.113.23 | LunaByte | VISITAR_ZONA | P003 | 2026-11-02T22:13:49 | Montanas | |
| 203.0.113.23 | LunaByte | TIMEOUT_CONEXION | P003 | 2026-11-02T22:14:05 | Castillo | |
| 203.0.113.23 | LunaByte | FABRICAR_OBJETO | P003 | 2026-11-02T22:14:41 | Playa | PICO_HIERRO |
| 203.0.113.23 | LunaByte | COMER | P003 | 2026-11-02T22:15:41 | MinaAbandonada | |
| 203.0.113.23 | LunaByte | VISITAR_ZONA | P003 | 2026-11-02T22:17:03 | MinaAbandonada | |


**P004:** este jugadoe estuvo activo y cerca del castillo a las `22:10:46, 22:14:51 y 22:18:47`.
| nombre | evento | ip | jugadorId | objeto | fechaHora | zona |
|--------|--------|----|-----------|--------|-----------|------|
| NotchFan | ABRIR_COFRE | 203.0.113.24 | P004 | PICO_HIERRO | 2026-11-02T22:10:46 | Castillo |
| NotchFan | COMPRAR_OBJETO | 203.0.113.24 | P004 | ESMERALDA | 2026-11-02T22:12:15 | Montanas |
| NotchFan | VISITAR_ZONA | 203.0.113.24 | P004 | | 2026-11-02T22:13:42 | Spawn |
| NotchFan | ABRIR_COFRE | 203.0.113.24 | P004 | ESPADA_ACERO | 2026-11-02T22:14:51 | Castillo |
| NotchFan | EXTRAER_MINERAL | 203.0.113.24 | P004 | | 2026-11-02T22:15:46 | Montanas |
| NotchFan | EXTRAER_MINERAL | 203.0.113.24 | P004 | | 2026-11-02T22:16:47 | Aldea |
| NotchFan | ABRIR_COFRE | 203.0.113.24 | P004 | DIAMANTE | 2026-11-02T22:18:43 | Montanas |
| NotchFan | VISITAR_ZONA | 203.0.113.24 | P004 | | 2026-11-02T22:18:47 | Castillo |
| NotchFan | CAMBIAR_ZONA | 203.0.113.24 | P004 | | 2026-11-02T22:18:56 | Montanas |
| NotchFan | EXTRAER_MINERAL | 203.0.113.24 | P004 | | 2026-11-02T22:19:24 | Mercado |
| NotchFan | RECOGER_OBJETO | 203.0.113.24 | P004 | ARCO | 2026-11-02T22:19:47 | Playa |


**P005:** este jugadoe estuvo activo y cerca del castillo a las `22:10:45 y 22:11:10 `.
| nombre | ip | evento | jugadorId | objeto | fechaHora | zona |
|--------|----|--------|-----------|--------|-----------|------|
| RedstonePro | 203.0.113.25 | FABRICAR_OBJETO | P005 | MANZANA_DORADA | 2026-11-02T22:10:37 | Mercado |
| RedstonePro | 203.0.113.25 | ABRIR_COFRE | P005 | ESPADA_ACERO | 2026-11-02T22:10:45 | Castillo |
| RedstonePro | 203.0.113.25 | ABRIR_COFRE | P005 | DIAMANTE | 2026-11-02T22:11:10 | Castillo |
| RedstonePro | 203.0.113.25 | COMPRAR_OBJETO | P005 | ARCO | 2026-11-02T22:13:36 | Mercado |
| RedstonePro | 203.0.113.25 | RECONECTAR | P005 | | 2026-11-02T22:14:08 | Spawn |
| RedstonePro | 203.0.113.25 | RECOGER_OBJETO | P005 | MANZANA_DORADA | 2026-11-02T22:14:09 | BosqueOscuro |
| RedstonePro | 203.0.113.25 | CHATEAR | P005 | | 2026-11-02T22:14:59 | Montanas |
| RedstonePro | 203.0.113.25 | EXTRAER_MINERAL | P005 | | 2026-11-02T22:15:43 | MinaAbandonada |
| RedstonePro | 203.0.113.25 | EXTRAER_MINERAL | P005 | | 2026-11-02T22:16:13 | MinaAbandonada |
| RedstonePro | 203.0.113.25 | CAMBIAR_ZONA | P005 | | 2026-11-02T22:18:19 | Montanas |
| RedstonePro | 203.0.113.25 | CHATEAR | P005 | | 2026-11-02T22:18:46 | Playa |


**P006:** este al efectuar el quary en el horario especificado no tiene actividad, con lo cual se podría descartar de la lista de sospechoso.

**P007:** este jugadoe estuvo activo y cerca del castillo a las `22:16:10 ` y `camara del tesoro`.
| evento | ip | nombre | jugadorId | fechaHora | zona | objeto | destinatario |
|--------|----|--------|-----------|-----------|------|--------|--------------|
| INICIAR_SESION | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:12:02 | Spawn | | |
| ENTRAR_ZONA | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:14:10 | CamaraTesoro | | |
| ABRIR_COFRE | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:15:02 | CamaraTesoro | ESPADA_OMEGA | |
| RETIRAR_OBJETO | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:15:18 | CamaraTesoro | ESPADA_OMEGA | |
| SALIR_ZONA | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:16:10 | Castillo | | |
| TRANSFERIR_OBJETO | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:17:40 | BosqueOscuro | ESPADA_OMEGA | P009 |

**P009:** este jugadoe estuvo activo pero no estuvo ni cerca del castillo ni de la camara del tesoro, se puede descartar de la lista de sospechoso.
| nombre | ip | evento | jugadorId | fechaHora | zona | remitente | objeto |
|--------|----|--------|-----------|-----------|------|-----------|--------|
| ShadowPixel | 198.51.100.77 | INICIAR_SESION | P009 | 2026-11-02T22:12:45 | Spawn | | |
| ShadowPixel | 198.51.100.77 | RECIBIR_OBJETO | P009 | 2026-11-02T22:17:44 | BosqueOscuro | P007 | ESPADA_OMEGA |

**P010:** este al efectuar el quary en el horario especificado no tiene actividad, con lo cual se podría descartar de la lista de sospechoso.

*P011:** ste jugadoe estuvo activo y cerca del castillo
| nombre | evento | ip | jugadorId | objeto | fechaHora | zona | detalle |
|--------|--------|----|-----------|--------|-----------|------|---------|
| AdminSol | RECOGER_OBJETO | 203.0.113.31 | P011 | MANZANA_DORADA | 2026-11-02T22:12:08 | Mercado | |
| AdminSol | EXTRAER_MINERAL | 203.0.113.31 | P011 | | 2026-11-02T22:12:21 | Montanas | |
| AdminSol | INCIDENCIA_RED | 203.0.113.31 | P011 | | 2026-11-02T22:14:00 | Castillo | PICO_LATENCIA_SERVIDOR |
| AdminSol | EXTRAER_MINERAL | 203.0.113.31 | P011 | | 2026-11-02T22:17:28 | Mercado | |
| AdminSol | VISITAR_ZONA | 203.0.113.31 | P011 | | 2026-11-02T22:17:32 | Mercado | |
| AdminSol | COMER | 203.0.113.31 | P011 | | 2026-11-02T22:18:10 | Nether | |
| AdminSol | COMPRAR_OBJETO | 203.0.113.31 | P011 | ESPADA_ACERO | 2026-11-02T22:18:55 | Playa | |

**Conclusión:**las cuentas activas en el itervalo de tiempo entre las 22:10 y 22:20 son `P003, P004, P005, P007 Y P011`. Quedan descaratados de la lista de sospechosos `P006, P010 ` por no presentar activIdad en dicha franja horario y `P009 `estuvo activo pero no estuvo cerca del castillo ni de la camara del tesoro.
Contestando la ultima pregunta, que esten activos en la misma franja horrio no implica que sean culpables, si sospecho, y seran descartados dependiendo de los movimientos encontrados en dicha franja horaria.


## 2. Misión 2 · El castillo y la cámara

**Contexto:** El guardia de la puerta no recuerda quién cruzó el umbral. Necesitamos verificar qué jugadores estuvieron físicamente en Castillo o en CamaraTesoro.

**Objetivo:** Localizar todos los eventos registrados en las zonas Castillo y CamaraTesoro durante la franja relevante.

1. **Preguntas a Resolver:**
   - ¿Quiénes estuvieron en el castillo entre las 22:10 y las 22:20?
   - ¿Quién fue el único jugador que registró una entrada a la CamaraTesoro?
   - ¿Tu consulta en PartiQL se ejecutó como Query o como Scan? Explica por qué según el diseño de claves.


**Conclusión:** las cuentas activas en el itervalo de tiempo entre las 22:10 y 22:20 son `P003, P004, P005, P007 Y P011`
El unico jugador que estuvo cerca de la camara del tesoro en esa franja horario fue `P007 `.
Por ultimo la consulta en PartiQL lo ejecute como Query.


## 3. Misión 3 · Los minutos del lag

**Contexto:** El cómic y el expediente señalan que a las 22:14 hubo un fallo de conexión. ¿Existe evidencia técnica real de ese incidente o fue una coartada inventada?

**Objetivo:** Reconstruir segundo a segundo los eventos registrados entre las 22:14:00 y las 22:16:15.

1. **Preguntas a Resolver:**
   - ¿Qué registros técnicos confirman el fallo de conexión a las 22:14? ¿Quién sufrió una desconexión por timeout?
   - ¿Qué jugador aprovechó exactamente los segundos de confusión del lag para entrar en la Cámara del Tesoro?
   - ¿A qué segundo exacto se abrió el cofre y a qué segundo se retiró la Espada Omega?


**P003:**
| ip | evento | nombre | jugadorId | fechaHora | zona | objeto |
|----|--------|--------|-----------|-----------|------|--------|
| 203.0.113.23 | TIMEOUT_CONEXION | LunaByte | P003 | 2026-11-02T22:14:05 | Castillo | |
| 203.0.113.23 | FABRICAR_OBJETO | LunaByte | P003 | 2026-11-02T22:14:41 | Playa | PICO_HIERRO |
| 203.0.113.23 | COMER | LunaByte | P003 | 2026-11-02T22:15:41 | MinaAbandonada | |

**P004:**
| nombre | evento | ip | jugadorId | objeto | fechaHora | zona |
|--------|--------|----|-----------|--------|-----------|------|
| NotchFan | ABRIR_COFRE | 203.0.113.24 | P004 | ESPADA_ACERO | 2026-11-02T22:14:51 | Castillo |
| NotchFan | EXTRAER_MINERAL | 203.0.113.24 | P004 | | 2026-11-02T22:15:46 | Montanas |

**P005:**
| ip | nombre | evento | jugadorId | fechaHora | zona | objeto |
|----|--------|--------|-----------|-----------|------|--------|
| 203.0.113.25 | RedstonePro | RECONECTAR | P005 | 2026-11-02T22:14:08 | Spawn | |
| 203.0.113.25 | RedstonePro | RECOGER_OBJETO | P005 | 2026-11-02T22:14:09 | BosqueOscuro | MANZANA_DORADA |
| 203.0.113.25 | RedstonePro | CHATEAR | P005 | 2026-11-02T22:14:59 | Montanas | |
| 203.0.113.25 | RedstonePro | EXTRAER_MINERAL | P005 | 2026-11-02T22:15:43 | MinaAbandonada | |
| 203.0.113.25 | RedstonePro | EXTRAER_MINERAL | P005 | 2026-11-02T22:16:13 | MinaAbandonada | |

**P007**
| evento | ip | nombre | jugadorId | fechaHora | zona | objeto |
|--------|----|--------|-----------|-----------|------|--------|
| ENTRAR_ZONA | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:14:10 | CamaraTesoro | |
| ABRIR_COFRE | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:15:02 | CamaraTesoro | ESPADA_OMEGA |
| RETIRAR_OBJETO | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:15:18 | CamaraTesoro | ESPADA_OMEGA |
| SALIR_ZONA | 198.51.100.77 | CreeperKing | P007 | 2026-11-02T22:16:10 | Castillo | |

**P011**
| nombre | evento | ip | jugadorId | detalle | fechaHora | zona |
|--------|--------|----|-----------|---------|-----------|------|
| AdminSol | INCIDENCIA_RED | 203.0.113.31 | P011 | PICO_LATENCIA_SERVIDOR | 2026-11-02T22:14:00 | Castillo |

El registro técnico que indica y confirma fallo de conexión es la columna `evento `, y por las evidencias reveladas arriba el jugador que tuvo una desconexión es `P011 `. Con respecto a la ventana en la que un jugador entra a la camara del tesoro es el jugador `P007 `.
Y los segundos exctos en donde se abre el cofre es `22:15:02 ` y se retira el objeto `22:15:18`, por el mismo jugador `P007 `.

## 4. Misión 4 · El rastro de la Espada Omega

**Contexto:** La espada no desapareció por arte de magia: alguien debió sacarla del castillo, transportarla y depositarla en algún lugar del mapa.

**Objetivo:** Rastrear el ciclo de vida completo de la ESPADA_OMEGA utilizando el índice secundario global PorObjeto.

1. **Preguntas a Resolver:**
   - ¿Cuántos eventos en total hacen referencia a ESPADA_OMEGA?
   - ¿Quién la depositó inicialmente en el cofre y a qué hora?
   - ¿A quién se la transfirió el ladrón material y en qué zona se produjo el intercambio?
   - ¿Dónde fue ocultada finalmente la espada y por quién?

| nombre | evento | ip | jugadorId | objeto | fechaHora | zona | destinatario | remitente |
|--------|--------|----|-----------|--------|-----------|------|--------------|-----------|
| AdminSol | DEPOSITAR_OBJETO | 203.0.113.31 | P011 | ESPADA_OMEGA | 2026-11-02T22:09:00 | CamaraTesoro | | |
| CreeperKing | ABRIR_COFRE | 198.51.100.77 | P007 | ESPADA_OMEGA | 2026-11-02T22:15:02 | CamaraTesoro | | |
| CreeperKing | RETIRAR_OBJETO | 198.51.100.77 | P007 | ESPADA_OMEGA | 2026-11-02T22:15:18 | CamaraTesoro | | |
| CreeperKing | TRANSFERIR_OBJETO | 198.51.100.77 | P007 | ESPADA_OMEGA | 2026-11-02T22:17:40 | BosqueOscuro | P009 | |
| ShadowPixel | RECIBIR_OBJETO | 198.51.100.77 | P009 | ESPADA_OMEGA | 2026-11-02T22:17:44 | BosqueOscuro | | P007 |
| ShadowPixel | OCULTAR_OBJETO | 198.51.100.77 | P009 | ESPADA_OMEGA | 2026-11-02T22:20:10 | MinaAbandonada | | |
| AdminSol | DENUNCIAR_ROBO | 203.0.113.31 | P011 | ESPADA_OMEGA | 2026-11-02T22:25:00 | CamaraTesoro | | |

- La cantidad de eventos que hace referencia a ESPADA_OMEGA son 7.
- El jugador que deposito inicialmente la ESPADA_OMEGA es `P011 `a las `P22:09:00 `.
- El ladrón material transfirio la ESPADA_OMEGA al jugador `P009 ` en el `Bosque_Oscuro`.
- Finalmente la espada fue oculta por el jugador `P009 ` en la `Mina_Abandonada`.

## 5. Misión 5 · El engaño de la IP y la conspiración

**Contexto:** Una alerta de red señala que dos cuentas conectaron desde la misma IP (198.51.100.77). Alguien propone expulsar a ambas afirmando que pertenecen al mismo jugador. ¿Es una prueba concluyente?

**Objetivo:** Evaluar la relación entre P007 y P009, distinguiendo señales débiles de pruebas concluyentes de colaboración.

1. **Preguntas a Resolver:**
   - ¿Qué dos cuentas comparten la dirección IP 198.51.100.77?
   - Desde el punto de vista de redes, ¿por qué compartir una IP pública (ej. CGNAT, Wi-Fi compartida, VPN) no demuestra identidad única?
   - ¿Qué eventos dentro del juego prueban de forma irrefutable que ambas cuentas actuaron de forma coordinada?

- Como se observó en los datos anteriores las dos cuentas que comparten la IP: 198.51.100.77 son `P007 y P009 `.
- Porque una IP pública identifica el punto de salida a Internet, no a la persona ni al dispositivo. Con CGNAT, Wi-Fi compartida o VPN, muchos usuarios distintos salen a la vez con la misma IP, así que varias cuentas con la misma IP pueden ser personas diferentes.

Además, una misma persona puede cambiar de IP (datos móviles, otra red), por lo que la IP solo es un indicio, nunca una prueba de identidad única.

En nuestro caso, que CreeperKing y ShadowPixel compartan la IP 198.51.100.77 no demuestra que sean la misma persona; hay que apoyarse en otras evidencias (jugadorId, cuenta, comportamiento).

- 

| nombre | evento | ip | jugadorId | objeto | fechaHora | zona | destinatario | remitente |
|--------|--------|----|-----------|--------|-----------|------|--------------|-----------|
| ShadowPixel | RECIBIR_OBJETO | 198.51.100.77 | P009 | ESPADA_OMEGA | 2026-11-02T22:17:44 | BosqueOscuro | | P007 |
| ShadowPixel | OCULTAR_OBJETO | 198.51.100.77 | P009 | ESPADA_OMEGA | 2026-11-02T22:20:10 | MinaAbandonada | | |

Esta es la prueba irrefutable de que ambos estaban cooridnados. El jugador P009 recibe del jugador P007 la espada_omega. Ocultandola esta en la mina_abandonada.

## 6.Misión 6 · Caso cerrado y dictamen forense

**Contexto:** El Administrador de ÁgoraCraft exige el informe pericial definitivo para presentar ante el claustro de moderadores y cerrar el caso.

**Objetivo:** Redactar el informe de conclusiones separando hechos científicamente probados de hipótesis o limitaciones del sistema.

1. **Preguntas a Resolver:**
   - ¿Quién es el autor material del robo y en qué segundo exacto perpetró la sustracción?
   - ¿Quién actuó como cómplice y cuál fue su papel en la conspiración?
   - ¿Cuál es la última ubicación comprobada de la Espada Omega?
   - ¿Qué afirmaciones del expediente inicial quedaron desmentidas por los registros?

El autor material del Robo es `P007 ` a las `22:15:18 `:
| nombre | evento | ip | jugadorId | objeto | fechaHora | zona | destinatario | remitente |
|--------|--------|----|-----------|--------|-----------|------|--------------|-----------|
| CreeperKing | ABRIR_COFRE | 198.51.100.77 | P007 | ESPADA_OMEGA | 2026-11-02T22:15:02 | CamaraTesoro | | |
| CreeperKing | RETIRAR_OBJETO | 198.51.100.77 | P007 | ESPADA_OMEGA | 2026-11-02T22:15:18 | CamaraTesoro | | |
| CreeperKing | TRANSFERIR_OBJETO | 198.51.100.77 | P007 | ESPADA_OMEGA | 2026-11-02T22:17:40 | BosqueOscuro | P009 | |

El complice fue el jugador `P009` actuando como ocultador de la espada Omega:
| nombre | evento | ip | jugadorId | objeto | fechaHora | zona | destinatario | remitente |
|--------|--------|----|-----------|--------|-----------|------|--------------|-----------|
| ShadowPixel | RECIBIR_OBJETO | 198.51.100.77 | P009 | ESPADA_OMEGA | 2026-11-02T22:17:44 | BosqueOscuro | | P007 |
| ShadowPixel | OCULTAR_OBJETO | 198.51.100.77 | P009 | ESPADA_OMEGA | 2026-11-02T22:20:10 | MinaAbandonada | | |

La ultima ubicación de la ESPADA_OMEGA es en la mina_abandonada.
