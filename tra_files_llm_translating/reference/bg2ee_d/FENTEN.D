// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FENTEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FENTEN~

IF ~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15153 /* ~Hey there, big fella. Why don't ye put yer feet to a rest an' lets me buy ye a drink, aye?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15154 /* ~<CHARNAME> decides if I enjoy my spirits. Such friendly froth sometimes makes me dizzy, but I thank you for the offer. So does Boo.~ */
  IF ~~ THEN DO ~~ JOURNAL #15751 /* ~Inside the asylum

Lonk the Sane seemed surprised by the fact that I knew of Irenicus. He told me that "he sees everybody." It doesn't sound like Irenicus is an inmate.~ */ EXIT
END

IF ~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 2 // from:
  SAY #15159 /* ~Ahhh, lass, ye're a sight fer old eyes, lovely as ye are. Mayhap ye'll sit with a lonely man?~ */
  IF ~~ THEN DO ~~ JOURNAL #15752 /* ~Inside the asylum

I finally found Imoen, but she has changed somehow. If she wasn't troubled before she came here, she certainly is now. What has happened to her?! And where is Irenicus in all of this?!~ */ EXIT
END

IF ~PartyHasItem("MISC12")
~ THEN BEGIN 3 // from:
  SAY #15160 /* ~Glut~ */
  IF ~~ THEN DO ~TakePartyItemAll("MISC12")
GiveGoldForce(250)
~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #15161 /* ~Glut~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 5 // from:
  SAY #15162 /* ~Igarol~ */
  IF ~~ THEN DO ~~ EXIT
END
