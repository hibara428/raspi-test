from gpiozero import Button, LED
from signal import pause

PIN_A = 17
PIN_B = 27
PIN_OUT = 22

button_a = Button(PIN_A, pull_up=False)
button_b = Button(PIN_B, pull_up=False)
led = LED(PIN_OUT)

def update():
    if button_a.is_pressed and button_b.is_pressed:
        led.on()
    else:
        led.off()

button_a.when_pressed = update
button_a.when_released = update
button_b.when_pressed = update
button_b.when_released = update

pause()
