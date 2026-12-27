# Automatizacion de la luz del teclado

Programa de terminal en Swift que contorla la luz del teclado de una Macbook.

Lo hice porque no me gusta gastar mucha bateria en la luz del teclado, entonces hice que se encendiera solo cuando esta conectada a la corriente.

## Requisitos

-Una macbook lol

-Compilador de Swift

Probado por ultima vez en una Macbook Air M4 con macOS Golden Gate 27.2.1.

## Uso

```bash
swiftc luzteclado.swift -o luzteclado
./luzteclado 100
./luzteclado 0
```

El número es el porcentaje de brillo, yo elegí ponerlo al máximo cuando se conecta pero puedes cambiarlo a tu gusto.

## Automatización

En la app de Atajos, crea dos automatizaciones cuando la mac sea conectada a la corriente, y otra para cuando se desconecte. Seguido conecta un bloque de terminal (ejecutar script de shell) y pega el siguiente comando:
``` /Users/tú/bin/luzteclado 0 ```

## Cómo funciona

Usa CoreBrightness que es un framework privado de Apple. El programa lo carga mientras corre, busca el teclado y le envía el nivel de brillo. Como no está documentado, cualquier actualizacion de macos podria hacer que deje de funcionar. ¬n¬