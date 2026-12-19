// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAQUAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAQUAT~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #30696 /* ~Ahhh, good business to you, my <LADYLORD>! My name is Quataris... might you be interested in some artwork? A painting to add style to your abode? ~ */
  IF ~~ THEN REPLY #30698 /* ~I don't think so. Nothing here really suits my taste.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30700 /* ~Well, I am afraid that I am only a purveyor of fine works of art. If you are not a customer of refinement and wealth, then you have no interest in being here, I am sure. Good business to you.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN 2 // from:
  SAY #30703 /* ~I am sorry, friend... I see there is nothing here to interest you. If you ever run across any... spare... works of art, I am always happy to buy. Otherwise, good business to you.~ */
  IF ~~ THEN EXIT
END
