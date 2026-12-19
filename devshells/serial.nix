_: {
  perSystem = { pkgs, ... }: {
    devshells.serial = {
      autoOpen = false;
      packages = with pkgs; [
        picocom
        tio
        minicom
        usbutils
      ];
      enterShell = ''
        echo "Serial console devshell ready."
        echo
        echo "Radxa ZERO 3E debug UART: UART2_M0, 1500000n8"
        echo "  adapter GND -> board GND (pin 6 or 9)"
        echo "  adapter TXD -> board RXD (pin 10)"
        echo "  adapter RXD -> board TXD (pin 8)"
        echo "Leave the adapter 5V and 3V3 pins disconnected."
        echo
        echo "Find the adapter with: lsusb; ls -l /dev/ttyUSB*"
        echo "Connect with: tio -b 1500000 /dev/ttyUSB0"
        echo "Or:           picocom -b 1500000 /dev/ttyUSB0"
      '';
    };
  };
}
