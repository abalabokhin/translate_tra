// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAMES5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAMES5~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #19330 /* ~What do you know of his plans?~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19331 /* ~You don't sound like you like Tolgerias very much.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~PartyGoldGT(1)
~ THEN REPLY #19333 /* ~How should I know? Go talk to the herald if you wish. I think his name is Llarsh, or something like it.~ */ DO ~TakePartyGold(2)
~ GOTO 2
  IF ~~ THEN REPLY #19342 /* ~I am <CHARNAME>, and I would like to know what you're doing here.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19335 /* ~Fool! You cannot betray the Cowled Wizards and expect to live!~ */
  IF ~~ THEN DO ~GiveGoldForce(2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19336 /* ~Thou hast created me in HER image, but I am not HER! I am not! And I shall ne'er let thee touch me again! No more death to rise again, not her!~ */
  IF ~~ THEN DO ~GiveGoldForce(4)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 5.0 5.1
  SAY #19337 /* ~Hold! You will tell me who you are at once!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 5.2
  SAY #19343 /* ~I'll tell you nothing, wizard!~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 5 // from:
  SAY #19444 /* ~No. Actually, I'll be leaving again.~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19445 /* ~I thank you for helping me this way. I am nervous about the possibility of facing my ancestor, not to mention the Cowled Wizards, but it must be done if I am to have peace.~ */ DO ~TakePartyGold(1)
~ GOTO 3
  IF ~PartyGoldGT(1)
~ THEN REPLY #19446 /* ~Bastard and traitor! As you wish! You'll not find Valygar a sitting target!~ */ DO ~TakePartyGold(2)
~ GOTO 3
  IF ~~ THEN REPLY #19447 /* ~The sanctity of the mistress's room has been violated. The intruders will die!~ [ZOMBI03] */ GOTO 4
END
