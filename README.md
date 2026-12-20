# Nine-Segment VFD SAO

I found a pile of nine-segment IV-3 VFDs (made by Gazotron in Ukraine) on eBay for cheap and decided it would be cool to build an SAO around them.

This SAO uses a flex PCB with integrated stiffener to avoid the usual VFD hassle of turning 90º via adapters or careful lead-bending.

In the interest of cost-optimization, I designed around the CH32V003 and a batch of cheap Microchip (Supertex) HV6810 high-voltage shift registers I got off Aliexpress. Those latter shift registers were very clearly used/salvaged with the markings re-lasered on top but they work just fine and are a lot cheaper than buying new.

## Ordering

This flex PCB was designed around being manufactured at JLCPCB since they have an option to add a stiffener. I ordered it as a 0.2mm flex PCB with a 0.8mm stiffener. The stiffener is described on the User.Comments layer, but I renamed the gerber output to be `-Stiffener.gbr`. JLCPCB seems to understand this.

Parts you'll need:

| Ref. Des. | Description | Package | Recommended Source |
|-----------|-------------|---------|-|
| C1, C2 | 1uF decoupling | 0603 | |
| D1 | 1N5819WS boost Schottky | SOD-323 | |
| J1 | 2x3 SAO box header | through-hole | |
| L1 | 10uH boost inductor | 0603 | |
| R1 | 56-Ohm filament resistor | 0603 | |
| R2 | 150k feedback resistor | 0603 | |
| R3 | 10k feedback resistor | 0603 | |
| SW1 | SPDT switch to disable filament and boost converter | PCM12 | |
| U1 | Supertex HV6810 shift register | SOIC-20W | Aliexpress |
| U2 | CH32V003J4M4 MCU | SOIC-8 | Aliexpress |
| U3 | AP3012 boost converter | SOT23-5 | |
| VFD1 | IV-3 VFD (nine-segment) | | eBay |

If it's hard to find the nine-segment version, there is an `#ifdef` in the code that can handle a seven-segment IV-3. I als suspect (but have not verified) that the eight-segement IV-2s that have started popping up on eBay would be happy here as well.

You'll also want to 3D-print the rectangular housing (I used PETG) and the VFD collar ("tombstone"; I used TPU here.

## Assembly

Tape the flex PCB down to a flat surface and solder on all the SMD components. Turn the PCB over and solder the switch on (or just jumper it if you don't want the switch).

Straighten the leads of your VFD and feed them through the holes in the stiffener. Note that there is a missing/short lead on the VFD tube itself; this lines up with the missing hole in the PCB. Solder the leads in once you've got it about as far down as it goes. I typically leave 3-4mm of space.

Apply double-stick tape to the upper portion of the rectangular housing and stick the PCB to it, using the switch for alignment.

Slide the through-hole box header up from the back side of the housing, sandwiching the plastic of the housing between the header plastic and the PCB. Solder it on carefully, avoiding melting the housing sides.

Slide the TPU collar down over the top of the VFD. Having the top just under the black "cap" of the VFD works pretty well empirically.

Fold the VFD up so that the collar slides into the notches in the housing. Optionally you can glue the collar in place with some rubberized superglue, but I find that it says put pretty well.

For V2 housing only: slide a strip of 0.2mm-thick fiberglass (0.6mm wide) into the slot over the header's solder joints and cut it off flush with the sides of the housing. Should also not need any glue in my experience.

## Programming

GPIO1 on the SAO header is the SWD data pin for the CH32. You can program it with a LinkE or funprog or even the Hackaday Supercon 8 badge. 

To build the firmware, you'll need to `git submodule update --init` and then just `cd` into `code/vfd-sao` and run `make`. Thanks to `ch32fun` this is pretty darn painless although you may need to build a custom `minichlink` depending on what programmer you are using.

## Usage

Run off 3.3V; 5V makes the filament glow orange-hot, which may be worse for it long-term. I2C commands are documented at the top of `vfd-sao.c`.
