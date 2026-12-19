// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BILL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BILL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20583 /* ~Just a scratch or two here and there. Nothing a day or two of rest won't cure.~ */
  IF ~~ THEN REPLY #20584 /* ~I... I think so. Rather a close call there. ~ */ GOTO 1
  IF ~PartyHasItem("MISC78")
~ THEN REPLY #20585 /* ~Good, I am so glad... you IDIOT! What were you thinking?! You could have been killed! An arrow can pierce the heart or the eyes while you stand like a pincushion!~ */ GOTO 2
  IF ~~ THEN REPLY #20586 /* ~It was a risk I had to take. I couldn't let him hurt you.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20587 /* ~I... I suppose. I didn't think about it at the time. I just wanted you safe.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20588 /* ~I thought he was bluffing, but I would rather risk myself than you on such a bet.~ */
  IF ~~ THEN DO ~OpenDoor("DOOR0108")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #20589 /* ~Don't you EVER do something that stupid again, you hear me? Not in a thousand seasons! I lost... I lost...~ */
  IF ~~ THEN EXIT
END
