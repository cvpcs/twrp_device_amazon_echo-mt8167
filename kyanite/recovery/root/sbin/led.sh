#!/sbin/sh

LED_DEV=/sys/bus/i2c/devices/2-002d
LED_COUNT=1

led_show() {
    _frame=$(printf '%02x%02x%02x00000000000000000000' $3 $1 $2)
    echo "solid ${_frame}" > ${LED_DEV}/leds/aw9120_led/echoux
}
