# Solar PV MPPT using MATLAB

## Project Overview

This project presents a **MATLAB-based simulation of a Solar Photovoltaic (PV) Maximum Power Point Tracking (MPPT)** system using the **Perturb and Observe (P&O)** algorithm.

A simplified mathematical PV model is used to calculate the PV voltage, current, and power. The P&O algorithm tracks the operating point toward the **Maximum Power Point (MPP)**. The project also includes an ideal **DC-DC Boost Converter duty-cycle calculation**.

## Objectives

- Model the basic characteristics of a Solar PV system.
- Calculate PV power using **P = V × I**.
- Determine the Maximum Power Point.
- Implement the **Perturb and Observe (P&O)** MPPT algorithm.
- Study the effect of solar irradiance on PV output power.
- Calculate the ideal Boost Converter duty cycle.
- Visualize the simulation results using MATLAB graphs.

## Tools Used

- **MATLAB**
- **MATLAB Script**

##  PV Model

A simplified mathematical model is used to represent the Solar PV characteristics.

The PV power is calculated using:

**P = V × I**

The program calculates the power for different PV voltages and identifies the voltage and current corresponding to the maximum power.

##  P&O MPPT Algorithm

The **Perturb and Observe** algorithm works by slightly changing the PV operating voltage and observing the change in power.

- If the power increases, the algorithm continues in the same direction.
- If the power decreases, the direction is reversed.
- The process continues until the operating point approaches the Maximum Power Point.

##  Irradiance Test

The project also demonstrates the effect of solar irradiance on PV output power.

| Irradiance | MPPT Voltage | Maximum Power |
|---|---:|---:|
| 1000 W/m² | 23.10 V | 76.98 W |
| 600 W/m² | 23.10 V | 46.19 W |

The simulation shows that reducing irradiance reduces the available PV power.

## 🔌 Boost Converter

An ideal Boost Converter duty cycle is calculated using:

**D = 1 − (Vin / Vout)**

For the demonstrated case:

- **Input Voltage:** 23.10 V
- **Output Voltage:** 48 V
- **Duty Cycle:** 51.87%

> Note: The current project calculates the ideal duty cycle only. It does not simulate the complete switching operation of a Boost Converter.

##  Results

### PV Power Curve

The PV power curve shows the relationship between PV voltage and output power.

![PV Power Curve](PV_Power_Curve.png)

### MPPT Tracking

The following graph shows the P&O algorithm tracking the PV operating point toward the maximum-power region.

![MPPT Tracking](MPPT_Tracking_Results.png)

## 📁 Project Files

```text
solar-pv-mppt-matlab/
│
├── main_MPPT.m
├── PV_Power_Curve.png
└── MPPT_Tracking_Results.png
```

### `main_MPPT.m`
Contains the MATLAB implementation of the PV model, MPPT algorithm, irradiance calculation, Boost Converter duty-cycle calculation, and result plots.

### Result Images
The PNG files contain the simulation graphs generated from MATLAB.

## Future Improvements

- Develop a more realistic Solar PV model.
- Implement a complete Boost Converter in MATLAB/Simulink.
- Add PWM generation and switching simulation.
- Compare P&O with other MPPT algorithms.
- Test the system with changing irradiance and temperature.

