// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRORC03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRORC03~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #33546 /* ~No kill, no kill!~ */
  IF ~~ THEN REPLY #33547 /* ~Fine, we'll just drag you into another room and kill you.~ */ GOTO 2
  IF ~~ THEN REPLY #33548 /* ~Oh, don't beg. Begging just makes me ill. ~ */ GOTO 2
  IF ~~ THEN REPLY #33549 /* ~And why, pitiful creature, should I let you live?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.1
  SAY #33550 /* ~I tell you secrets! Things about place you not know! You get good secret here, I tell you!~ */
  IF ~~ THEN REPLY #33557 /* ~Then cease your whining and speak!~ */ GOTO 4
  IF ~~ THEN REPLY #33558 /* ~You have nothing I wish to know! Die as you should! ~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #33551 /* ~I beg! I beg! Let me go live!~ */
  IF ~~ THEN REPLY #33552 /* ~Fine! Just get out of my sight! Worthless wretch!~ */ GOTO 3
  IF ~~ THEN REPLY #33554 /* ~I defy you to give me a reason why I should let you live!~ */ GOTO 1
  IF ~~ THEN REPLY #33555 /* ~No one lives when <GABBER> goes orc-stomping!~ */ DO ~EscapeArea()
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0
  SAY #33553 /* ~Words no hurt. I just scared of you sticks and stones. I run go now.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #33556 /* ~Firkraag run the place! He hidey-hide in special place with Garren child. He wait in dere for yous to comes.~ */
  IF ~~ THEN REPLY #37434 /* ~This is a waste of time. Out of my way, worthless creature.~ */ GOTO 3
  IF ~~ THEN REPLY #37435 /* ~I know this already, fool. You have told me nothing of value. Die as you should!~ */ GOTO 5
  IF ~~ THEN REPLY #37436 /* ~More! I would know more of this place! Tell me what defenses Lord Jierdan has!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.2 4.1 6.1
  SAY #37433 /* ~Gaaah! Run and scaredy-hide! Run!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #37437 /* ~Defenses? Lord Firkraag no need defenses. You silly to think so. We hunt the feed an' guard the home, but he not need us protect him. ~ */
  IF ~~ THEN REPLY #37438 /* ~Then I will destroy the overconfident fool. He should have prepared for me.~ */ GOTO 7
  IF ~~ THEN REPLY #37439 /* ~Then he will not mind when I kill you all to make my point!~ */ GOTO 5
  IF ~~ THEN REPLY #37440 /* ~Then I shall be especially careful when I face him. He sounds sure of himself.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #37441 /* ~Prepare? Oh, he not need prepare. You go and fight, you will die. I go other way so I not accidentally killed too. I go now. I go fast.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #37442 /* ~He sure you gonna die. Me sure too. Me sure I should run other way so I not killed too by accident. He get mad, bad things happen.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
