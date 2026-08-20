# RadioMaster Pocket USB Wake

Wake a **RadioMaster Pocket** without installed batteries on Linux by sending the same STM32 DFU “leave / jump to app” control-transfer sequence that Betaflight Configurator's **Exit DFU mode** button uses.

This is useful when the radio receives USB power and appears as `0483:df11 STMicroelectronics STM Device in DFU Mode`, but EdgeTX does not boot by itself.

## Status

Tested on Linux with a RadioMaster Pocket in STM32 DFU mode.

## Requirements

- Linux
- Python 3
- `libusb-1.0`
- A real USB-C data cable
- The **top USB-C port** on the RadioMaster Pocket

Optional fallback method:

- `dfu-util`

Arch / CachyOS:

```bash
sudo pacman -S python libusb dfu-util usbutils
```

Debian / Ubuntu:

```bash
sudo apt install python3 libusb-1.0-0 dfu-util usbutils
```

## Install

```bash
git clone <repo-url>
cd radiomaster-pocket-usb-wake
sudo ./install.sh
```

This installs:

- `/usr/local/bin/radiomaster-pocket-usb-wake`
- `/etc/udev/rules.d/99-radiomaster-pocket-usb-wake.rules`

Then unplug/replug the radio.

## Use

```bash
radiomaster-pocket-usb-wake
```

When the script tells you to, **hold the physical power button** on the radio and keep holding it until the EdgeTX screen lights up.

After EdgeTX boots, choose:

```text
USB Joystick / HID
```

### First boot: transmitter battery warning

Because the radio is running without batteries, EdgeTX may repeatedly play a low battery warning such as:

```text
Transmitter battery low
```

To silence it, lower the radio volume in EdgeTX:

1. Press `SYS`.
2. Press `PAGE` three times to reach the radio setup page with audio settings.
3. Scroll to `Volume`.
4. Turn the volume down.

Then check Linux sees the joystick:

```bash
lsusb
ls /dev/input/by-id/
```

## Options

Set options via environment variables:

```bash
COUNTDOWN=5 radiomaster-pocket-usb-wake
TIMEOUT=30 radiomaster-pocket-usb-wake
METHOD=raw radiomaster-pocket-usb-wake
```

Methods:

- `METHOD=raw` — default; sends the exact Betaflight-style USB DFU control transfers
- `METHOD=leave` — fallback using `dfu-util -s 0x08000000:leave`
- `METHOD=reset` — USB reset only
- `METHOD=detach` — DFU detach + USB reset fallback

## Troubleshooting

### The script cannot find `0483:df11`

Check:

- top USB-C port, not bottom charging port
- real data cable
- radio is plugged in before running the script

Run:

```bash
lsusb | grep -i '0483:df11\|stm'
```

### Permission error

Install the udev rule:

```bash
sudo ./install.sh
```

Then unplug/replug the radio. The script can also retry via `sudo` for the raw USB transfer.

### EdgeTX boots but Liftoff/Steam does not see the controller

- Choose `USB Joystick / HID` on the radio
- Restart Steam/Liftoff after the radio boots
- Check:

```bash
ls /dev/input/by-id/
```

## Uninstall

```bash
sudo ./uninstall.sh
```

## Safety

This tool does not flash firmware. It only sends DFU control transfers to leave STM32 DFU mode and jump to the application at `0x08000000`.

Use at your own risk.
