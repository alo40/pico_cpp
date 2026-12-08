# Eficiencia energética del sistema fotovoltaico — Winter_Project_2026

**Del 5 de septiembre al 8 de diciembre de 2026, el MPPT registró potencia fotovoltaica equivalente a 690.60 Wh (0.691 kWh) en 896.47 horas válidas.** En los 24 días con al menos 95 % de cobertura, el promedio fue **14.99 Wh/día**. Es energía eléctrica captada a la entrada del controlador; no es la energía solar incidente ni la energía útil recibida por la electrónica.

**Diagnóstico:** hay días con captación prácticamente nula y descarga sostenida, pero no hay evidencia de que los 15 A del Victron limiten este panel. Tampoco se puede atribuir la baja producción a una batería llena: no se registraron irradiancia, estado del seguidor ni estado de carga. Antes de ampliar el almacenamiento, conviene verificar por qué se interrumpe la captación y si la medición de batería representa toda la instalación.

## 1. Captación real y potencial teórico

| Pregunta | Resultado | Naturaleza del dato |
|---|---:|---|
| ¿Cuánto podría generar el panel? | **60 Wh por hora solar pico** en el plano del panel, antes de correcciones | Referencia calculada con los 60 W de placa; no es una tasa constante durante las horas de luz |
| ¿Cuánto captó el sistema? | **690.60 Wh**; máximo diario observado **86.86 Wh** el 10 de septiembre | Integración de la potencia registrada; el acumulado excluye huecos |
| ¿Cuánto llegó a la batería? | **500.31 Wh** de entrada y **781.74 Wh** de salida en la rama reportada | Cálculo a partir de voltaje y corriente; no equivale a energía química almacenada ni a consumo final |
| ¿Cuánto recibió la electrónica? | **No determinado** | No hay medición de salida del convertidor CC-CC ni inventario verificado de cargas conectadas |
| ¿Qué eficiencia tuvo la captación? | **16.64 % de referencia en STC** sobre el área exterior. **Eficiencia histórica: no determinada** | El primer porcentaje se calcula con datos de placa; el segundo requiere irradiación real |
| ¿Cuántos Wh y qué porcentaje se dejaron de captar? | **No determinados para el periodo** | Falta una referencia independiente de potencia disponible en los mismos intervalos. No determinado no significa cero |

### Tres magnitudes con denominadores distintos

1. **Energía solar incidente:** $E_{sol}=A H_{POA}$, con $A=1.016\times0.355=0.36068$ m² y $H_{POA}$ en Wh/m² sobre el plano del panel. La eficiencia sobre el área exterior en condiciones estándar (STC: 1 000 W/m² y celda a 25 °C) es $60/(1000\times0.36068)=16.64\,\%$. No es la eficiencia exclusiva de las celdas.
2. **Potencial eléctrico de referencia:** $E_{ref}=60\,\mathrm{W}\times HSP$, donde $HSP=H_{POA}/(1000\,\mathrm{W/m^2})$. Para obtener $E_{disp}$, el potencial **disponible** a la entrada del MPPT sin restricciones de demanda, se debe corregir por temperatura de celda, sombreado no uniforme y pérdidas hasta ese punto. No se debe descontar dos veces una sombra ya incluida en la irradiancia medida.
3. **Captación efectiva:** $E_{FV}=\int PPV\,dt$ (tiempo en horas). La eficiencia histórica de radiación a electricidad es $100E_{FV}/E_{sol}$; el **aprovechamiento del potencial eléctrico** es $100E_{FV}/E_{disp}$. Para todo el periodo se dividen las sumas sobre los mismos intervalos, no se promedian porcentajes diarios. El máximo registrado, **36 W**, equivale al **60 % de la potencia nominal**; no demuestra que se haya perdido el 40 % de la energía.

| Escenario de irradiación diaria, no histórico | Horas solares pico | Radiación en el área exterior | Electricidad de referencia del panel |
|---|---:|---:|---:|
| 0.5 kWh/m² | 0.5 h | 180.34 Wh | 30 Wh (0.030 kWh) |
| 1.0 kWh/m² | 1.0 h | 360.68 Wh | 60 Wh (0.060 kWh) |
| 2.0 kWh/m² | 2.0 h | 721.36 Wh | 120 Wh (0.120 kWh) |
| 3.0 kWh/m² | 3.0 h | 1 082.04 Wh | 180 Wh (0.180 kWh) |

Estos escenarios no son una climatología de Stuttgart. Por ejemplo, aplicar 1 HSP al 10 de septiembre daría 60 Wh de referencia frente a 86.86 Wh captados. La discrepancia mostraría que el supuesto no describe ese día; no demostraría una eficiencia superior al 100 %.

## 2. Resultados del histórico

Fuente: [`data/processed/vedirect_*.csv`](data/processed/), con el contrato de unidades de [`docs/PROJECT.md`](docs/PROJECT.md). Se usaron los 63 CSV, incluidas las sesiones separadas; los archivos crudos corresponden a la misma adquisición y no se sumaron. Las fichas de MHPOWOS, Victron y DCHOUSE proporcionadas con la solicitud se usan como referencia de diseño. Se excluyeron los ejemplos sintéticos de esas fichas.

**Cobertura:** hay registros en 55 de las 95 fechas del intervalo. Las 896.47 h equivalen al 39.3 % de las horas de esas 95 fechas completas. Se clasificaron 24 días como de cobertura alta (A) y 31 como parciales (P). Se usó la fecha local de la marca de tiempo de la Raspberry Pi, no el nombre del archivo; el 25 de octubre tuvo 25 horas por el cambio de horario. Un día ausente no se contabiliza como producción cero.

| Periodo observado | Días con datos / días A | Horas válidas | FV (Wh) | Entrada a batería (Wh) | Salida de batería (Wh) | FV promedio por día A (Wh/día) |
|---|---:|---:|---:|---:|---:|---:|
| Septiembre | 13 / 7 | 259.10 | 306.55 | 236.17 | 270.92 | 32.15 |
| Octubre | 19 / 9 | 318.28 | 348.95 | 245.69 | 368.46 | 14.78 |
| Noviembre | 16 / 7 | 249.88 | 15.42 | 4.19 | 80.38 | 0.22 |
| Diciembre, hasta el día 8 | 7 / 1 | 69.21 | 19.67 | 14.26 | 61.98 | 0.00 |
| **Acumulado observado** | **55 / 24** | **896.47** | **690.60** | **500.31** | **781.74** | **14.99** |

Los 24 días A sumaron **359.66 Wh FV**, **265.12 Wh de entrada** y **475.95 Wh de salida**: promedios de **14.99, 11.05 y 19.83 Wh/día**, respectivamente. Si se incluyen días parciales, los promedios son **12.56, 9.10 y 14.21 Wh por fecha con datos**. Ninguno representa el promedio de los 95 días calendario. Los totales se calcularon antes de redondear.

```text
Captación promedio en días de cobertura alta (Wh/día; █ ≈ 2 Wh/día)
Septiembre  ████████████████  32.15   (7 días)
Octubre     ███████▍          14.78   (9 días)
Noviembre   ▏                  0.22   (7 días)
Diciembre                      0.00   (1 día)
```

### Cómo se calcularon los Wh

- **Medido por el equipo:** `panel_w`, `panel_mv`, `battery_mv`, `battery_ma`. **Calculado:** $P_b=V_{mV}I_{mA}/10^6$ en W; signo positivo para carga. Se integraron por separado `panel_w`, $\max(P_b,0)$ y $\max(-P_b,0)$ con $E=\sum (P_i+P_{i+1})\Delta t_i/7200$ en Wh, con $\Delta t_i$ en segundos.
- Se agruparon sesiones por fecha local y se ordenaron por instante absoluto. De 3 254 732 filas interpretables se eliminaron 50 789 duplicados exactos, 65 filas con marcas de tiempo conflictivas y dos con valores fuera del filtro físico básico (voltaje de batería positivo, voltaje FV y potencia FV no negativos). Otras tres filas estaban mal formadas. Se integraron únicamente pares del mismo día con secuencia consecutiva y $0<\Delta t\le5$ s. No se interpoló sobre reinicios, fechas faltantes ni huecos largos.
- La resolución de `panel_w` es 1 W, no una garantía de exactitud. A baja potencia, 0 W reportados no excluyen generación subwatt. Los decimales en Wh permiten comparar integrales y no aumentan la precisión del sensor. No se cuenta con calibración independiente ni con los contadores de rendimiento del Victron en estos CSV.

## 3. Pérdidas y energía no captada

| Fenómeno | Evidencia y magnitud | Cómo distinguirlo |
|---|---|---|
| **Menor recurso solar** por nubes, orientación, sombra del balcón o nieve | Los siete días A de noviembre promediaron 0.22 Wh/día, frente a 32.15 en septiembre. Esto prueba menor captación en esas fechas, no su causa. | Comparar irradiación local real con cielo despejado en el mismo plano. Para estimar el efecto de la orientación, comparar dos planos bajo el mismo clima. Una batería mayor no recupera radiación que no incidió. |
| **Recorte por almacenamiento o baja demanda** | La DCHOUSE tiene $12.8\times6=76.8$ Wh nominales. Al 90 % de estado de carga (SoC) quedarían sólo **7.68 Wh** de espacio nominal; al 20 %, **61.44 Wh**. Son escenarios. No se midió el SoC ni la carga simultánea. | Buscar irradiancia alta, seguidor limitado, regulación por voltaje, batería con poca corriente de entrada y baja demanda. Confirmar con medición de corriente total; el voltaje LiFePO₄ por sí solo no indica batería llena. |
| **Límite de corriente o falta de arranque del MPPT** | Un límite **propuesto**, no verificado, de 3 A corresponde a 38.4–42.6 W en batería entre 12.8 y 14.2 V. Sin cargas y al 98 % pico, requeriría 39.2–43.5 W FV. El máximo observado fue 36 W y la corriente máxima de carga reportada, 2.59 A. No se observa saturación a 3 A en esa rama. | Leer el límite real, `MPPT`, `CS`, `ERR`, `OR` y la temperatura de batería. El arranque necesita aproximadamente $V_{bat}+5$ V y la operación, $V_{bat}+1$ V. A 14.2 V, el arranque requiere unos 19.2 V frente a 21.2 V de circuito abierto en STC; medir el margen real con poca luz. |
| **Pérdidas de conversión y conducción** | El **98 %** del Victron es un máximo de ficha. Como referencia, al 98 % convertir 60 Wh de entrada entregaría 58.8 Wh y disiparía 1.2 Wh. La eficiencia real a pocos watts, las pérdidas en cables, batería y CC-CC no están medidas. | Medir entrada y salida de cada etapa al mismo tiempo; para la batería comparar ciclos con SoC inicial y final equivalentes. No aplicar un 2 % fijo al histórico. |
| **Consumo auxiliar y carga útil** | A 12.8 V y 20 mA de ficha, el controlador consumiría **0.256 W**, **6.14 Wh/día** o **8 %** de la capacidad nominal por día. Es un consumo estimado, no una pérdida solar por recorte. Una carga útil de 1 W continua requeriría otros **26.67 Wh/día** del bus si el CC-CC rindiera 90 %. | Medir reposo, transmisión y adquisición; verificar si la Raspberry Pi, las cargas directas o los puertos USB están dentro de la frontera medida. No volver a restar el autoconsumo si ya está incluido en el balance medido. |

**El balance no permite identificar las pérdidas por resta.** La diferencia $690.60-500.31=190.29$ Wh entre FV y entrada a batería incluye posibles cargas alimentadas directamente, conversión y error de medición; no es energía desaprovechada. Tampoco deben sumarse los 781.74 Wh que salieron de batería a la generación FV. El saldo de la rama de batería fue **−281.43 Wh** en intervalos discontinuos: no es una variación de SoC entre septiembre y diciembre.

**Comprobación de consistencia:** el 16 y 17 de octubre se reportaron **127.99 Wh de descarga** con pico FV de **0 W** en ambas fechas. Una sola batería de 76.8 Wh nominales no explica ese resultado partiendo de llena y sin recarga. Verificar identidad y permanencia de la batería, recargas externas, huecos, significado de la corriente para el firmware instalado y escala de los sensores. El máximo de panel registrado, **25.56 V**, también supera los 21.2 V de circuito abierto de placa en STC; sin temperatura ni verificación instrumental no se debe atribuir la diferencia a una causa específica. Estas observaciones impiden tratar el histórico como una prueba de capacidad o de rendimiento de ciclo completo.

### Cómo cuantificar el desaprovechamiento

Medir irradiancia con celda de referencia o piranómetro coplanar y temperatura posterior del panel. Para reconstrucción histórica, usar irradiación horaria de **PVGIS**, **DWD** o reanálisis coincidente con las fechas: documentar coordenadas, huso horario, inclinación, azimut y obstáculos del balcón. Si se parte de radiación horizontal, transponer sus componentes directa y difusa al plano del panel. Una media mensual o un año meteorológico típico sirven para dimensionar, no para atribuir un recorte a una tarde concreta.

Sobre la misma máscara temporal que `panel_w`, estimar $P_{disp}\approx60(G_{POA}/1000)[1+\gamma_P(T_{celda}-25)]$, con correcciones documentadas hasta la entrada del MPPT. El fabricante no da $\gamma_P$: calibrar con intervalos de seguimiento activo y sin restricciones, o reportar escenarios bajo/base/alto y su dispersión. No inferir irradiancia de `panel_w` en intervalos limitados: ocultaría precisamente la energía que se busca estimar.

Para intervalos **con limitación confirmada**, $E_{recorte}=\sum\max(0,P_{disp}-P_{FV})\Delta t_h$; su porcentaje respecto a la energía disponible del periodo es $100E_{recorte}/\sum P_{disp}\Delta t_h$ sobre la cobertura común. Clasificar los intervalos por causa sin duplicarlos; reportar por separado residuos de modelo y causas indeterminadas. Una diferencia positiva por sí sola no prueba recorte.

## 4. Dimensionamiento y recomendaciones priorizadas

El MHPOWOS de **60 W**, 18 V y 3.33 A en su punto nominal utiliza el **27.3 %** de los 220 W FV nominales del Victron 75/15 para sistemas de 12 V. Incluso a 60 W y al rendimiento pico del controlador, la corriente teórica a 12.8 V sería **4.59 A**, lejos de los 15 A de hardware. El desbalance observado es temporal: hubo jornadas de más de 50 Wh y otras con descarga sin reposición solar apreciable. **El síntoma dominante en noviembre es la falta de generación captada; no está demostrado si el cuello de botella físico fue el recurso solar, la instalación o una inhibición de carga.**

| Prioridad | Acción | Criterio para decidir o verificar el impacto |
|---:|---|---|
| 1 | **Verificar instalación y medición** antes de comprar equipo. Confirmar modelos, fuente del registrador, conexiones de carga, configuración VictronConnect y corriente neta con una derivación de medición (*shunt*) en la batería. Registrar irradiancia, temperatura de batería, `CS`, `MPPT`, `ERR`, `OR`, `IL` y consumo después del CC-CC. | Explicar los 127.99 Wh de octubre y distinguir, en las horas con luz, baja irradiancia, equipo apagado y batería que no acepta carga. En invierno, verificar que el corte de carga por frío recibe temperatura real de batería; no anularlo para ganar producción. |
| 2 | **Recuperar captación en los días deficitarios.** Revisar sombras de barandal, inclinación, azimut, limpieza y margen de arranque. Comparar dos posiciones con referencia de irradiancia, misma carga y espacio de almacenamiento disponible. | Conservar el ajuste que aumente Wh/día bajo clima comparable. Si hay irradiancia adecuada y `PPV` sigue en cero, resolver la inhibición, conexión o falla antes de añadir panel. |
| 3 | **Ajustar consumo a la generación.** Medir el consumo base; programar transmisión, adquisición y otras cargas flexibles durante horas solares si se comprueba excedente. | Como escala, ahorrar **0.25 W** continuos en el bus libera **6 Wh/día**. Comparar Wh útiles entregados y horas de autonomía, no sólo el aumento de `PPV`. |
| 4 | **Redimensionar según la causa confirmada.** Más batería sólo si coinciden excedentes diurnos repetidos y déficit posterior; más generación si falta energía aun con batería receptiva y orientación optimizada. | Con 80 % de profundidad de descarga ilustrativa hay **61.44 Wh** disponibles antes del CC-CC. Dimensionar capacidad nominal como $E_{déficit}/DoD$ con el déficit ya referido a la batería e incluidas las pérdidas. Una carga continua de 1 W al 90 % más el auxiliar de ficha requiere **32.81 Wh/día**: unos **1.87 días** sin sol en ese escenario. |

**Conclusión técnica:** no hay fundamento para sustituir el MPPT por uno de mayor corriente ni para elevar el ajuste de carga basándose en este histórico. Los 3 A son una propuesta y los 6 A continuos de batería están pendientes de validación para la revisión instalada. La decisión con mayor valor es identificar cuándo había sol aprovechable y por qué no entró energía. Si hubo excedente con batería llena, conviene desplazar consumo y después valorar más capacidad; si faltó recurso incluso con la batería receptiva, la prioridad es mejorar la captación y reducir la demanda.

## Anexo: resultados por fecha

Horas y energías calculadas; pico FV medido. **A** = al menos 95 % de las horas del día civil; **P** = parcial. Sólo se listan fechas con muestras. `0.00` es un valor redondeado en la ventana observada; en particular, el 19 de octubre la ventana fue menor a 0.005 h. La descarga se muestra como magnitud positiva.

| Fecha (2026) | Horas válidas | FV (Wh) | Carga (Wh) | Descarga (Wh) | Pico FV (W) | Cobertura |
|---|---:|---:|---:|---:|---:|:---:|
| 09-05 | 6.57 | 0.55 | 0.00 | 17.73 | 3 | P |
| 09-06 | 23.98 | 51.51 | 41.69 | 23.27 | 27 | A |
| 09-07 | 23.95 | 6.35 | 5.58 | 19.23 | 30 | A |
| 09-08 | 23.99 | 0.01 | 0.00 | 30.37 | 1 | A |
| 09-09 | 24.00 | 0.00 | 0.00 | 16.04 | 0 | A |
| 09-10 | 23.98 | 86.86 | 78.05 | 20.29 | 30 | A |
| 09-11 | 23.97 | 66.17 | 43.38 | 39.87 | 33 | A |
| 09-12 | 14.16 | 31.53 | 23.14 | 24.27 | 27 | P |
| 09-26 | 12.61 | 19.58 | 9.74 | 24.46 | 17 | P |
| 09-27 | 23.98 | 14.13 | 9.04 | 22.80 | 14 | A |
| 09-28 | 22.01 | 7.57 | 2.88 | 32.06 | 12 | P |
| 09-29 | 15.07 | 5.37 | 5.48 | 0.34 | 9 | P |
| 09-30 | 20.85 | 16.92 | 17.18 | 0.17 | 14 | P |
| 10-01 | 23.95 | 1.09 | 1.43 | 0.22 | 1 | A |
| 10-02 | 23.96 | 17.87 | 17.51 | 0.19 | 16 | A |
| 10-03 | 23.96 | 3.67 | 4.26 | 0.04 | 4 | A |
| 10-04 | 23.96 | 3.29 | 3.39 | 7.97 | 5 | A |
| 10-05 | 11.37 | 5.36 | 3.58 | 5.20 | 12 | P |
| 10-06 | 10.74 | 54.71 | 38.08 | 2.27 | 15 | P |
| 10-14 | 13.03 | 65.60 | 52.38 | 17.30 | 36 | P |
| 10-15 | 23.96 | 51.43 | 40.55 | 52.66 | 28 | A |
| 10-16 | 24.00 | 0.00 | 0.00 | 71.19 | 0 | A |
| 10-17 | 21.72 | 0.00 | 0.00 | 56.80 | 0 | P |
| 10-19 | 0.00 | 0.01 | 0.01 | 0.00 | 2 | P |
| 10-23 | 2.77 | 0.75 | 0.44 | 1.14 | 2 | P |
| 10-24 | 15.45 | 33.28 | 22.52 | 12.15 | 13 | P |
| 10-25 | 24.42 | 12.98 | 2.06 | 45.66 | 8 | A |
| 10-26 | 16.38 | 51.83 | 39.74 | 9.30 | 16 | P |
| 10-27 | 9.07 | 4.36 | 2.45 | 8.77 | 9 | P |
| 10-29 | 1.60 | 0.00 | 0.00 | 2.75 | 0 | P |
| 10-30 | 23.96 | 14.37 | 5.10 | 36.72 | 13 | A |
| 10-31 | 23.97 | 28.34 | 12.19 | 38.12 | 13 | A |
| 11-01 | 6.68 | 0.00 | 0.00 | 7.98 | 0 | P |
| 11-09 | 13.58 | 0.00 | 0.00 | 2.61 | 1 | P |
| 11-10 | 23.99 | 0.00 | 0.00 | 3.17 | 0 | A |
| 11-11 | 23.98 | 0.00 | 0.00 | 4.39 | 0 | A |
| 11-12 | 23.97 | 0.00 | 0.00 | 3.99 | 1 | A |
| 11-13 | 23.98 | 0.51 | 0.37 | 3.20 | 1 | A |
| 11-14 | 23.98 | 0.84 | 0.37 | 3.19 | 2 | A |
| 11-15 | 23.96 | 0.16 | 0.10 | 3.22 | 1 | A |
| 11-16 | 23.98 | 0.06 | 0.05 | 2.98 | 1 | A |
| 11-17 | 19.12 | 0.00 | 0.00 | 10.50 | 1 | P |
| 11-18 | 5.38 | 0.17 | 0.01 | 0.82 | 2 | P |
| 11-19 | 0.01 | 0.00 | 0.00 | 0.00 | 0 | P |
| 11-25 | 1.29 | 0.00 | 0.00 | 0.11 | 0 | P |
| 11-28 | 14.81 | 8.54 | 2.82 | 11.83 | 6 | P |
| 11-29 | 20.48 | 5.15 | 0.47 | 22.37 | 3 | P |
| 11-30 | 0.70 | 0.00 | 0.00 | 0.00 | 0 | P |
| 12-01 | 1.46 | 0.00 | 0.00 | 0.00 | 0 | P |
| 12-02 | 3.62 | 0.00 | 0.00 | 0.68 | 0 | P |
| 12-03 | 4.31 | 0.00 | 0.00 | 1.90 | 1 | P |
| 12-04 | 3.99 | 0.02 | 0.00 | 1.34 | 1 | P |
| 12-06 | 12.58 | 19.62 | 14.26 | 10.24 | 15 | P |
| 12-07 | 23.97 | 0.00 | 0.00 | 27.14 | 0 | A |
| 12-08 | 19.27 | 0.04 | 0.00 | 20.68 | 1 | P |
