// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDUELC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDUELC~

IF ~~ THEN BEGIN 0 // from:
  SAY #46071 /* ~Gentlemen, if you please? I have three other duels to govern today, and I haven't time for the particulars of each.~ */
  IF ~~ THEN EXTERN ~PPDUEL1~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46076 /* ~Then bring your weapons to bear, gentlemen. I will duly record the outcome and prevent any investigation of impropriety.~ */
  IF ~~ THEN EXTERN ~PPDUEL2~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46107 /* ~Well sported, sir. I shall have Desharik apprised of the results.~ */
  IF ~~ THEN DO ~ActionOverride("ppduel1",EscapeArea())
ActionOverride("ppduel2",EscapeArea())
EscapeArea()
~ EXIT
END
