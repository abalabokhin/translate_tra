// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRMUR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRMUR01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #54619 /* ~...and as such, a sentence of death has been imposed on you, Claire.~ */
  IF ~~ THEN EXTERN ~PIRMUR10~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54620 /* ~Silence! The punishment is severe and immediate. An example shall be made of you as was made of your... "husband" Sanik. I should think that...~ */
  IF ~~ THEN EXTERN ~PIRMUR07~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54622 /* ~Hmmm, so we do. Who are you, <PRO_MANWOMAN>? Where are my useless guards?~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Yoshimo")~ THEN REPLY #54623 /* ~They are indisposed. I need to speak with the girl, Claire. Allow me to do so, and you shall live.~ */ GOTO 3
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Yoshimo")~ THEN REPLY #54624 /* ~Lady Galvena! Your days of enslaving these courtesans are over. The guild is finished, and you must pay for your crimes.~ */ GOTO 4
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Yoshimo")~ THEN REPLY #54625 /* ~I do believe that I have entered the wrong room. Excuse me.~ */ GOTO 6
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 192
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZYJ~ 170
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 119
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 93
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #54626 /* ~The girl is soon to be dead and, regardless, is my property. You have no claim on her.~ */
  IF ~~ THEN REPLY #54627 /* ~I need some information from her. Take her back when I have learned if she knows anything of use.~ */ GOTO 4
  IF ~~ THEN REPLY #54631 /* ~People are not property. Free her or face my wrath!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0 3.1
  SAY #54628 /* ~How bold! Vadek, what do you make of this?~ */
  IF ~~ THEN EXTERN ~PIRMUR07~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #54630 /* ~Well put! I would say that a lesson in humility is in order. Vadek, begin the lesson.~ */
  IF ~~ THEN EXTERN ~PIRMUR07~ 2
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #54632 /* ~I should hardly be able to face my employees if I allowed intruders to escape unscathed. Vadek, kill the intruder!~ */
  IF ~~ THEN EXTERN ~PIRMUR07~ 2
END
