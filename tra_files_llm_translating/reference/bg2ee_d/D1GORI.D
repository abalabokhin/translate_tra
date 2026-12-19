// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : D1GORI.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~D1GORI~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #66206 /* ~Her task was to slay her own child, sacrifice her babe upon the bloodiest of altars.~ [D1GORI01] */
  IF ~~ THEN EXTERN ~D1MOTH~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66208 /* ~But I and several of my colleagues had discovered the location of this temple. We attacked and stopped your mother from performing the sacrifice.~ [D1GORI02] */
  IF ~~ THEN EXTERN ~D1MOTH~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66210 /* ~They were many, and their magic was strong. We had little time. I killed the priestess...~ [D1GORI03] */
  IF ~~ THEN EXTERN ~D1MOTH~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66212 /* ~I rescued you and fled from the temple even as many other Bhaalspawn babes died.~ [D1GORI04] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut217d")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66214 /* ~Yes. Not all the Bhaalspawn children died that night. I saved the only one I could.~ [D1GORI05] */
  IF ~~ THEN EXTERN ~D1SAREV~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #66216 /* ~I chose you, <CHARNAME>. I could not save both of you.~ [D1GORI06] */
  IF ~~ THEN EXTERN ~D1SAREV~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #66218 /* ~It could have been either of you. There was only time to choose one.~ */
  IF ~~ THEN EXTERN ~D1SAREV~ 3
END

IF ~~ THEN BEGIN 7 // from:
  SAY #66220 /* ~It was a choice made in a second. It haunted me forever, for I never knew what became of the child.~ */
  IF ~~ THEN EXTERN ~D1SAREV~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #66222 /* ~Yes, the child alone knew of the Bhaalspawn I hid. The child was Sarevok.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut217e")
~ EXIT
END
