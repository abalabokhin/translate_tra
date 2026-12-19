// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSCOLL.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSCOLL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #89794 /* ~You! You—have one?! I have traveled far and wide, from Luiren to the Ten Towns, in search of mechanical birds. That tinny melody, that artificial chirrup! That could only belong to a very fine specimen. May I see?~ [OH89794] */
  IF ~~ THEN EXTERN ~NEERA25J~ 146
END

IF ~~ THEN BEGIN 1 // from:
  SAY #89797 /* ~Ah, yes! That is a wondrous example. A finch, is it? Perhaps an ouzel or throstle?~ [OH89797] */
  IF ~~ THEN GOTO 2
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 20
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #89801 /* ~And what a strange mechanism it has! It is magical, certainly—but a very strange magic. This bird is quite extraordinary! I must have it! I am an honest man, and I could not stand to let you part with this treasure for less than what it is worth. Will you sell me the bird for 100,000 gold pieces?~ [OH89801] */
  IF ~~ THEN REPLY #89802 /* ~I can't part with it. It was a gift from a friend.~ */ GOTO 3
  IF ~~ THEN REPLY #89804 /* ~One hundred THOUSAND—? I'd like to sell you the bird. I mean, I really, REALLY would. But... no. I cannot accept your offer.~ */ GOTO 3
  IF ~~ THEN REPLY #89806 /* ~Sold, sold, and sold!~ */ DO ~TakePartyItemNum("OHNMBIRD",1)
DestroyItem("OHNMBIRD")
GiveGoldForce(100000)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #89807 /* ~I cannot fault you—it is a fantastic specimen. You are a lucky <PRO_MANWOMAN>. Very well, traveler. I go where the wind takes me.~ [OH89807] */
  IF ~~ THEN EXTERN ~NEERA25J~ 147
  IF ~  OR(2)
Global("NeeraRomanceActive","GLOBAL",1)
Global("NeeraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~NEERA25J~ 148
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #89819 /* ~Thank you, traveler, thank you! You have made me very happy. Do not worry; she flies to a happy home. Now I must be off—I go where the wind takes me.~ [OH89819] */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~NEERA25J~ 152
END
