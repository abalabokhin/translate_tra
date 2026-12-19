// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DROWWA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DROWWA~

IF ~~ THEN BEGIN 0 // from:
  SAY #8385 /* ~Vendui! Kyone! Valsharen ilythiiri vel'xundussa magthere Jeggred Khalazza. Vel'uss phuul nind?~ */
  IF ~~ THEN EXTERN ~None~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8386 /* ~Kul'gobussen? Nelgeth ussa. Lolth tlu malla! Siltrin whol lil linth'elen! Ha-ha!~ */
  IF ~~ THEN EXTERN ~None~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8430 /* ~Lil waela lueth waela ragar brorna lueth wund nind, kyorlin elghinn! Lolth kyorl dos! (The drow then casts a spell that transports the entire party to the council room of Imrae.)~ */
  IF ~~ THEN EXIT
END
