from evdev import InputDevice, UInput, ecodes as ec


def filtered(events):
    released = {}
    suppressed = set()
    for event in events:
        button = event.code
        if event.type == ec.EV_KEY and button in (ec.BTN_SIDE, ec.BTN_EXTRA):
            now = event.sec * 1_000_000 + event.usec
            if event.value == 0:
                released[button] = now
                if button in suppressed:
                    suppressed.remove(button)
                    continue
            elif event.value == 1 and 0 <= now - released.get(button, -50_000) < 50_000:
                suppressed.add(button)
            if button in suppressed:
                continue
        yield event


if __name__ == "__main__":
    path = "/dev/input/by-id/usb-Logitech_USB_Receiver-if02-event-mouse"
    mouse = InputDevice(path)
    if mouse.name != "Logitech G502":
        raise SystemExit(f"Unexpected device: {mouse.name}")
    try:
        with (
            UInput.from_device(mouse, name="G502 debounced") as output,
            mouse.grab_context(),
        ):
            print("Filtering G502 side buttons. Ctrl+C to stop.")
            for event in filtered(mouse.read_loop()):
                output.write_event(event)
    except KeyboardInterrupt:
        pass
    finally:
        mouse.close()
