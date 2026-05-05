import gpiozero
import time

LED_PIN = 23

led = gpiozero.DigitalOutputDevice(LED_PIN)

while True:
    led.on()
    time.sleep(1)
    led.off()
    time.sleep(1)
