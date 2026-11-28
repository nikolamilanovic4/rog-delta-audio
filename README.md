# ROG Delta S Wireless Audio Fix for Linux

A systemd user service that configures the ASUS ROG Delta S Wireless headset when your Linux user session starts. It selects the headset's digital stereo output and sets the headset as your default audio output and microphone.

## What the service does

1. Starts after PipeWire, PipeWire Pulse, and WirePlumber, then waits two seconds before configuring audio.
2. Switches the headset to analog stereo with mono input, unmutes its analog output, and sets that output to **100% volume**.
3. Switches to digital stereo (IEC958) with mono input and makes the headset's digital output and mono microphone the defaults.

## Requirements

- Linux with a systemd user session, PipeWire, PipeWire Pulse, and WirePlumber.
- `pactl` at `/usr/bin/pactl`.
- The ROG Delta S Wireless receiver available when the service runs.

The unit uses the device ID `usb-Generic_ROG_DELTA_S_WIRELESS_20121120222026-00`. With your receiver connected, use `pactl list short cards` to check the ID. If yours differs, replace the USB device ID throughout `rog-delta-audio.service` before installing. Use `pactl list cards` to check the profile names if your system reports different ones.

## Install

From the project directory, run this as your regular user.

```bash
./install.sh
```

The installer creates `~/.config/systemd/user` (or `$XDG_CONFIG_HOME/systemd/user` when set), copies the service there, reloads the systemd user manager, and enables the service for future user sessions. Run it again after editing the unit to install the updated copy.

To apply the fix in your current session or retry after reconnecting the receiver, run.

```bash
systemctl --user restart rog-delta-audio.service
```

To see service status and logs, run.

```bash
systemctl --user status rog-delta-audio.service
journalctl --user -u rog-delta-audio.service -b
```

## Uninstall

```bash
systemctl --user disable --now rog-delta-audio.service
rm -- "${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/rog-delta-audio.service"
systemctl --user daemon-reload
```
