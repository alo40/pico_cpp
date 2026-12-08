# Photovoltaic Panel — Technical Documentation

## 1. Component Identification

| Parameter | Value |
|---|---|
| Component name | Photovoltaic Panel |
| Short name | PV |
| Manufacturer | MHPOWOS |
| Model | MH-SP-008 |
| Product | 60W Portable Solar Panel |
| Technology | Monocrystalline Silicon |
| Component type | Foldable photovoltaic generator |
| Nominal power | 60 W |
| Energy source | Solar radiation |
| Energy output | Direct current (DC) |
| Application | Off-grid photovoltaic power generation |
| Project | Winter_Project_2026 |
| Manufacturer website | https://www.mhpowos.com |
| Manufacturer contact | support@mhpowos.com |
| Warranty | 18 months |
| Documentation status | Manufacturer manual available |

## 2. Component Description

The photovoltaic panel converts solar radiation into
electrical energy through the photovoltaic effect.

The panel consists of monocrystalline silicon photovoltaic
cells integrated into a portable, foldable structure.

Its primary purpose within the Winter_Project_2026 is to
generate electrical energy for:

- Charging the LiFePO4 battery.
- Supplying the embedded electronic system.
- Supporting autonomous off-grid operation.
- Enabling the acquisition and analysis of solar energy data.

The photovoltaic panel is connected to a Victron SmartSolar
MPPT 75/15 solar charge controller.

The MPPT regulates the transfer of electrical energy from
the photovoltaic panel to the battery and connected loads.

The photovoltaic panel also provides USB-A and USB-C
outputs for directly supplying compatible electronic devices.

These USB interfaces are not part of the assumed primary
energy path of the project.

## 3. Electrical Specifications

### 3.1 Manufacturer Specifications

| Parameter | Symbol | Value | Unit |
|---|---|---:|---|
| Maximum rated power | Pmax | 60 | W |
| Voltage at maximum power | Vmp | 18 | V |
| Current at maximum power | Imp | 3.33 | A |
| Open-circuit voltage | Voc | 21.2 | V |
| Short-circuit current | Isc | 3.52 | A |
| Maximum DC output current | Idc,max | 5 | A |
| Cell technology | — | Monocrystalline Silicon | — |
| Number of cells | Ncell | TBD | — |
| Number of series-connected cells | Ns | TBD | — |
| Number of parallel-connected strings | Np | TBD | — |
| Maximum system voltage | Vsys,max | TBD | V |
| Maximum reverse current | Ireverse,max | TBD | A |
| Maximum series fuse rating | Ifuse,max | TBD | A |
| Cell efficiency | ηcell | TBD | % |
| Module efficiency | ηmodule | TBD | % |

All rated photovoltaic electrical parameters are specified
under Standard Test Conditions (STC).

The maximum DC output current of 5 A is an interface rating
reported by the manufacturer.

It shall not be interpreted as the rated photovoltaic
operating current, which is 3.33 A at the maximum power point.

### 3.2 Standard Test Conditions

| Parameter | Symbol | Value | Unit |
|---|---|---:|---|
| Solar irradiance | G_STC | 1000 | W/m² |
| Cell temperature | T_STC | 25 | °C |
| Air mass | AM | 1.5 | — |

The nominal output power of 60 W is determined under
these standardized conditions.

The actual output power depends on environmental and
electrical operating conditions.

The STC cell temperature is not equivalent to the
ambient air temperature.

### 3.3 Maximum Power Verification

Electrical power is calculated as:

$$
P = V \times I
$$

At the maximum power point:

$$
P_{MPP} = V_{mp} \times I_{mp}
$$

Therefore:

$$
P_{MPP} = 18 \times 3.33
$$

$$
P_{MPP} = 59.94 \text{ W}
$$

The calculated value is consistent with the manufacturer's
nominal power rating of 60 W.

The difference of 0.06 W results from rounding of the
published electrical parameters.

### 3.4 Open-Circuit Condition

The open-circuit condition occurs when the photovoltaic
panel is illuminated but no electrical load is connected.

Under Standard Test Conditions:

$$
V_{PV} = V_{oc} = 21.2 \text{ V}
$$

$$
I_{PV} = 0
$$

Therefore:

$$
P_{PV} = 0
$$

A photovoltaic panel can exhibit a relatively high voltage
without delivering useful electrical power.

Consequently, photovoltaic voltage alone is not sufficient
to determine available solar power.

### 3.5 Short-Circuit Condition

The short-circuit current specified by the manufacturer is:

$$
I_{sc} = 3.52 \text{ A}
$$

Under an ideal short-circuit condition:

$$
V_{PV} = 0
$$

Therefore:

$$
P_{PV} = 0
$$

The short-circuit current is a characterization parameter.

The photovoltaic panel shall not be intentionally
short-circuited during normal operation.

### 3.6 Fill Factor

The fill factor describes the relationship between the
maximum power point and the product of open-circuit
voltage and short-circuit current.

$$
FF = \frac{P_{max}}{V_{oc} \times I_{sc}}
$$

For the MH-SP-008:

$$
FF = \frac{60}{21.2 \times 3.52}
$$

$$
FF \approx 0.804
$$

| Parameter | Calculated value |
|---|---:|
| Fill factor | 0.804 |
| Fill factor percentage | 80.4% |

The fill factor is calculated from manufacturer ratings.

It is not equivalent to photovoltaic conversion efficiency.

### 3.7 Electrical Operating Point Ratios

$$
\frac{V_{mp}}{V_{oc}}
=
\frac{18}{21.2}
\approx 0.849
$$

$$
\frac{I_{mp}}{I_{sc}}
=
\frac{3.33}{3.52}
\approx 0.946
$$

| Parameter | Calculated value |
|---|---:|
| Vmp / Voc | 84.9% |
| Imp / Isc | 94.6% |
| Voc - Vmp | 3.2 V |
| Isc - Imp | 0.19 A |

## 4. Mechanical Specifications

### 4.1 Manufacturer Specifications

| Parameter | Value |
|---|---|
| Unfolded length | 1016 mm |
| Unfolded width | 355 mm |
| Unfolded thickness | 5 mm |
| Folded length | 248 mm |
| Folded width | 355 mm |
| Folded thickness | 25 mm |
| Weight | 2 kg |
| Mechanical construction | Foldable |
| Mounting accessories | Two carabiners |
| External housing material | TBD |
| Photovoltaic encapsulation material | TBD |
| Ingress protection rating | TBD |
| Maximum mechanical load | TBD |
| Maximum permissible wind load | TBD |
| Minimum bending radius | TBD |

### 4.2 External Surface Area

The unfolded external rectangular area is calculated as:

$$
A_{unfolded} = L \times W
$$

$$
A_{unfolded} = 1.016 \times 0.355
$$

$$
A_{unfolded} = 0.36068 \text{ m}^2
$$

Equivalent area:

$$
A_{unfolded} = 3606.8 \text{ cm}^2
$$

This area includes the external structure, folding regions,
inactive surfaces and any spacing between photovoltaic cells.

The actual active photovoltaic cell area is not documented.

### 4.3 Folded Surface Area

$$
A_{folded} = 0.248 \times 0.355
$$

$$
A_{folded} = 0.08804 \text{ m}^2
$$

### 4.4 Folded Envelope Volume

$$
V_{folded} = 0.248 \times 0.355 \times 0.025
$$

$$
V_{folded} = 0.002201 \text{ m}^3
$$

$$
V_{folded} = 2.201 \text{ L}
$$

This represents the external rectangular envelope,
not the actual material volume.

### 4.5 Specific Power

Specific power is the nominal power relative to the
component mass.

$$
P_{specific} = \frac{P_{nominal}}{m}
$$

$$
P_{specific} = \frac{60}{2}
$$

$$
P_{specific} = 30 \text{ W/kg}
$$

### 4.6 Areal Power Density

$$
P_{area} = \frac{P_{nominal}}{A_{unfolded}}
$$

$$
P_{area} = \frac{60}{0.36068}
$$

$$
P_{area} \approx 166.35 \text{ W/m}^2
$$

### 4.7 Summary of Calculated Mechanical Parameters

| Parameter | Value |
|---|---:|
| Unfolded external area | 0.36068 m² |
| Folded external area | 0.08804 m² |
| Folded envelope volume | 2.201 L |
| Specific power | 30 W/kg |
| Areal power density | 166.35 W/m² |

## 5. Photovoltaic Conversion Efficiency

Photovoltaic conversion efficiency describes the ratio
between generated electrical power and incident solar
radiation power.

$$
\eta_{PV} =
\frac{P_{electrical}}{P_{solar}}
$$

Incident solar power is calculated as:

$$
P_{solar} = G \times A
$$

Using the unfolded external panel area:

$$
P_{solar,STC} = 1000 \times 0.36068
$$

$$
P_{solar,STC} = 360.68 \text{ W}
$$

Therefore:

$$
\eta_{gross} =
\frac{60}{360.68}
$$

$$
\eta_{gross} \approx 0.16635
$$

$$
\eta_{gross} \approx 16.64\%
$$

| Parameter | Value |
|---|---:|
| Incident solar power at STC | 360.68 W |
| Nominal electrical output | 60 W |
| Calculated gross-area efficiency | 16.64% |
| Manufacturer-specified cell efficiency | TBD |
| Manufacturer-specified module efficiency | TBD |

The calculated efficiency uses the complete unfolded
external area of the portable solar panel.

It shall not be interpreted as the efficiency of the
individual monocrystalline silicon cells.

## 6. Environmental Specifications

### 6.1 Manufacturer Specifications

| Parameter | Minimum | Maximum | Unit |
|---|---:|---:|---|
| Operating temperature | -10 | 70 | °C |
| Storage temperature | TBD | TBD | °C |
| Operating humidity | TBD | TBD | % |
| Storage humidity | TBD | TBD | % |
| Operating altitude | TBD | TBD | m |
| Solar irradiance | TBD | TBD | W/m² |
| Wind speed | TBD | TBD | m/s |
| Snow load | TBD | TBD | Pa |

The manufacturer does not specify whether the operating
temperature limits refer to ambient temperature, cell
temperature or another measurement location.

### 6.2 Temperature Coefficients

| Parameter | Symbol | Value |
|---|---|---|
| Maximum power temperature coefficient | γPmax | TBD |
| Open-circuit voltage temperature coefficient | βVoc | TBD |
| Short-circuit current temperature coefficient | αIsc | TBD |
| Nominal operating cell temperature | NOCT | TBD |
| Nominal module operating temperature | NMOT | TBD |

The manufacturer manual does not provide these parameters.

Consequently, an accurate temperature-dependent
photovoltaic model cannot yet be parameterized.

### 6.3 Low-Temperature Operation

For conventional crystalline silicon photovoltaic cells,
lower cell temperatures generally increase open-circuit
voltage and can improve conversion efficiency.

However, winter operation may still produce significantly
less daily energy because of:

- Reduced solar irradiance.
- Shorter daylight duration.
- Lower solar elevation.
- Cloud coverage.
- Snow accumulation.
- Shading from surrounding buildings.
- Unfavorable panel orientation.

The specified minimum operating temperature of the
MH-SP-008 is -10 °C.

Operation below this temperature is outside the documented
manufacturer operating range.

### 6.4 High-Temperature Operation

Photovoltaic cell temperature can exceed ambient
temperature when exposed to direct sunlight.

Increasing cell temperature generally reduces the
maximum power and operating voltage of crystalline
silicon photovoltaic cells.

The manufacturer specifies a maximum operating
temperature of 70 °C.

The panel should be installed in a manner that avoids
unnecessary heat accumulation.

### 6.5 Water and Weather Protection

The available manufacturer manual does not specify:

- An IP protection rating.
- Permissible rain exposure.
- Water immersion resistance.
- Resistance to continuous outdoor exposure.
- Snow accumulation limits.
- Wind resistance.
- Long-term UV degradation.

The portable solar panel shall not be assumed to be
suitable for permanent outdoor installation without
additional manufacturer evidence.

The electrical output ports and cable connections require
appropriate protection against moisture and contamination.

## 7. Electrical Interfaces

### 7.1 Interface Overview

| Interface | Function | Direction |
|---|---|---|
| DC output | Photovoltaic electrical power | Output |
| USB-A | Regulated electrical power | Output |
| USB-C | Regulated electrical power | Output |
| Solar radiation | Incident radiant energy | Input |
| Thermal interface | Heat transfer | Bidirectional |
| Mechanical interface | Mounting and positioning | N/A |
| Digital communication | Not documented | N/A |

### 7.2 DC Output

| Parameter | Value |
|---|---|
| Nominal photovoltaic operating voltage | 18 V |
| Open-circuit voltage | 21.2 V |
| Nominal photovoltaic operating current | 3.33 A |
| Maximum specified DC output current | 5 A |
| Supplied cable interface | DC5521 |
| DC output regulation | TBD |
| Connector polarity | TBD |
| Reverse current protection | TBD |

The manufacturer includes a DC5521-based adapter cable.

The exact electrical relationship between the photovoltaic
cells and the external DC output is not documented.

It shall be verified that the DC output provides a suitable
photovoltaic characteristic for connection to an external
MPPT solar charge controller.

### 7.3 USB-A Output

| Parameter | Value |
|---|---|
| Supported output voltages | 5 V / 9 V / 12 V |
| Maximum specified current | 3.4 A |
| Communication protocol | TBD |
| Maximum simultaneous output power | TBD |

The manual does not provide the maximum current associated
with each individual USB-A voltage level.

The maximum specified current shall therefore not be
assumed to apply simultaneously to all voltage levels.

### 7.4 USB-C Output

| Parameter | Value |
|---|---|
| Supported output voltages | 5 V / 9 V / 12 V / 15 V |
| Maximum specified current | 3 A |
| USB Power Delivery support | Not explicitly confirmed |
| Maximum simultaneous output power | TBD |

The theoretical voltage-current product at 15 V and 3 A is:

$$
P = 15 \times 3 = 45 \text{ W}
$$

However, the manufacturer does not explicitly confirm
that 15 V and 3 A are available simultaneously.

Consequently, 45 W shall not be treated as a verified
USB-C output power rating.

### 7.5 Simultaneous Output Operation

The following information is not available:

- Total combined USB and DC output power.
- Power distribution between outputs.
- USB-A and USB-C output priority.
- Behavior during simultaneous DC and USB operation.
- Internal converter efficiency.
- USB converter standby consumption.
- Internal power management architecture.

For the project, exclusive use of the DC output is assumed
until simultaneous operation has been characterized.

### 7.6 Included DC Adapters

The manufacturer manual lists the following interfaces
in the supplied adapter cable assembly:

| Connector | Nominal designation |
|---|---|
| DC5521 | 5.5 × 2.1 mm |
| DC8020 | 8.0 × 2.0 mm |
| DC7909 | 7.9 × 0.9 mm |
| DC35135 | 3.5 × 1.35 mm |
| XT60 | XT60 power connector |

The connector dimensions are conventional interpretations
of the listed designations.

The actual connector dimensions, polarity and current
ratings shall be verified before installation.

### 7.7 Package Contents

| Item | Quantity |
|---|---:|
| MH-SP-008 photovoltaic panel | 1 |
| User manual | 1 |
| Carabiner | 2 |
| DC adapter cable assembly | 1 |
| USB-C cable with USB-C / Lightning connection | 1 |

## 8. System Architecture

### 8.1 Associated Components

| Component | Product |
|---|---|
| Photovoltaic source | MHPOWOS MH-SP-008 |
| Solar charge controller | Victron SmartSolar MPPT 75/15 |
| Battery | DCHOUSE 12.8 V 6 Ah LiFePO4 |
| Battery nominal energy | 76.8 Wh |
| Voltage conversion | DC-DC converter |
| Embedded controller | Raspberry Pi Pico |
| Wireless embedded module | ESP32-C3-MINI-1, where applicable |
| Data acquisition | Raspberry Pi |
| Communication protocol | VE.Direct |
| Data analysis | Python / Jupyter |

### 8.2 Functional Architecture

```mermaid
flowchart TD
    Sun["Solar Radiation"]
    PV["MHPOWOS MH-SP-008"]
    MPPT["Victron SmartSolar MPPT 75/15"]
    Battery["LiFePO4 Battery"]
    Converter["DC-DC Converter"]
    MCU["Embedded Electronics"]
    Monitor["Data Acquisition"]
    USB["Optional USB Loads"]

    Sun -->|Radiant energy| PV
    PV -->|DC electrical energy| MPPT
    MPPT <-->|Charge and discharge| Battery
    MPPT -->|LOAD output| Converter
    Converter --> MCU
    MPPT -.->|VE.Direct| Monitor
    PV -.->|Optional USB output| USB
```

The architecture assumes that the DC-DC converter is
connected to the protected MPPT load output.

The actual installed wiring topology shall be verified.

### 8.3 Energy Transformation Chain

```mermaid
flowchart LR
    Radiation["Solar Radiation"]
    Electrical["PV Electrical Energy"]
    Regulated["Regulated DC Energy"]
    Stored["Battery Chemical Energy"]
    Load["Load Electrical Energy"]

    Radiation --> Electrical
    Electrical --> Regulated
    Regulated --> Stored
    Stored --> Load
    Regulated --> Load
```

Energy losses occur during:

- Photovoltaic conversion.
- Internal panel power conversion, if present.
- Electrical transmission through cables.
- MPPT conversion.
- Battery charging.
- Battery discharging.
- DC-DC voltage conversion.

### 8.4 Functional Responsibilities

The photovoltaic panel is responsible for:

- Receiving incident solar radiation.
- Converting solar radiation into DC electrical energy.
- Providing electrical energy through its output interfaces.

The MPPT is responsible for:

- Determining a suitable photovoltaic operating point.
- Converting photovoltaic voltage to battery charging voltage.
- Regulating battery charging current.
- Managing the battery charging algorithm.
- Providing photovoltaic monitoring information.

The battery is responsible for:

- Storing electrical energy.
- Providing energy when photovoltaic generation is insufficient.

The data acquisition system is responsible for:

- Collecting photovoltaic measurements.
- Validating received data.
- Calculating derived photovoltaic parameters.
- Storing historical data.
- Supporting system performance analysis.

## 9. Photovoltaic Electrical Characteristics

### 9.1 Current-Voltage Characteristic

The photovoltaic current-voltage characteristic describes
the relationship between panel voltage and panel current.

The manufacturer provides three characteristic points:

| Operating point | Voltage | Current | Power |
|---|---:|---:|---:|
| Short circuit | 0 V | 3.52 A | 0 W |
| Maximum power point | 18 V | 3.33 A | 59.94 W |
| Open circuit | 21.2 V | 0 A | 0 W |

Conceptual representation:

```text
Current [A]

3.52 | *----------------------.
     |                         \
3.33 |                          * MPP
     |                           \
     |                            \
     |                             \
     |                              \
0.00 +-------------------------------*---- Voltage [V]
     0                              21.2
                                18.0
```

The diagram is illustrative.

The manufacturer does not provide a complete measured
current-voltage characteristic curve.

### 9.2 Power-Voltage Characteristic

Electrical power is calculated from:

$$
P(V) = V \times I(V)
$$

Conceptual representation:

```text
Power [W]

60 |                         *
   |                       /   \
   |                     /      \
   |                   /         \
   |                 /            \
   |               /               \
   |             /                  \
 0 +------------+--------------------*---- Voltage [V]
   0                         18.0   21.2
```

The maximum power point is the operating point at which
the voltage-current product reaches its maximum value.

The actual shape of the curve depends on:

- Solar irradiance.
- Cell temperature.
- Partial shading.
- Cell mismatch.
- Internal electrical resistance.
- Internal bypass diode configuration.

### 9.3 Maximum Power Point Condition

At a differentiable local maximum:

$$
\frac{dP}{dV} = 0
$$

Since:

$$
P = V I
$$

Then:

$$
\frac{dP}{dV}
=
I + V\frac{dI}{dV}
$$

At the maximum power point:

$$
I + V\frac{dI}{dV} = 0
$$

Therefore:

$$
\frac{dI}{dV} = -\frac{I}{V}
$$

This relationship is relevant to incremental conductance
MPPT algorithms.

It does not establish which specific algorithm is
implemented in the Victron firmware.

### 9.4 Equivalent Operating Resistance

The equivalent static resistance at the maximum power
point is:

$$
R_{MPP} = \frac{V_{mp}}{I_{mp}}
$$

$$
R_{MPP} = \frac{18}{3.33}
$$

$$
R_{MPP} \approx 5.41 \Omega
$$

This value represents the voltage-current ratio at the
nominal maximum power point.

It is not the internal series resistance of the
photovoltaic cells.

## 10. Photovoltaic Mathematical Model

### 10.1 Single-Diode Equivalent Circuit

A conventional photovoltaic cell can be represented
using a single-diode equivalent circuit.

```text
              Rs
       +-----/\/\/-----+---- PV+
       |               |
       |               |
      Iph       D      Rsh
       |        |       |
       +--------+-------+---- PV-
```

The equivalent circuit contains:

- Photogenerated current source.
- Semiconductor diode.
- Series resistance.
- Shunt resistance.

This is a generic engineering model, not a verified
internal schematic of the MH-SP-008.

### 10.2 Single-Diode Equation

A common module-level representation is:

$$
I =
I_{ph}
-
I_0
\left[
\exp
\left(
\frac{V + IR_s}{nN_sV_T}
\right)
-1
\right]
-
\frac{V + IR_s}{R_{sh}}
$$

Where:

| Symbol | Description | Unit |
|---|---|---|
| I | Photovoltaic output current | A |
| V | Photovoltaic output voltage | V |
| Iph | Photogenerated current | A |
| I0 | Diode reverse saturation current | A |
| Rs | Equivalent series resistance | Ω |
| Rsh | Equivalent shunt resistance | Ω |
| n | Diode ideality factor | — |
| Ns | Number of series-connected cells | — |
| VT | Thermal voltage of one cell | V |

Thermal voltage:

$$
V_T = \frac{k_B T}{q}
$$

Where:

- k_B: Boltzmann constant.
- T: Absolute cell temperature.
- q: Elementary electric charge.

### 10.3 Model Parameters

| Parameter | Value | Status |
|---|---|---|
| Pmax | 60 W | Manufacturer specified |
| Vmp | 18 V | Manufacturer specified |
| Imp | 3.33 A | Manufacturer specified |
| Voc | 21.2 V | Manufacturer specified |
| Isc | 3.52 A | Manufacturer specified |
| Iph | TBD | Requires identification |
| I0 | TBD | Requires identification |
| Rs | TBD | Requires identification |
| Rsh | TBD | Requires identification |
| n | TBD | Requires identification |
| Ns | TBD | Not documented |
| Temperature coefficients | TBD | Not documented |

The available specifications are insufficient to uniquely
identify all single-diode model parameters without
additional assumptions or measurements.

The model shall not be considered validated until its
parameters have been identified and compared against
measured photovoltaic characteristics.

### 10.4 Simplified Irradiance-Based Model

For preliminary system simulations, photovoltaic maximum
power may be approximated as proportional to irradiance.

$$
P_{PV}(G)
\approx
P_{STC}
\frac{G}{G_{STC}}
$$

For this panel:

$$
P_{PV}(G)
\approx
60\frac{G}{1000}
$$

This simplified model assumes:

- Constant cell temperature.
- Uniform illumination.
- Operation at the maximum power point.
- No partial shading.
- No additional electrical losses.
- No charging or load limitations.

### 10.5 Irradiance-Based Power Estimation

| Solar irradiance | Estimated maximum power |
|---:|---:|
| 0 W/m² | 0 W |
| 50 W/m² | 3 W |
| 100 W/m² | 6 W |
| 200 W/m² | 12 W |
| 300 W/m² | 18 W |
| 400 W/m² | 24 W |
| 500 W/m² | 30 W |
| 600 W/m² | 36 W |
| 700 W/m² | 42 W |
| 800 W/m² | 48 W |
| 900 W/m² | 54 W |
| 1000 W/m² | 60 W |

These values are calculated estimates.

They are not manufacturer-measured performance data.

At low irradiance, the linear approximation may become
less accurate.

### 10.6 Temperature-Dependent Power Model

A more detailed approximation is:

$$
P_{PV}(G,T)
=
P_{STC}
\frac{G}{G_{STC}}
\left[
1+\gamma_P(T-T_{STC})
\right]
$$

Where:

- G: Irradiance incident on the panel.
- T: Photovoltaic cell temperature.
- γP: Maximum power temperature coefficient in 1/°C.
- T_STC: Reference cell temperature of 25 °C.

The manufacturer-specific temperature coefficient is
currently unavailable.

Consequently, this model cannot yet be evaluated
quantitatively without introducing an assumed coefficient.

### 10.7 Temperature-Dependent Open-Circuit Voltage

If the absolute temperature coefficient is available:

$$
V_{oc}(T)
\approx
V_{oc,STC}
+
\beta_{Voc}(T-T_{STC})
$$

Where βVoc is expressed in V/°C.

For conventional crystalline silicon photovoltaic cells,
βVoc is generally negative.

Therefore, the open-circuit voltage generally increases
when the cell temperature decreases.

This effect is relevant when evaluating the maximum
permissible MPPT input voltage.

## 11. Solar Radiation and Panel Orientation

### 11.1 Solar Radiation Components

Solar radiation incident on the photovoltaic panel
may contain:

- Direct beam radiation.
- Diffuse sky radiation.
- Ground-reflected radiation.

The total irradiance incident on the plane of the panel
is referred to as plane-of-array irradiance.

$$
G_{POA}
=
G_{beam,POA}
+
G_{diffuse,POA}
+
G_{reflected,POA}
$$

### 11.2 Angle of Incidence

The angle of incidence is defined as the angle between:

- The direction toward the sun.
- The normal vector of the photovoltaic surface.

For direct solar radiation:

$$
G_{beam,POA}
=
DNI \times \max(0,\cos\theta)
$$

Where:

- DNI: Direct normal irradiance.
- θ: Solar incidence angle.

Maximum direct radiation is received when:

$$
\theta = 0^\circ
$$

This corresponds to sunlight striking the photovoltaic
surface at a 90-degree angle.

The manufacturer recommends this orientation.

### 11.3 Orientation Losses

Assuming direct radiation only and an available
maximum power of 60 W at normal incidence:

| Incidence angle | Cosine factor | Estimated power |
|---:|---:|---:|
| 0° | 1.000 | 60.0 W |
| 15° | 0.966 | 58.0 W |
| 30° | 0.866 | 52.0 W |
| 45° | 0.707 | 42.4 W |
| 60° | 0.500 | 30.0 W |
| 75° | 0.259 | 15.5 W |
| 90° | 0.000 | 0.0 W |

These values describe an idealized geometric relationship.

Diffuse radiation, reflection losses and temperature
effects are not included.

### 11.4 Solar Position Model

The solar incidence angle can be calculated from:

$$
\cos\theta
=
\cos\theta_z\cos\beta
+
\sin\theta_z\sin\beta
\cos(\gamma_s-\gamma_p)
$$

Where:

| Symbol | Description |
|---|---|
| θ | Solar incidence angle |
| θz | Solar zenith angle |
| β | Panel inclination from horizontal |
| γs | Solar azimuth |
| γp | Panel azimuth |

Solar azimuth and panel azimuth shall use the same
coordinate convention.

This model can support photovoltaic performance
analysis based on time, location and panel orientation.

### 11.5 Winter Operation in Stuttgart

The project installation is intended for a balcony
in Stuttgart, Germany.

Relevant winter operating conditions include:

- Low solar elevation.
- Short daylight periods.
- Potential shading from adjacent buildings.
- Reduced direct solar irradiance.
- Cloud coverage.
- Low ambient temperatures.
- Possible frost and snow.

A more vertical panel orientation may improve direct
solar radiation capture during winter.

However, the optimal orientation depends on:

- Balcony orientation.
- Available mounting positions.
- Surrounding buildings.
- Seasonal solar trajectory.
- Shading throughout the day.
- Mechanical installation constraints.

The actual balcony azimuth, inclination and shading
profile have not yet been established in this document.

## 12. Partial Shading

### 12.1 Description

Partial shading occurs when only a portion of the
photovoltaic surface receives direct solar radiation.

Potential causes include:

- Balcony railings.
- Building structures.
- Trees.
- Neighboring buildings.
- Snow.
- Dirt.
- Objects placed on the panel.
- Uneven illumination of folded sections.

### 12.2 Electrical Effects

Partial shading may cause:

- Reduced photovoltaic current.
- Reduced output power.
- Multiple local maximum power points.
- Electrical mismatch between cells.
- Increased local thermal stress.
- Reduced energy harvesting efficiency.

The magnitude of these effects depends on the internal
cell interconnection and bypass diode architecture.

### 12.3 Bypass Diodes

| Parameter | Status |
|---|---|
| Bypass diode presence | TBD |
| Number of bypass diodes | TBD |
| Protected cell groups | TBD |
| Bypass diode forward voltage | TBD |
| Maximum diode current | TBD |

The manufacturer manual does not describe the internal
bypass diode configuration.

Therefore, the output power under partial shading
cannot be accurately predicted from the available
documentation alone.

### 12.4 MPPT Behavior Under Partial Shading

The Victron SmartSolar manual describes a tracking
algorithm intended to identify the optimum maximum
power point when multiple local maxima exist.

This functionality is relevant for the balcony
installation because partial shading may occur
throughout the day.

The internal algorithm and its detailed tracking
performance are not disclosed in the available manual.

## 13. MPPT Compatibility

### 13.1 MPPT Specifications

| Parameter | Value |
|---|---|
| Manufacturer | Victron Energy |
| Model | SmartSolar MPPT 75/15 |
| Maximum PV input voltage | 75 V |
| Maximum PV short-circuit current | 15 A |
| Nominal PV power for 12 V system | 220 W |
| Nominal PV power for 24 V system | 440 W |
| Maximum battery charging current | 15 A |
| Peak conversion efficiency | 98% |
| Battery system voltage | 12 V / 24 V |
| Communication | VE.Direct / Bluetooth |

### 13.2 Electrical Compatibility Analysis

| Parameter | PV rating | MPPT rating | Assessment |
|---|---:|---:|---|
| Open-circuit voltage | 21.2 V | 75 V max | Compatible at STC |
| Short-circuit current | 3.52 A | 15 A max | Compatible at STC |
| Nominal power | 60 W | 220 W nominal | Compatible |
| Nominal operating voltage | 18 V | Battery-dependent | Requires operating-point assessment |
| Cold-weather open-circuit voltage | TBD | 75 V max | Requires verification |
| DC output topology | TBD | PV input | Requires verification |

The nominal photovoltaic voltage, current and power
are within the MPPT ratings.

Final integration also requires confirmation of the
actual DC output characteristics and worst-case
environmental conditions.

### 13.3 Voltage Margin

$$
V_{margin} =
V_{MPPT,max} - V_{oc}
$$

$$
V_{margin} = 75 - 21.2
$$

$$
V_{margin} = 53.8 \text{ V}
$$

Percentage of maximum MPPT input voltage:

$$
\frac{21.2}{75}\times100
\approx 28.27\%
$$

### 13.4 Current Margin

$$
I_{margin}
=
I_{MPPT,sc,max}-I_{sc}
$$

$$
I_{margin}=15-3.52
$$

$$
I_{margin}=11.48 \text{ A}
$$

Percentage of maximum MPPT short-circuit current:

$$
\frac{3.52}{15}\times100
\approx23.47\%
$$

### 13.5 Nominal Power Utilization

$$
U_{power}
=
\frac{P_{PV}}{P_{MPPT,nominal}}
\times100
$$

$$
U_{power}
=
\frac{60}{220}\times100
$$

$$
U_{power}
\approx27.27\%
$$

The photovoltaic panel uses approximately 27.3% of
the MPPT nominal PV power rating for a 12 V system.

The MPPT nominal power rating is not equivalent to
its absolute maximum permissible input power.

The Victron manual states that the controller limits
input power when additional photovoltaic power is
connected.

### 13.6 Compatibility Summary

| Parameter | Calculated value |
|---|---:|
| STC voltage margin | 53.8 V |
| STC short-circuit current margin | 11.48 A |
| MPPT voltage rating utilization | 28.27% |
| MPPT current rating utilization | 23.47% |
| MPPT nominal power utilization | 27.27% |

The selected MPPT has substantial nominal electrical
capacity relative to the single 60 W photovoltaic panel.

However, its maximum battery charging current must
be configured according to the smaller battery's
validated charging current limit.

## 14. MPPT Startup and Operating Conditions

### 14.1 Startup Condition

According to the Victron manual, the photovoltaic
voltage must exceed the battery voltage by 5 V for
charging to start.

$$
V_{PV} > V_{battery}+5 \text{ V}
$$

### 14.2 Continued Operation Condition

After charging has started, photovoltaic voltage
must remain at least 1 V above battery voltage.

$$
V_{PV} \geq V_{battery}+1 \text{ V}
$$

### 14.3 Startup Voltage Thresholds

| Battery voltage | PV startup threshold | PV continuation threshold |
|---:|---:|---:|
| 10.0 V | 15.0 V | 11.0 V |
| 11.0 V | 16.0 V | 12.0 V |
| 12.0 V | 17.0 V | 13.0 V |
| 12.8 V | 17.8 V | 13.8 V |
| 13.2 V | 18.2 V | 14.2 V |
| 13.5 V | 18.5 V | 14.5 V |
| 14.2 V | 19.2 V | 15.2 V |
| 14.6 V | 19.6 V | 15.6 V |

The startup voltage must exceed the corresponding
threshold shown in the table.

### 14.4 Startup Margin at Open-Circuit Voltage

For a nominal battery voltage of 12.8 V:

$$
V_{startup}=12.8+5=17.8 \text{ V}
$$

$$
V_{margin,startup}=21.2-17.8
$$

$$
V_{margin,startup}=3.4 \text{ V}
$$

For a battery voltage of 14.2 V:

$$
V_{startup}=14.2+5=19.2 \text{ V}
$$

$$
V_{margin,startup}=21.2-19.2
$$

$$
V_{margin,startup}=2.0 \text{ V}
$$

These margins are based on the STC open-circuit voltage.

Actual startup margins depend on irradiance, temperature,
the DC output topology and electrical losses.

### 14.5 Operating Margin at Maximum Power Point

At nominal battery voltage:

$$
V_{margin,operation}
=
18-(12.8+1)
$$

$$
V_{margin,operation}=4.2 \text{ V}
$$

At absorption voltage:

$$
V_{margin,operation}
=
18-(14.2+1)
$$

$$
V_{margin,operation}=2.8 \text{ V}
$$

### 14.6 Startup Versus Maximum Power Point

The photovoltaic panel has:

- Open-circuit voltage: 21.2 V.
- Maximum power point voltage: 18 V.

The maximum power point voltage is lower than the
startup threshold for some battery voltages.

This does not necessarily prevent charging because
the photovoltaic voltage before significant current
is drawn may be closer to its open-circuit voltage.

After startup, the MPPT can operate using the lower
continued-operation voltage threshold.

This distinction is particularly important when
analyzing morning startup and low-light conditions.

Sufficient voltage alone does not guarantee that
enough photovoltaic power is available for charging.

## 15. Battery Charging Performance

### 15.1 Associated Battery Parameters

| Parameter | Value |
|---|---|
| Battery chemistry | LiFePO4 |
| Nominal battery voltage | 12.8 V |
| Nominal battery capacity | 6 Ah |
| Nominal battery energy | 76.8 Wh |
| Proposed charging current limit | 3 A |
| Reported maximum continuous charging current | 6 A |
| Proposed absorption voltage | 14.2 V |

The battery current ratings require confirmation
against the exact installed battery revision.

The 3 A charging limit is a proposed project setting,
not a verified readout of the current MPPT configuration.

### 15.2 Estimated MPPT Output Power

$$
P_{MPPT,out}
=
P_{PV}\eta_{MPPT}
$$

Assuming peak MPPT efficiency:

$$
P_{MPPT,out}
=
60\times0.98
$$

$$
P_{MPPT,out}=58.8 \text{ W}
$$

### 15.3 Estimated Battery Charging Current

Assuming no simultaneous load consumption:

$$
I_{charge}
=
\frac{P_{PV}\eta_{MPPT}}{V_{battery}}
$$

At nominal battery voltage:

$$
I_{charge}
=
\frac{60\times0.98}{12.8}
$$

$$
I_{charge}\approx4.59 \text{ A}
$$

At absorption voltage:

$$
I_{charge}
=
\frac{60\times0.98}{14.2}
$$

$$
I_{charge}\approx4.14 \text{ A}
$$

### 15.4 Charging Current Versus Photovoltaic Power

Assuming 98% MPPT efficiency and no simultaneous loads:

| PV power | Current at 12.8 V | Current at 14.2 V |
|---:|---:|---:|
| 1 W | 0.08 A | 0.07 A |
| 5 W | 0.38 A | 0.35 A |
| 10 W | 0.77 A | 0.69 A |
| 15 W | 1.15 A | 1.04 A |
| 20 W | 1.53 A | 1.38 A |
| 25 W | 1.91 A | 1.73 A |
| 30 W | 2.30 A | 2.07 A |
| 35 W | 2.68 A | 2.42 A |
| 40 W | 3.06 A | 2.76 A |
| 45 W | 3.45 A | 3.11 A |
| 50 W | 3.83 A | 3.45 A |
| 55 W | 4.21 A | 3.80 A |
| 60 W | 4.59 A | 4.14 A |

The MPPT peak efficiency is used for illustrative
calculations.

Actual efficiency varies with operating conditions,
particularly at low power.

### 15.5 Photovoltaic Power Required for 3 A Charging

At nominal battery voltage:

$$
P_{PV,required}
=
\frac{V_{battery}I_{charge}}{\eta_{MPPT}}
$$

$$
P_{PV,required}
=
\frac{12.8\times3}{0.98}
$$

$$
P_{PV,required}\approx39.18 \text{ W}
$$

At absorption voltage:

$$
P_{PV,required}
=
\frac{14.2\times3}{0.98}
$$

$$
P_{PV,required}\approx43.47 \text{ W}
$$

### 15.6 Charging Current Limitation

With a configured charging current limit of 3 A,
the battery charging power is limited approximately to:

At 12.8 V:

$$
P_{battery,max}=12.8\times3=38.4 \text{ W}
$$

At 14.2 V:

$$
P_{battery,max}=14.2\times3=42.6 \text{ W}
$$

If the photovoltaic panel can provide more power than
the battery and connected loads can accept, the MPPT
may operate away from the maximum power point.

This is referred to as photovoltaic power curtailment.

Low measured photovoltaic power does not necessarily
indicate poor solar conditions or a photovoltaic fault.

It may also indicate:

- Battery fully charged.
- Battery charging current limited.
- Absorption voltage reached.
- Float voltage reached.
- Insufficient load demand.
- Battery charging inhibited.
- MPPT thermal derating.

## 16. Solar Energy Generation

### 16.1 Energy Calculation

Generated electrical energy is the integral of
photovoltaic power over time.

$$
E_{PV}
=
\frac{1}{3600}
\int_{t_0}^{t_1}P_{PV}(t)dt
$$

Where:

- E_PV: Generated electrical energy in Wh.
- P_PV: Instantaneous photovoltaic power in W.
- t: Time in seconds.

For constant power:

$$
E_{PV}=P_{PV}\times t_h
$$

### 16.2 Energy Versus Operating Duration

| Average PV power | 1 h | 2 h | 4 h | 8 h |
|---:|---:|---:|---:|---:|
| 1 W | 1 Wh | 2 Wh | 4 Wh | 8 Wh |
| 5 W | 5 Wh | 10 Wh | 20 Wh | 40 Wh |
| 10 W | 10 Wh | 20 Wh | 40 Wh | 80 Wh |
| 15 W | 15 Wh | 30 Wh | 60 Wh | 120 Wh |
| 20 W | 20 Wh | 40 Wh | 80 Wh | 160 Wh |
| 30 W | 30 Wh | 60 Wh | 120 Wh | 240 Wh |
| 40 W | 40 Wh | 80 Wh | 160 Wh | 320 Wh |
| 50 W | 50 Wh | 100 Wh | 200 Wh | 400 Wh |
| 60 W | 60 Wh | 120 Wh | 240 Wh | 480 Wh |

These values assume constant photovoltaic output.

They do not represent actual daily energy generation.

### 16.3 Peak Sun Hours

Peak Sun Hours (PSH) represent the equivalent duration
of solar irradiation at 1000 W/m².

$$
PSH=
\frac{H_{POA}}{G_{STC}}
$$

Where:

- H_POA: Daily irradiation incident on the panel.
- G_STC: Reference irradiance of 1000 W/m².

Estimated daily photovoltaic energy:

$$
E_{PV,day}
\approx
P_{STC}\times PSH
$$

### 16.4 Daily Energy Scenarios

| Peak sun hours | Ideal daily PV energy |
|---:|---:|
| 0.25 h | 15 Wh |
| 0.5 h | 30 Wh |
| 1.0 h | 60 Wh |
| 1.5 h | 90 Wh |
| 2.0 h | 120 Wh |
| 2.5 h | 150 Wh |
| 3.0 h | 180 Wh |
| 4.0 h | 240 Wh |
| 5.0 h | 300 Wh |
| 6.0 h | 360 Wh |

These are hypothetical irradiation scenarios.

They are not historical or forecast solar irradiation
values for Stuttgart.

### 16.5 Performance Ratio

A simplified daily energy model may include a
performance ratio:

$$
E_{usable}
=
P_{STC}\times PSH\times PR
$$

Where PR represents the combined influence of
selected system losses.

Assuming an illustrative performance ratio of 0.70:

| Peak sun hours | Ideal PV energy | Adjusted energy |
|---:|---:|---:|
| 0.25 h | 15 Wh | 10.5 Wh |
| 0.5 h | 30 Wh | 21 Wh |
| 1.0 h | 60 Wh | 42 Wh |
| 1.5 h | 90 Wh | 63 Wh |
| 2.0 h | 120 Wh | 84 Wh |
| 3.0 h | 180 Wh | 126 Wh |
| 4.0 h | 240 Wh | 168 Wh |
| 5.0 h | 300 Wh | 210 Wh |

The assumed performance ratio of 0.70 is not a
manufacturer specification or measured project value.

Its final definition shall specify the system
measurement boundary and included losses.

### 16.6 Equivalent Full Battery Charging Energy

Nominal battery energy:

$$
E_{battery}=76.8 \text{ Wh}
$$

Ideal equivalent full-power photovoltaic duration:

$$
t_{PV}
=
\frac{76.8}{60}
$$

$$
t_{PV}=1.28 \text{ h}
$$

Including peak MPPT conversion efficiency:

$$
t_{PV}
=
\frac{76.8}{60\times0.98}
$$

$$
t_{PV}\approx1.31 \text{ h}
$$

These values represent theoretical energy equivalents.

They do not represent the actual battery charging time,
which is affected by current limitation, charging voltage,
absorption duration, battery efficiency and load demand.

## 17. System Energy Balance

### 17.1 Instantaneous Energy Balance

Using positive battery power for charging and negative
battery power for discharging:

$$
P_{PV}
=
P_{battery}
+
P_{load}
+
P_{losses}
$$

Where:

- P_PV: Photovoltaic electrical input power.
- P_battery: Signed battery electrical power.
- P_load: Electrical load consumption.
- P_losses: System electrical losses and auxiliary consumption.

### 17.2 Operating Scenarios

#### Scenario A — Solar Surplus

$$
P_{PV}>P_{load}+P_{losses}
$$

Expected behavior:

- Photovoltaic panel supplies the load.
- Remaining power may charge the battery.
- Battery current is positive if charging is permitted.

#### Scenario B — Solar Power Balance

$$
P_{PV}\approx P_{load}+P_{losses}
$$

Expected behavior:

- Photovoltaic generation approximately matches consumption.
- Battery current is approximately zero.

#### Scenario C — Solar Deficit

$$
P_{PV}<P_{load}+P_{losses}
$$

Expected behavior:

- Photovoltaic generation supplies part of the load.
- Battery supplies the remaining energy.
- Battery current is negative.

#### Scenario D — No Solar Generation

$$
P_{PV}=0
$$

Expected behavior:

- The battery supplies the permitted electrical loads.
- MPPT auxiliary consumption remains relevant.
- Loads may be disconnected by the configured control strategy.

#### Scenario E — Photovoltaic Curtailment

Available photovoltaic power exceeds the power
that can be accepted by the battery and loads.

Expected behavior:

- Battery charging current or voltage is limited.
- The MPPT may move away from the maximum power point.
- Actual photovoltaic power becomes lower than
  potentially available photovoltaic power.

### 17.3 Daily Energy Balance

$$
\Delta E_{battery}
=
E_{PV}
-
E_{load}
-
E_{losses}
$$

Long-term energy-neutral operation requires:

$$
E_{PV,day}
\geq
E_{load,day}+E_{losses,day}
$$

### 17.4 Daily Embedded System Consumption

| Average load power | 8 h/day | 12 h/day | 24 h/day |
|---:|---:|---:|---:|
| 0.1 W | 0.8 Wh | 1.2 Wh | 2.4 Wh |
| 0.25 W | 2 Wh | 3 Wh | 6 Wh |
| 0.5 W | 4 Wh | 6 Wh | 12 Wh |
| 1 W | 8 Wh | 12 Wh | 24 Wh |
| 2 W | 16 Wh | 24 Wh | 48 Wh |
| 3 W | 24 Wh | 36 Wh | 72 Wh |
| 5 W | 40 Wh | 60 Wh | 120 Wh |

### 17.5 MPPT Auxiliary Consumption

The Victron SmartSolar MPPT 75/15 specifies a
self-consumption of 20 mA for a 12 V system.

At nominal battery voltage:

$$
P_{MPPT,self}=12.8\times0.020
$$

$$
P_{MPPT,self}=0.256 \text{ W}
$$

Daily auxiliary energy:

$$
E_{MPPT,self,day}=0.256\times24
$$

$$
E_{MPPT,self,day}=6.144 \text{ Wh}
$$

This is a significant energy contribution for a
low-power embedded system.

Actual self-consumption shall be measured under the
relevant operating conditions.

### 17.6 Example Daily Energy Budget

Assumptions:

- Embedded load operates for 8 hours per day.
- DC-DC conversion efficiency is 90%.
- MPPT self-consumption is 6.144 Wh per day.
- No additional parasitic consumption.
- No net battery charging or discharging losses included.

| Embedded load | Daily load energy | Battery-side energy demand including MPPT |
|---:|---:|---:|
| 0.1 W | 0.8 Wh | 7.03 Wh |
| 0.25 W | 2 Wh | 8.37 Wh |
| 0.5 W | 4 Wh | 10.59 Wh |
| 1 W | 8 Wh | 15.03 Wh |
| 2 W | 16 Wh | 23.92 Wh |
| 3 W | 24 Wh | 32.81 Wh |
| 5 W | 40 Wh | 50.59 Wh |

The battery-side demand is calculated as:

$$
E_{demand}
=
\frac{P_{load}t_{operation}}{\eta_{DC/DC}}
+
E_{MPPT,self,day}
$$

These calculations can support the evaluation of
winter energy autonomy.

## 18. Photovoltaic Monitoring

### 18.1 Monitoring Architecture

```mermaid
flowchart LR
    PV["MHPOWOS MH-SP-008"]
    MPPT["SmartSolar MPPT 75/15"]
    Pico["Raspberry Pi Pico"]
    Pi["Raspberry Pi"]
    Storage["Historical Data"]
    Analysis["Python / Jupyter"]

    PV -->|DC voltage and current| MPPT
    MPPT -->|VE.Direct| Pico
    Pico -->|USB Serial| Pi
    Pi --> Storage
    Storage --> Analysis
```

The photovoltaic panel does not provide a documented
digital communication interface.

Photovoltaic measurements are obtained indirectly
through the solar charge controller.

### 18.2 VE.Direct Serial Configuration

| Parameter | Value |
|---|---|
| Protocol | VE.Direct Text-mode |
| Baud rate | 19200 |
| Data bits | 8 |
| Parity | None |
| Stop bits | 1 |
| Flow control | None |
| Transmission interval | 1 second |
| Field encoding | ASCII |
| Field separator | Horizontal tab |
| Line separator | CR + LF |
| Data integrity | 8-bit checksum |

### 18.3 Photovoltaic-Related Signals

| Signal | Description | Raw unit | Engineering unit |
|---|---|---|---|
| VPV | Photovoltaic voltage | mV | V |
| PPV | Photovoltaic power | W | W |
| MPPT | Tracker operating mode | Enumeration | Enumeration |
| H19 | Total yield | 0.01 kWh | Wh |
| H20 | Yield today | 0.01 kWh | Wh |
| H21 | Maximum power today | W | W |
| H22 | Yield yesterday | 0.01 kWh | Wh |
| H23 | Maximum power yesterday | W | W |
| HSDS | Day sequence number | Integer | Integer |
| CS | Charger operating state | Enumeration | Enumeration |
| ERR | Charger error code | Enumeration | Enumeration |
| OR | Charger off reason | Bitmask | Bitmask |
| V | Battery voltage | mV | V |
| I | Battery current | mA | A |
| IL | Load output current | mA | A |
| LOAD | Load output state | ON/OFF | Boolean |

Signal availability depends on the MPPT hardware
and firmware version.

### 18.4 Photovoltaic Voltage Conversion

$$
V_{PV}=\frac{VPV_{raw}}{1000}
$$

Example:

```text
VPV    18350
```

Converted value:

$$
V_{PV}=18.35 \text{ V}
$$

### 18.5 Photovoltaic Power Conversion

The PPV field is already expressed in watts.

$$
P_{PV}=PPV_{raw}
$$

Example:

```text
PPV    42
```

Converted value:

$$
P_{PV}=42 \text{ W}
$$

### 18.6 Estimated Photovoltaic Current

The VE.Direct Text-mode protocol does not provide
a dedicated photovoltaic current field for this MPPT.

Photovoltaic current may be estimated from:

$$
I_{PV,estimated}
=
\frac{P_{PV}}{V_{PV}}
$$

Using the example values:

$$
I_{PV,estimated}
=
\frac{42}{18.35}
$$

$$
I_{PV,estimated}
\approx2.29 \text{ A}
$$

The estimated current shall only be calculated when:

- Photovoltaic voltage is valid.
- Photovoltaic power is valid.
- Measurements belong to a consistent data snapshot.
- Photovoltaic voltage exceeds a configured minimum.
- Division by zero is prevented.

The derived current is not equivalent to an independent
current sensor measurement.

The PPV resolution of 1 W also limits current estimation
accuracy, especially at low photovoltaic power.

### 18.7 VictronConnect Measurements

The Victron MPPT manual describes the following
real-time solar measurements in VictronConnect:

- Photovoltaic voltage.
- Photovoltaic current.
- Photovoltaic power.

The availability of photovoltaic current in VictronConnect
does not imply that the same value is transmitted through
the standard VE.Direct Text-mode interface.

### 18.8 Historical Yield Conversion

The historical yield fields use units of 0.01 kWh.

$$
0.01 \text{ kWh}=10 \text{ Wh}
$$

Therefore:

$$
E_{total,Wh}=H19\times10
$$

$$
E_{today,Wh}=H20\times10
$$

$$
E_{yesterday,Wh}=H22\times10
$$

Example:

```text
H19    125
H20    8
H21    47
H22    12
H23    53
```

| Parameter | Converted value |
|---|---:|
| Total yield | 1250 Wh |
| Today's yield | 80 Wh |
| Today's maximum power | 47 W |
| Yesterday's yield | 120 Wh |
| Yesterday's maximum power | 53 W |

The values above are illustrative examples.

They are not measurements from the installed system.

### 18.9 Yield Resolution

| Parameter | Resolution |
|---|---:|
| Instantaneous PV voltage field | 1 mV |
| Instantaneous PV power field | 1 W |
| Historical yield fields | 10 Wh |
| Historical maximum power fields | 1 W |

These values describe the transmitted field resolution,
not the underlying sensor accuracy.

The 10 Wh yield resolution is relatively coarse for
a small 60 W photovoltaic system.

For detailed analysis, integrating instantaneous
photovoltaic power may provide finer energy estimates.

The accuracy of these estimates depends on measurement
accuracy, sampling frequency and missing data.

### 18.10 Day Sequence Number

The HSDS field represents a day sequence number.

| Parameter | Value |
|---|---|
| Minimum value | 0 |
| Maximum value | 364 |
| Meaning of value change | New day in charger history |

The day sequence number is not an absolute timestamp.

The acquisition system shall maintain its own timestamp
and account for counter rollover.

The charger day boundary shall not automatically be
assumed to correspond to local midnight.

### 18.11 MPPT Operating Modes

| MPPT value | Description |
|---:|---|
| 0 | Off |
| 1 | Voltage or current limited |
| 2 | Maximum power point tracker active |

The MPPT operating mode is useful for distinguishing
active photovoltaic tracking from limited operation.

For example:

```text
MPPT    2
```

Indicates active maximum power point tracking.

```text
MPPT    1
```

Indicates that operation is voltage or current limited.

The value alone does not identify the exact limiting
condition.

### 18.12 Charger Operating States

| CS value | State |
|---:|---|
| 0 | Off |
| 2 | Fault |
| 3 | Bulk |
| 4 | Absorption |
| 5 | Float |
| 7 | Manual equalization |
| 247 | Automatic equalization |
| 252 | External control |

These states describe the charger rather than the
physical photovoltaic panel.

They shall be interpreted together with:

- Photovoltaic voltage.
- Photovoltaic power.
- Battery voltage.
- Battery current.
- MPPT tracker mode.
- Charger error code.

### 18.13 Photovoltaic-Relevant Error Codes

| ERR value | Description |
|---:|---|
| 0 | No error |
| 17 | Charger temperature too high |
| 18 | Charger overcurrent |
| 21 | Current sensor issue |
| 26 | Terminals overheated |
| 33 | Solar panel input voltage too high |
| 34 | Solar panel input current too high |
| 38 | PV input shutdown due to excessive battery voltage |
| 39 | PV input shutdown due to current flow during off mode |

These are error codes defined in VE.Direct Protocol 3.34.

The actual supported errors depend on the MPPT model
and firmware.

The Victron operating manual also describes additional
PV input shutdown errors that are not included in this
protocol version's error table.

### 18.14 Charger Off Reasons

| OR value | Description |
|---|---|
| 0x00000001 | No input power |
| 0x00000002 | Switched off using power switch |
| 0x00000004 | Switched off using device mode register |
| 0x00000008 | Remote input |
| 0x00000010 | Protection active |
| 0x00000020 | Paygo |
| 0x00000040 | BMS |
| 0x00000080 | Engine shutdown detection |
| 0x00000100 | Analysing input voltage |

Not every generic off reason applies to the installed
MPPT model.

### 18.15 Signals Not Directly Available

| Parameter | Availability |
|---|---|
| Solar irradiance | Not available |
| Photovoltaic cell temperature | Not available |
| Panel surface temperature | Not available |
| Ambient temperature | Not available from standard PV fields |
| Panel inclination | Not available |
| Panel azimuth | Not available |
| Individual cell voltage | Not available |
| Individual cell current | Not available |
| Shading percentage | Not available |
| Available maximum photovoltaic power | Not directly available |
| Actual photovoltaic efficiency | Not directly available |
| Internal bypass diode state | Not available |
| Internal USB converter state | Not available |

Additional sensors or validated estimation models
are required to obtain these parameters.

### 18.16 Data Integrity

VE.Direct Text-mode blocks include a checksum.

A block is valid when:

$$
\left(
\sum_{i=1}^{n}Byte_i
\right)
\bmod256=0
$$

Invalid data blocks shall be discarded.

The acquisition system shall distinguish between:

- Valid measurements.
- Invalid measurements.
- Missing measurements.
- Stale measurements.
- Unsupported signals.
- Estimated measurements.

Missing photovoltaic power measurements shall not
automatically be interpreted as zero generation.

## 19. Photovoltaic Data Model

### 19.1 Recommended Data Acquisition Parameters

| Parameter | Suggested variable name | Unit |
|---|---|---|
| Measurement timestamp | timestamp | ISO 8601 |
| Photovoltaic voltage | pv_voltage_v | V |
| Photovoltaic power | pv_power_w | W |
| Estimated photovoltaic current | pv_current_estimated_a | A |
| Total solar yield | pv_yield_total_wh | Wh |
| Today's solar yield | pv_yield_today_wh | Wh |
| Yesterday's solar yield | pv_yield_yesterday_wh | Wh |
| Today's maximum power | pv_power_max_today_w | W |
| Yesterday's maximum power | pv_power_max_yesterday_w | W |
| Integrated PV energy | pv_energy_integrated_wh | Wh |
| MPPT tracker mode | mppt_mode | Enumeration |
| Charger operating state | charger_state | Enumeration |
| Charger error | charger_error | Enumeration |
| Charger off reason | charger_off_reason | Bitmask |
| Charger day sequence | charger_day_sequence | Integer |
| Solar irradiance | solar_irradiance_w_m2 | W/m² |
| Panel temperature | pv_temperature_c | °C |
| Ambient temperature | ambient_temperature_c | °C |
| Panel inclination | pv_tilt_deg | ° |
| Panel azimuth | pv_azimuth_deg | ° |
| Estimated performance ratio | pv_performance_ratio | — |
| Measurement validity | pv_data_valid | Boolean |
| Measurement age | pv_data_age_s | s |

Unavailable measurements shall be represented as
null or explicitly invalid.

### 19.2 Example JSON Data Record

```json
{
  "timestamp": "2026-12-08T12:30:00+01:00",
  "pv_voltage_v": 18.35,
  "pv_power_w": 42,
  "pv_current_estimated_a": 2.289,
  "pv_yield_total_wh": 1250,
  "pv_yield_today_wh": 80,
  "pv_yield_yesterday_wh": 120,
  "pv_power_max_today_w": 47,
  "pv_power_max_yesterday_w": 53,
  "mppt_mode": 2,
  "charger_state": 3,
  "charger_error": 0,
  "charger_off_reason": 0,
  "solar_irradiance_w_m2": null,
  "pv_temperature_c": null,
  "ambient_temperature_c": null,
  "pv_tilt_deg": null,
  "pv_azimuth_deg": null,
  "pv_data_valid": true,
  "pv_data_age_s": 0
}
```

The example contains synthetic values and is intended
to illustrate the proposed data structure.

## 20. Photovoltaic Performance Indicators

### 20.1 Instantaneous Rated Power Utilization

$$
U_{PV}
=
\frac{P_{PV}}{P_{STC}}\times100
$$

Example:

$$
U_{PV}
=
\frac{42}{60}\times100
$$

$$
U_{PV}=70\%
$$

| Measured PV power | Rated power utilization |
|---:|---:|
| 1 W | 1.67% |
| 5 W | 8.33% |
| 10 W | 16.67% |
| 20 W | 33.33% |
| 30 W | 50.00% |
| 40 W | 66.67% |
| 50 W | 83.33% |
| 60 W | 100.00% |

Rated power utilization is not photovoltaic conversion
efficiency.

Values above 100% are theoretically possible under
conditions more favorable than STC and shall not
automatically be classified as invalid.

### 20.2 Integrated Photovoltaic Energy

For discrete power measurements, the trapezoidal
integration method may be used.

$$
E_{PV,k}
=
E_{PV,k-1}
+
\frac{P_k+P_{k-1}}{2}
\frac{\Delta t}{3600}
$$

Where:

- P_k: Current photovoltaic power measurement.
- P_k-1: Previous photovoltaic power measurement.
- Δt: Time between measurements in seconds.
- E_PV: Integrated photovoltaic energy in Wh.

Integration shall account for missing or invalid
measurements and excessive sampling intervals.

### 20.3 Specific Energy Yield

Specific energy yield normalizes generated energy
by installed nominal photovoltaic power.

$$
Y_f=
\frac{E_{PV}}{P_{STC}}
$$

Example for a daily photovoltaic yield of 90 Wh:

$$
Y_f=
\frac{90}{60}
$$

$$
Y_f=1.5 \text{ h}
$$

Equivalent representation:

$$
Y_f=1.5 \text{ kWh/kWp}
$$

### 20.4 Capacity Factor

For a 24-hour observation period:

$$
CF=
\frac{E_{PV,day}}{P_{STC}\times24}
$$

Example:

$$
CF=
\frac{90}{60\times24}
$$

$$
CF=6.25\%
$$

The capacity factor includes periods without sunlight.

### 20.5 Actual Photovoltaic Conversion Efficiency

If plane-of-array irradiance is measured:

$$
\eta_{PV,actual}
=
\frac{P_{PV}}{G_{POA}A}
$$

This calculation requires:

- Valid photovoltaic power.
- Valid plane-of-array irradiance.
- A defined photovoltaic surface area.
- Synchronized measurements.
- A suitable minimum irradiance threshold.

Using the external panel area produces gross-area
conversion efficiency.

Without an irradiance sensor, actual photovoltaic
conversion efficiency cannot be established reliably.

### 20.6 Performance Ratio

Using measured plane-of-array irradiation:

$$
Y_r=
\frac{H_{POA}}{G_{STC}}
$$

$$
PR=
\frac{Y_f}{Y_r}
$$

Where:

- Y_f: Final energy yield normalized by nominal power.
- Y_r: Reference yield derived from irradiation.

The measurement boundary shall be explicitly defined.

A performance ratio calculated from photovoltaic input
energy is not directly equivalent to one calculated
from energy delivered to the final electrical load.

### 20.7 Energy Curtailment

Photovoltaic energy curtailment can be expressed as:

$$
E_{curtailed}
=
\int
\max
\left(
P_{available}-P_{actual},0
\right)dt
$$

Appropriate time-unit conversion is required when
expressing the result in Wh.

Available photovoltaic power is not directly transmitted
through the VE.Direct interface.

Consequently, curtailment estimation requires:

- Irradiance measurements.
- Cell temperature measurements.
- A validated photovoltaic model.
- MPPT operating state information.

## 21. Photovoltaic Operating States

### 21.1 Proposed System-Level States

| State | Description |
|---|---|
| Unknown | Photovoltaic operating condition cannot be established |
| NoGeneration | No significant electrical generation detected |
| VoltageAvailable | Photovoltaic voltage available without significant power |
| Generating | Positive photovoltaic power detected |
| Tracking | MPPT actively tracking the maximum power point |
| Limited | MPPT operation is voltage or current limited |
| Disconnected | Electrical disconnection independently confirmed |
| Fault | Relevant photovoltaic or charger fault detected |

These are proposed observable system-level states.

They are not internal states defined by the
MHPOWOS manufacturer.

### 21.2 Proposed State Machine

```mermaid
stateDiagram-v2
    [*] --> Unknown

    Unknown --> NoGeneration: Valid measurements and no generation
    Unknown --> VoltageAvailable: Voltage present without power
    Unknown --> Generating: Positive power detected

    NoGeneration --> VoltageAvailable: PV voltage increases

    VoltageAvailable --> Generating: Positive power detected

    Generating --> Tracking: MPPT mode equals 2
    Generating --> Limited: MPPT mode equals 1

    Tracking --> Limited: Voltage or current limitation
    Limited --> Tracking: Active tracking resumes

    Tracking --> VoltageAvailable: Power falls below threshold
    Limited --> VoltageAvailable: Power falls below threshold

    VoltageAvailable --> NoGeneration: PV voltage falls below threshold

    Generating --> Fault: Relevant fault detected
    Tracking --> Fault: Relevant fault detected
    Limited --> Fault: Relevant fault detected

    NoGeneration --> Disconnected: Disconnection independently confirmed
    VoltageAvailable --> Disconnected: Disconnection independently confirmed

    Disconnected --> Unknown: Reconnection confirmed
    Fault --> Unknown: Fault cleared
```

Loss of valid monitoring data shall cause the
estimated operating state to become Unknown.

Thresholds, hysteresis and transition timing require
validation.

### 21.3 Preliminary State Classification Parameters

| Parameter | Proposed initial value |
|---|---|
| Minimum significant PV power | 1 W |
| Minimum significant PV voltage | TBD |
| State transition debounce time | 3 s |
| Measurement timeout | 5 s |
| MPPT active tracking indicator | MPPT = 2 |
| MPPT limited indicator | MPPT = 1 |
| Charger fault indicator | CS = 2 or relevant ERR |

These values are preliminary software design proposals.

They shall be validated against actual system data
and the VE.Direct measurement resolution.

### 21.4 Observability Limitations

The following physical conditions may produce similar
electrical measurements:

- Night.
- Complete shading.
- Disconnected photovoltaic panel.
- Damaged photovoltaic cable.
- Charger disabled.
- Battery charging inhibited.
- Fully charged battery with no load demand.

Therefore:

- Zero photovoltaic power does not establish a fault.
- Zero photovoltaic voltage does not establish night.
- High photovoltaic voltage does not establish generation.
- Low photovoltaic power does not establish low irradiance.
- Limited MPPT operation does not establish a specific fault.

Additional measurements or contextual information
may be required to distinguish these conditions.

## 22. Electrical Installation

### 22.1 Connection Architecture

```mermaid
flowchart LR
    PVP["PV Positive"]
    PVN["PV Negative"]
    Disconnect["Suitable DC Disconnect"]
    MPPTP["MPPT PV+"]
    MPPTN["MPPT PV-"]

    PVP --- Disconnect
    Disconnect --- MPPTP
    PVN --- MPPTN
```

This diagram is simplified.

The final disconnect arrangement shall satisfy the
applicable installation requirements for all relevant
current-carrying conductors.

### 22.2 Electrical Wiring

The Victron manual specifies:

- Flexible multi-stranded copper cable.
- Correct electrical polarity.
- Suitable protection against accidental contact.
- Adequate cable current-carrying capacity.
- Secure electrical connections.
- Connection terminal torque of 0.75 Nm.

| Parameter | Value |
|---|---|
| MPPT PV terminal type | Screw terminal |
| Maximum supported terminal conductor size | 6 mm² |
| Maximum supported AWG size | AWG 10 |
| Terminal tightening torque | 0.75 Nm |
| Installed PV cable cross-section | TBD |
| Installed PV cable length | TBD |
| Installed connector polarity | TBD |
| Installed connector current rating | TBD |

The maximum supported terminal conductor size does
not establish the required cable cross-section.

### 22.3 Cable Resistance

For a two-conductor copper connection:

$$
R_{cable}
=
\frac{2\rho L}{A}
$$

Where:

- ρ: Electrical resistivity of copper.
- L: One-way cable length.
- A: Conductor cross-sectional area.

Using an approximate copper resistivity at 20 °C:

$$
\rho_{Cu}
\approx0.0175
\frac{\Omega\text{ mm}^2}{\text{m}}
$$

### 22.4 Cable Voltage Drop

$$
\Delta V=I_{PV}R_{cable}
$$

### 22.5 Cable Power Loss

$$
P_{loss}=I_{PV}^2R_{cable}
$$

### 22.6 Example Cable Loss Calculation

Assumptions:

- One-way cable length: 3 m.
- Copper conductor cross-section: 1.5 mm².
- Photovoltaic current: 3.33 A.
- Copper temperature: approximately 20 °C.
- Connector resistance excluded.

$$
R_{cable}
=
\frac{2\times0.0175\times3}{1.5}
$$

$$
R_{cable}=0.07\Omega
$$

Voltage drop:

$$
\Delta V=3.33\times0.07
$$

$$
\Delta V\approx0.233 \text{ V}
$$

Power loss:

$$
P_{loss}=3.33^2\times0.07
$$

$$
P_{loss}\approx0.776 \text{ W}
$$

Relative loss at nominal power:

$$
\frac{0.776}{60}\times100
\approx1.29\%
$$

### 22.7 Cable Cross-Section Comparison

Assuming a 3 m one-way cable length and 3.33 A:

| Copper cross-section | Loop resistance | Voltage drop | Power loss |
|---:|---:|---:|---:|
| 0.5 mm² | 0.210 Ω | 0.699 V | 2.33 W |
| 0.75 mm² | 0.140 Ω | 0.466 V | 1.55 W |
| 1.0 mm² | 0.105 Ω | 0.350 V | 1.16 W |
| 1.5 mm² | 0.070 Ω | 0.233 V | 0.78 W |
| 2.5 mm² | 0.042 Ω | 0.140 V | 0.47 W |
| 4.0 mm² | 0.026 Ω | 0.087 V | 0.29 W |

These are electrical loss calculations only.

Cable selection shall also consider:

- Current-carrying capacity.
- Insulation temperature rating.
- Connector compatibility.
- Mechanical flexibility.
- Environmental exposure.
- Applicable installation requirements.

### 22.8 Reverse Polarity Protection

The Victron MPPT includes photovoltaic reverse
polarity protection when operated within its
published specifications.

Nevertheless, the photovoltaic polarity shall
be verified before connection.

The presence of reverse polarity protection shall
not be used as a substitute for correct installation.

### 22.9 Reverse Current Protection

The Victron manual specifies photovoltaic reverse
current protection.

This function is relevant when the photovoltaic
panel is not generating power and the battery
remains connected.

The internal reverse current protection of the
MH-SP-008 itself is not documented.

### 22.10 Photovoltaic Fuse Protection

The manufacturer manual does not specify:

- Maximum series fuse rating.
- Maximum permissible reverse current.
- Internal fuse configuration.
- Required external photovoltaic fuse rating.

The system currently uses a single photovoltaic panel.

Whether additional photovoltaic overcurrent protection
is required shall be determined from:

- Photovoltaic source characteristics.
- MPPT installation instructions.
- Potential external fault current sources.
- Cable and connector ratings.
- Applicable installation requirements.

A final photovoltaic fuse rating is not established
in this document.

### 22.11 Grounding

The Victron manual specifies that the positive and
negative conductors of the photovoltaic array shall
not be grounded.

The solar charger is non-isolated.

Grounding and bonding shall follow the Victron
installation instructions and applicable local
electrical requirements.

The portable panel's frame construction and grounding
provisions are not documented.

No protective grounding arrangement is proposed
without verifying the actual installation.

### 22.12 Connection Sequence

According to the Victron installation manual:

1. Verify electrical polarity.
2. Connect the battery.
3. Allow approximately 10 seconds for system voltage detection.
4. Verify the configured battery system voltage.
5. Connect the DC loads.
6. Connect the photovoltaic panel.
7. Connect the VE.Direct interface, where applicable.

### 22.13 Shutdown Sequence

1. Disconnect the photovoltaic supply.
2. Disconnect the battery supply.

### 22.14 Restart Sequence

1. Reconnect the battery supply.
2. Reconnect the photovoltaic supply.

### 22.15 Installation Considerations

The photovoltaic panel may generate voltage whenever
it is exposed to sufficient light.

Before modifying the electrical connections:

- Use a suitable photovoltaic disconnect arrangement.
- Follow the MPPT shutdown procedure.
- Verify electrical conditions before handling conductors.
- Protect connectors against accidental short circuits.
- Avoid disconnecting connectors under load unless
  they are specifically rated for that operation.

## 23. Mechanical Installation and Maintenance

### 23.1 Mounting Considerations

The manufacturer recommends positioning the panel
perpendicular to incident sunlight.

The balcony installation should additionally consider:

- Mechanical stability.
- Wind exposure.
- Cable strain relief.
- Prevention of falling objects.
- Panel inclination.
- Panel orientation.
- Partial shading.
- Accessibility for maintenance.
- Protection against moisture.
- Protection against excessive bending.

The included carabiners do not establish suitability
for permanent or overhead installation.

### 23.2 Manufacturer Safety Instructions

According to the manufacturer manual:

- Avoid dropping the photovoltaic panel.
- Avoid placing heavy objects on the panel.
- Avoid puncturing the panel.
- Avoid throwing or excessively bending the panel.
- Do not disassemble the panel.
- Do not modify the panel.
- Keep the panel away from fire and heaters.
- Do not use the product as a children's toy.

Mechanical damage may affect the photovoltaic cells
and reduce electrical performance.

### 23.3 Cleaning Procedure

The manufacturer recommends:

1. Gently wipe the panel with a damp cloth.
2. Avoid corrosive cleaning liquids.
3. Avoid high-pressure water jets.
4. Avoid mechanical damage to the photovoltaic surface.

Electrical connections shall be protected from moisture
during cleaning.

### 23.4 Proposed Inspection Schedule

| Inspection item | Proposed interval |
|---|---|
| Surface contamination | Weekly |
| Mechanical mounting | Weekly and after severe weather |
| Cable condition | Monthly |
| Connector condition | Monthly |
| Moisture or corrosion | Monthly |
| Daily photovoltaic yield | Continuous monitoring |
| Maximum daily power | Continuous monitoring |
| Abnormal performance trend | Monthly review |

These intervals are proposed project maintenance
activities, not manufacturer-prescribed intervals.

## 24. Photovoltaic Array Expansion

### 24.1 Single Panel Configuration

The current project architecture assumes one
MHPOWOS MH-SP-008 photovoltaic panel.

| Parameter | Value |
|---|---:|
| Nominal power | 60 W |
| Vmp | 18 V |
| Imp | 3.33 A |
| Voc | 21.2 V |
| Isc | 3.52 A |

### 24.2 Series Configuration

For identical photovoltaic panels connected in series:

$$
V_{array}=N_sV_{panel}
$$

$$
I_{array}\approx I_{panel}
$$

$$
P_{array}=N_sP_{panel}
$$

### 24.3 Parallel Configuration

For identical photovoltaic panels connected in parallel:

$$
V_{array}\approx V_{panel}
$$

$$
I_{array}=N_pI_{panel}
$$

$$
P_{array}=N_pP_{panel}
$$

### 24.4 Theoretical Array Configurations

| Configuration | Pmax | Vmp | Voc | Imp | Isc |
|---|---:|---:|---:|---:|---:|
| 1S1P | 60 W | 18 V | 21.2 V | 3.33 A | 3.52 A |
| 2S1P | 120 W | 36 V | 42.4 V | 3.33 A | 3.52 A |
| 3S1P | 180 W | 54 V | 63.6 V | 3.33 A | 3.52 A |
| 4S1P | 240 W | 72 V | 84.8 V | 3.33 A | 3.52 A |
| 1S2P | 120 W | 18 V | 21.2 V | 6.66 A | 7.04 A |
| 1S3P | 180 W | 18 V | 21.2 V | 9.99 A | 10.56 A |
| 1S4P | 240 W | 18 V | 21.2 V | 13.32 A | 14.08 A |
| 2S2P | 240 W | 36 V | 42.4 V | 6.66 A | 7.04 A |

These calculations assume identical unregulated
photovoltaic sources operating under uniform STC.

### 24.5 MPPT Rating Comparison

| Configuration | Preliminary assessment |
|---|---|
| 1S1P | Within nominal MPPT ratings |
| 2S1P | Within nominal STC ratings |
| 3S1P | Cold-weather voltage verification required |
| 4S1P | Exceeds maximum MPPT voltage at STC |
| 1S2P | Within nominal STC ratings |
| 1S3P | Within nominal STC ratings |
| 1S4P | Exceeds nominal PV power; limited current margin |
| 2S2P | Exceeds nominal PV power; power limiting expected |

The MPPT maximum input voltage is 75 V.

The MPPT maximum photovoltaic short-circuit current
is 15 A.

The nominal photovoltaic power for a 12 V system
is 220 W.

Exceeding the nominal photovoltaic power rating
is not automatically equivalent to exceeding an
absolute electrical input limit.

### 24.6 Expansion Limitations

The manufacturer manual does not explicitly confirm
that the MH-SP-008 external DC outputs can be
connected in series or parallel.

The panel contains USB power output electronics,
and its internal electrical topology is not documented.

Consequently, the calculated array configurations
are theoretical examples only.

No multi-panel configuration shall be implemented
without verifying:

- Manufacturer approval for series or parallel connection.
- DC output topology.
- Internal protection circuitry.
- Connector voltage and current ratings.
- Reverse current limitations.
- Worst-case cold-weather open-circuit voltage.
- MPPT input limits.
- Required photovoltaic overcurrent protection.

## 25. Failure Mode Analysis

This section contains preliminary engineering analysis.

| Failure mode | Potential effect | Proposed mitigation |
|---|---|---|
| Insufficient solar irradiance | Reduced generation | Battery energy storage |
| Incorrect orientation | Reduced daily energy | Orientation optimization |
| Partial shading | Reduced power and multiple MPPs | Installation assessment and MPPT |
| Complete shading | Loss of generation | Battery supply |
| Surface contamination | Reduced solar absorption | Periodic cleaning |
| Snow accumulation | Reduced generation | Inspection and suitable installation |
| Excessive cell temperature | Reduced efficiency or damage | Thermal assessment |
| Operation below specified temperature | Operation outside documented limits | Environmental monitoring |
| Mechanical bending | Cell damage | Suitable mounting |
| Mechanical impact | Reduced output or internal damage | Mechanical protection |
| Excessive wind load | Mechanical failure or falling panel | Validated mounting arrangement |
| Water ingress | Corrosion or electrical failure | Suitable environmental protection |
| PV cable open circuit | Loss of photovoltaic input | Cable inspection and monitoring |
| PV cable short circuit | Loss of generation and possible heating | Electrical protection and routing |
| Reverse polarity | Charger malfunction or damage | Polarity verification |
| Excessive PV voltage | MPPT shutdown or damage | Voltage margin verification |
| Excessive PV current | MPPT protection or damage | Current rating verification |
| Loose connector | Voltage drop and resistive heating | Secure connection |
| Cable resistance too high | Reduced energy transfer | Cable dimensioning |
| Internal bypass diode fault | Reduced output or thermal stress | Performance monitoring |
| USB output converter fault | Reduced available power | Interface isolation assessment |
| MPPT tracking failure | Reduced energy harvesting | Tracker mode monitoring |
| Battery charging inhibited | Reduced harvested energy | Charger state monitoring |
| Incorrect PV voltage measurement | Incorrect state estimation | Measurement validation |
| Incorrect PV power measurement | Incorrect energy estimation | Reference measurement |
| Invalid VE.Direct block | Corrupted monitoring data | Checksum validation |
| Missing VE.Direct data | Loss of monitoring | Communication timeout |
| Incorrect energy integration | Incorrect historical yield | Software verification |
| Incorrect curtailment diagnosis | Misinterpretation of PV performance | Irradiance and charger state analysis |

The proposed mitigations require verification.

This analysis is not a completed FMEA with validated
severity, occurrence and detection classifications.

## 26. Preliminary System Requirements

The following requirements are proposed for system
development.

They are not manufacturer-certified requirements.

### 26.1 Functional Requirements

| ID | Requirement |
|---|---|
| PV-REQ-001 | The photovoltaic panel shall convert incident solar radiation into DC electrical energy. |
| PV-REQ-002 | The photovoltaic panel shall provide a nominal maximum power of 60 W under STC. |
| PV-REQ-003 | The photovoltaic panel shall provide electrical energy to the MPPT solar charge controller. |
| PV-REQ-004 | The system shall support photovoltaic energy transfer to the battery. |
| PV-REQ-005 | The system shall support photovoltaic energy transfer to connected electrical loads. |
| PV-REQ-006 | The MPPT shall regulate the photovoltaic operating point according to system operating conditions. |

### 26.2 Electrical Requirements

| ID | Requirement |
|---|---|
| PV-REQ-007 | The photovoltaic panel shall have a nominal maximum power point voltage of 18 V under STC. |
| PV-REQ-008 | The photovoltaic panel shall have a nominal maximum power point current of 3.33 A under STC. |
| PV-REQ-009 | The photovoltaic panel shall have a nominal open-circuit voltage of 21.2 V under STC. |
| PV-REQ-010 | The photovoltaic panel shall have a nominal short-circuit current of 3.52 A under STC. |
| PV-REQ-011 | The photovoltaic array voltage shall remain within the permissible MPPT input voltage range. |
| PV-REQ-012 | The photovoltaic array short-circuit current shall remain within the permissible MPPT input current limit. |
| PV-REQ-013 | The photovoltaic electrical interface shall be compatible with the MPPT input topology. |
| PV-REQ-014 | The photovoltaic electrical polarity shall be verified before connection. |
| PV-REQ-015 | The photovoltaic cable and connectors shall be rated for the applicable electrical and environmental conditions. |
| PV-REQ-016 | The system shall provide an appropriate photovoltaic disconnection mechanism. |

### 26.3 Environmental and Mechanical Requirements

| ID | Requirement |
|---|---|
| PV-REQ-017 | The photovoltaic panel shall be operated within its documented operating temperature range of -10 °C to 70 °C. |
| PV-REQ-018 | The installation shall prevent unacceptable mechanical deformation of the photovoltaic panel. |
| PV-REQ-019 | The mounting arrangement shall prevent unintended movement or falling of the photovoltaic panel. |
| PV-REQ-020 | The installation shall protect electrical connections against environmental exposure. |
| PV-REQ-021 | The photovoltaic panel orientation shall support the intended energy generation objective. |
| PV-REQ-022 | The installation shall consider partial shading caused by surrounding structures. |
| PV-REQ-023 | The installation shall allow inspection and cleaning of the photovoltaic surface. |

### 26.4 Monitoring Requirements

| ID | Requirement |
|---|---|
| PV-REQ-024 | The monitoring system shall acquire photovoltaic voltage through VE.Direct. |
| PV-REQ-025 | The monitoring system shall acquire photovoltaic power through VE.Direct. |
| PV-REQ-026 | The monitoring system shall calculate estimated photovoltaic current when valid voltage and power measurements are available. |
| PV-REQ-027 | The monitoring system shall acquire the available MPPT tracker operating mode. |
| PV-REQ-028 | The monitoring system shall acquire the available historical photovoltaic yield. |
| PV-REQ-029 | The monitoring system shall acquire the available maximum daily photovoltaic power. |
| PV-REQ-030 | The monitoring system shall calculate integrated photovoltaic energy. |
| PV-REQ-031 | The monitoring system shall validate VE.Direct data integrity. |
| PV-REQ-032 | The monitoring system shall distinguish valid, invalid, missing and stale measurements. |
| PV-REQ-033 | The monitoring system shall distinguish measured and estimated photovoltaic parameters. |
| PV-REQ-034 | The monitoring system shall prevent division by zero during photovoltaic current estimation. |
| PV-REQ-035 | The monitoring system shall associate photovoltaic measurements with timestamps. |
| PV-REQ-036 | The monitoring system shall identify changes in the charger day sequence. |
| PV-REQ-037 | The monitoring system shall distinguish photovoltaic generation from MPPT-limited operation where sufficient information is available. |
| PV-REQ-038 | The monitoring system shall not classify missing photovoltaic data as zero generation. |
| PV-REQ-039 | The monitoring system shall not classify zero photovoltaic power as a confirmed photovoltaic fault without additional evidence. |

### 26.5 Integration Requirements

| ID | Requirement |
|---|---|
| PV-REQ-040 | The photovoltaic installation shall follow the Victron connection sequence. |
| PV-REQ-041 | The photovoltaic installation shall follow the Victron shutdown sequence. |
| PV-REQ-042 | The photovoltaic installation shall account for cable voltage drop. |
| PV-REQ-043 | The system shall account for MPPT conversion losses and auxiliary consumption in the energy budget. |
| PV-REQ-044 | The system shall not rely on undocumented simultaneous USB and DC output capabilities. |
| PV-REQ-045 | The system shall not implement series or parallel photovoltaic expansion without validating the panel output topology. |
| PV-REQ-046 | The system shall distinguish actual photovoltaic generation from theoretically available photovoltaic power. |

## 27. Verification Strategy

| Verification ID | Related requirements | Verification method |
|---|---|---|
| PV-V-001 | PV-REQ-001 | Functional demonstration |
| PV-V-002 | PV-REQ-002 | Manufacturer documentation and controlled STC characterization |
| PV-V-003 | PV-REQ-003 to 005 | System integration test |
| PV-V-004 | PV-REQ-006 | MPPT operating mode observation |
| PV-V-005 | PV-REQ-007 to 010 | Manufacturer evidence and controlled PV characterization |
| PV-V-006 | PV-REQ-011 | Worst-case voltage analysis |
| PV-V-007 | PV-REQ-012 | Worst-case current analysis |
| PV-V-008 | PV-REQ-013 | DC output characterization |
| PV-V-009 | PV-REQ-014 | Electrical polarity inspection |
| PV-V-010 | PV-REQ-015 | Cable and connector inspection |
| PV-V-011 | PV-REQ-016 | Disconnect function verification |
| PV-V-012 | PV-REQ-017 | Manufacturer evidence and environmental assessment |
| PV-V-013 | PV-REQ-018 to 020 | Mechanical installation inspection |
| PV-V-014 | PV-REQ-021 to 022 | Solar orientation and shading assessment |
| PV-V-015 | PV-REQ-023 | Maintenance accessibility inspection |
| PV-V-016 | PV-REQ-024 | Voltage comparison against reference instrument |
| PV-V-017 | PV-REQ-025 | Power comparison against reference instrument |
| PV-V-018 | PV-REQ-026 | Software calculation and reference current comparison |
| PV-V-019 | PV-REQ-027 | VE.Direct tracker mode test |
| PV-V-020 | PV-REQ-028 to 029 | Historical data comparison with VictronConnect |
| PV-V-021 | PV-REQ-030 | Numerical integration test |
| PV-V-022 | PV-REQ-031 | Invalid checksum injection |
| PV-V-023 | PV-REQ-032 to 033 | Data validity and provenance tests |
| PV-V-024 | PV-REQ-034 | Zero-voltage software test |
| PV-V-025 | PV-REQ-035 | Timestamp verification |
| PV-V-026 | PV-REQ-036 | Day counter transition and rollover test |
| PV-V-027 | PV-REQ-037 | Controlled MPPT operating mode test |
| PV-V-028 | PV-REQ-038 | Missing data simulation |
| PV-V-029 | PV-REQ-039 | Zero-power operating scenario test |
| PV-V-030 | PV-REQ-040 to 041 | Installation procedure inspection |
| PV-V-031 | PV-REQ-042 | Cable voltage drop measurement |
| PV-V-032 | PV-REQ-043 | System energy balance analysis |
| PV-V-033 | PV-REQ-044 to 045 | Manufacturer evidence and architecture inspection |
| PV-V-034 | PV-REQ-046 | Irradiance model and operating state analysis |

Photovoltaic characterization involving short-circuit
current or complete current-voltage curves shall use
suitable photovoltaic test equipment and procedures.

Normal system operation shall not depend on deliberate
short-circuiting or exceeding manufacturer ratings.

## 28. Open Points

| ID | Open point | Status |
|---|---|---|
| PV-OP-001 | Obtain detailed manufacturer photovoltaic datasheet | Open |
| PV-OP-002 | Confirm number of photovoltaic cells | Open |
| PV-OP-003 | Confirm internal series and parallel cell configuration | Open |
| PV-OP-004 | Obtain complete I-V characteristic curves | Open |
| PV-OP-005 | Obtain complete P-V characteristic curves | Open |
| PV-OP-006 | Obtain maximum power temperature coefficient | Open |
| PV-OP-007 | Obtain open-circuit voltage temperature coefficient | Open |
| PV-OP-008 | Obtain short-circuit current temperature coefficient | Open |
| PV-OP-009 | Obtain NOCT or NMOT rating | Open |
| PV-OP-010 | Confirm active photovoltaic cell area | Open |
| PV-OP-011 | Confirm manufacturer-rated cell and module efficiency | Open |
| PV-OP-012 | Confirm internal bypass diode configuration | Open |
| PV-OP-013 | Confirm DC output regulation and internal topology | Open |
| PV-OP-014 | Confirm DC output connector polarity | Open |
| PV-OP-015 | Confirm DC output connector current rating | Open |
| PV-OP-016 | Confirm simultaneous USB and DC output behavior | Open |
| PV-OP-017 | Confirm USB power negotiation protocols | Open |
| PV-OP-018 | Confirm maximum combined output power | Open |
| PV-OP-019 | Confirm IP protection rating | Open |
| PV-OP-020 | Confirm permissible outdoor exposure | Open |
| PV-OP-021 | Confirm maximum wind and mechanical load | Open |
| PV-OP-022 | Confirm storage temperature range | Open |
| PV-OP-023 | Confirm maximum series fuse rating | Open |
| PV-OP-024 | Confirm maximum reverse current | Open |
| PV-OP-025 | Measure installed photovoltaic cable length | Open |
| PV-OP-026 | Confirm installed photovoltaic cable cross-section | Open |
| PV-OP-027 | Measure installed cable voltage drop | Open |
| PV-OP-028 | Determine balcony azimuth | Open |
| PV-OP-029 | Determine actual panel inclination | Open |
| PV-OP-030 | Characterize balcony shading throughout the day | Open |
| PV-OP-031 | Obtain seasonal irradiation data for Stuttgart | Open |
| PV-OP-032 | Implement plane-of-array irradiance measurement | Open |
| PV-OP-033 | Implement photovoltaic cell or surface temperature measurement | Open |
| PV-OP-034 | Validate simplified photovoltaic mathematical model | Open |
| PV-OP-035 | Identify single-diode model parameters | Open |
| PV-OP-036 | Characterize low-irradiance MPPT startup | Open |
| PV-OP-037 | Measure actual MPPT efficiency at low photovoltaic power | Open |
| PV-OP-038 | Validate estimated photovoltaic current | Open |
| PV-OP-039 | Compare integrated energy with MPPT historical yield | Open |
| PV-OP-040 | Validate photovoltaic operating state thresholds | Open |
| PV-OP-041 | Characterize photovoltaic curtailment | Open |
| PV-OP-042 | Establish measured winter energy budget | Open |
| PV-OP-043 | Confirm actual battery charging current configuration | Open |
| PV-OP-044 | Confirm series and parallel expansion compatibility | Open |
| PV-OP-045 | Establish validated photovoltaic protection strategy | Open |

## 29. Warranty

### 29.1 Manufacturer Warranty

| Parameter | Value |
|---|---|
| Warranty duration | 18 months |
| Warranty start | Date of purchase |
| Required evidence | Purchase receipt |
| Contact | support@mhpowos.com |
| Website | https://www.mhpowos.com |

### 29.2 Warranty Exclusions

According to the manufacturer manual, the warranty
does not cover:

- Cosmetic defects caused during use.
- Malfunctions resulting from unauthorized disassembly.
- Malfunctions resulting from unauthorized repairs.
- Damage caused by improper handling.
- Damage caused by natural disasters.
- Damage caused by thunderstorms.
- Damage caused by accidents.
- Damage caused by other uncontrollable factors.

### 29.3 Warranty Application

The manufacturer requests:

1. Contact customer service.
2. Provide the purchase receipt.
3. Provide a detailed description of the issue.
4. Submit the requested supporting information.
5. Await confirmation of the proposed warranty solution.

## 30. References

### REF-001 — Photovoltaic Panel User Manual

Manufacturer: MHPOWOS.

Document: 60W Portable Solar Panel User Manual.

Model: MH-SP-008.

Project file:

MHPOWOS-60W_Portable_Solar_Panel_Model_MH-SP-008_User_Manual.pdf

Relevant sections:

- Specifications, PDF page 2.
- Package Contents, PDF pages 2–3.
- Usage Method, PDF page 3.
- Safety Tips, PDF page 4.
- Frequently Asked Questions, PDF pages 4–5.
- Warranty Policy, PDF page 5.

Manufacturer website:

https://www.mhpowos.com

### REF-002 — MPPT Solar Charger Manual

Manufacturer: Victron Energy.

Document: MPPT Solar Charger Manual.

Models: SmartSolar MPPT 75/10 up to 100/20.

Project file:

29694-MPPT_solar_charger_manual-pdf-en.pdf

Relevant sections:

- 1.1 General safety precautions
- 1.2 Wiring safety precautions
- 2.1 Battery voltage, PV voltage and current rating
- 3.2 Outstanding MPPT algorithm
- 3.3 Outstanding conversion efficiency
- 3.4 Extensive electronic protection
- 4.3 PV array
- 4.4 Grounding
- 4.5 Connection overview
- 4.6 Electrical connections
- 5.2.1 Battery settings
- 6.1 Start up
- 6.2 Battery charging
- 6.5 Shutdown and restart procedure
- 7. Monitoring
- 8.3.1 PV voltage too low
- 8.5.6 PV voltage too high
- 8.8.1 PV yield lower than expected
- 8.12.10 Error 38, 39 - PV Input shutdown
- 8.12.11 Error 40 - PV Input failed to shutdown
- 8.12.12 Error 80 to 88 - PV Input shutdown
- 9.1 Technical specifications

### REF-003 — VE.Direct Protocol

Manufacturer: Victron Energy.

Document: VE.Direct Protocol.

Version: 3.34.

Project file:

VE.Direct-Protocol-3.34.pdf

Relevant sections:

- Physical interface
- Serial port configuration
- Message format
- Data integrity
- Supported Text-mode fields
- Detailed field descriptions

Relevant fields:

- VPV
- PPV
- MPPT
- H19
- H20
- H21
- H22
- H23
- HSDS
- CS
- ERR
- OR

### REF-004 — Associated Battery Documentation

Component: DCHOUSE 12.8 V 6 Ah LiFePO4 Battery.

Amazon ASIN: B0CPPBKL16.

Associated project documentation:

battery.md

Relevant parameters:

- Nominal battery voltage.
- Nominal battery capacity.
- Nominal stored energy.
- Charging current limitation.
- Battery charging profile.
- Battery temperature limitations.
- Battery monitoring.
- System energy balance.

## 31. Documentation Assumptions and Limitations

- Manufacturer electrical and mechanical specifications
  are based on the available MHPOWOS MH-SP-008 user manual.

- The detailed photovoltaic cell datasheet is not available.

- The photovoltaic internal electrical topology is not
  documented.

- The internal DC output regulation and USB power
  distribution architecture are not documented.

- The calculated gross-area efficiency of 16.64% is not
  a manufacturer-specified cell or module efficiency.

- The single-diode equivalent circuit is a generic
  photovoltaic model, not a verified manufacturer schematic.

- The photovoltaic temperature coefficients are unknown.

- The I-V and P-V diagrams are conceptual representations
  based on the three documented characteristic points.

- Irradiance-based power calculations assume simplified
  linear behavior and constant temperature.

- Daily energy generation scenarios are hypothetical
  and do not represent measured Stuttgart solar data.

- The illustrative performance ratio of 0.70 is an
  engineering assumption.

- The MPPT efficiency of 98% represents peak efficiency,
  not constant efficiency across all operating conditions.

- The proposed battery charging current limit of 3 A
  has not been verified in the installed MPPT.

- The actual balcony orientation and shading profile
  have not been established.

- The photovoltaic panel's ingress protection rating
  and suitability for permanent outdoor exposure are unknown.

- The proposed state machine describes externally
  observable system behavior.

- The proposed data model, requirements, maintenance
  intervals and verification strategy require review.

- The theoretical multi-panel configurations do not
  establish that the MH-SP-008 supports series or
  parallel connection.

- Manufacturer specifications shall take precedence
  over calculated, inferred or proposed parameters.

- TBD means To Be Determined.