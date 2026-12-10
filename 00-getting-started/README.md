# 00 Getting Started

This chapter introduces the smallest useful MCode files. Read `001` through
`004` in order: each example adds one small circuit idea and explains new
syntax where it first appears.

## Install (three steps, one command each)

1. **Install `mcc`.** Download the release archive for your platform from the
   repository's release page, then:

   ```bash
   tar -xzf mcc-<version>.<batch>-<target>.tar.gz
   cd mcc-<version>.<batch>-<target>
   ./install.sh   # verifies the shipped checksums first
   ```

   From source instead: `cargo build --release` in the mcc checkout, then
   `sudo ln -sf "$(pwd)/target/release/mcc" /usr/local/bin/mcc`. Verify with
   `command -v mcc`.

2. **Install the `mcode` basic library.** The examples resolve `DC.SRC`,
   resistors, LEDs and the standard interfaces through it; without it the
   first check reports unresolved names.

   ```bash
   git clone <mcode repository> && cd mcode && ./cp.sh
   # copies the library to ~/.mcode/mcode — the default system root
   ```

   `~/.mcode` is the data root mcc reads by default. If you keep libraries
   elsewhere, point `MCC_SYSTEM_ROOT` at the parent directory that contains
   the `mcode` library. `mcc lib list` shows what is installed;
   `mcc lib install --from <file>.mcl` adds an archive.

3. **Run the first example.** From this chapter's directory:

   ```bash
   mcc check 001-power-net.mc     # expect: no errors
   ```

   Then read on — every example is one small file with its explanation beside
   it. The [toolchain map](../docs/toolchain/index.md) says what each layer
   (compiler, libraries, editor extension, workbench) does for you.

Run all commands from the `mc-examples` directory. `MCC_SYSTEM_ROOT` points MCC
to the parent directory that contains the `mcode` library.

<!-- #region _001-power-net -->
## 001 Power Net

`001-power-net.mc` creates a 5 V source and names its positive and ground nets.
It introduces the basic shape of a runnable MCode file:

```mc
module main
{
    io GND
    io V5V

    DC.SRC PWR(5V, 500mA)
    PWR.1 -> V5V
    PWR.2 -> GND
}
```

- `//` starts a line comment.
- `module main` declares the entry module that MCC runs. `{` and `}` delimit
  its body; indentation is for readability.
- `io V5V` and `io GND` explicitly declare named bidirectional connection
  points in the module. A name alone does not establish a voltage or a ground
  contract; the source pins and wiring establish the circuit connections.
- `DC.SRC` is the `SRC` component type in the `DC` namespace. `PWR` is this
  source instance's local name.
- `(5V, 500mA)` supplies positional arguments. `V` and `mA` are physical unit
  suffixes, and the comma separates arguments.
- `PWR.1` selects physical pin 1 of `PWR`. The dot selects a member of an
  instance.
- `->` connects its left and right operands. `V5V` and `GND` give readable names
  to the two electrical nodes.

Pin 1 of `DC.SRC` is positive and pin 2 is ground, so the two connection
statements create the expected supply rails.

```bash
eval "$(../mcc/scripts/mcc-slot.sh)"
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/001-power-net.mc --lib mcode --pass1 --pass2
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/001-power-net.mc --lib mcode --viz -o 00-getting-started/001-power-net.html
```

<!-- #endregion _001-power-net -->

<!-- #region _002-resistor-led -->
## 002 Resistor LED

`002-resistor-led.mc` places a resistor and LED in series across the source.
`RES R_LIMIT(330R, 50V)` uses Ωs (`R`) and a voltage rating; `LED
D_STATUS(2V, 20mA)` supplies the LED forward voltage and current. A connection
may contain several operands:

```mc
PWR.1 -> R_LIMIT -> D_STATUS -> PWR.2
```

For ordinary two-pin components, a bare instance in a chain enters one pin and
leaves the other. The current path is therefore source positive, resistor, LED,
then source ground. The library pin order also places the LED anode toward the
resistor and its cathode toward ground.

```bash
eval "$(../mcc/scripts/mcc-slot.sh)"
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/002-resistor-led.mc --lib mcode --pass1 --pass2
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/002-resistor-led.mc --lib mcode --viz -o 00-getting-started/002-resistor-led.html
```

<!-- #endregion _002-resistor-led -->

<!-- #region _003-decoupling-capacitor -->
## 003 Decoupling Capacitor

`003-decoupling-capacitor.mc` places a 100 nF capacitor directly across a
3.3 V source. `CAP` is a two-pin capacitor and `nF` means nanofarads. Unlike the
series LED path, this chain describes a shunt component from the supply rail to
ground.

```bash
eval "$(../mcc/scripts/mcc-slot.sh)"
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/003-decoupling-capacitor.mc --lib mcode --pass1 --pass2
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/003-decoupling-capacitor.mc --lib mcode --viz -o 00-getting-started/003-decoupling-capacitor.html
```

<!-- #endregion _003-decoupling-capacitor -->

<!-- #region _004-button-pull-up -->
## 004 Button Pull-Up

`004-button-pull.mc` models a normally-high button input. The resistor pulls
`BUTTON_IN` toward `V3V3`; pressing the normally open switch connects that node
to `GND`.

```mc
V3V3 -> R_PULL -> BUTTON_IN
BUTTON_IN -> SW_USER.COM
SW_USER.NO -> GND
```

This is the first named intermediate signal. Repeating `BUTTON_IN` joins the
resistor and switch statements at one electrical node. `SW_USER.COM` and
`SW_USER.NO` use descriptive pin members: `COM` is the switch common pin and
`NO` is the normally open contact.

```bash
eval "$(../mcc/scripts/mcc-slot.sh)"
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/004-button-pull.mc --lib mcode --pass1 --pass2
MCC_SYSTEM_ROOT="$(cd .. && pwd)" "$MCC_BIN" --local parse 00-getting-started/004-button-pull.mc --lib mcode --viz -o 00-getting-started/004-button-pull.html
```

<!-- #endregion _004-button-pull-up -->
