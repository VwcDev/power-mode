# power-mode

Switch Windows power plans from the command line and unlock the hidden Ultimate Performance plan.

Switches power plans in one word, and unlocks the Ultimate Performance plan that Windows hides on most machines. It reuses an existing Ultimate plan instead of creating a new copy every time.

## Usage

```
power-mode list
power-mode high
power-mode ultimate
power-mode balanced
power-mode saver
```

## Notes

- Ultimate Performance can be blocked on some Home editions.
- On laptops, Balanced is usually the right choice on battery.

## Install

Download `power-mode.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
