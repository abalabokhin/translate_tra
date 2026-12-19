// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALIA25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALIA25A~

IF ~Global("NaliaSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65619 /* ~I see we meet again. I had foreseen that such an event would take place... I should've known that it would be soon, with the Bhaalspawn incidents increasing so rapidly.~ [NALI2501] */
  IF ~~ THEN REPLY #65620 /* ~Nalia? You seem... different.~ */ DO ~SetGlobal("NaliaSummoned","GLOBAL",2)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65623 /* ~I am not the frightened girl you remember meeting. Or do you? I perceive that I have not been transported here so much as my history has been slightly altered... including my own experience of it.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #65624 /* ~You are more powerful than I thought if you are able to do this. I suspect, however, that you are not yet fully in control of your abilities. What a terror you will be when you are.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #65625 /* ~As for myself, yes... I am changed. In the short time since I knew you, I have become an archmage with real power. It is those talents you need, is it not? I presume that is why I am here.~ */
  IF ~~ THEN REPLY #65626 /* ~Good. I like you better like this.~ */ GOTO 4
  IF ~~ THEN REPLY #65627 /* ~I think I liked the old, caring Nalia better.~ */ GOTO 5
  IF ~~ THEN REPLY #65628 /* ~Yes, I need the aid of a good mage.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #65629 /* ~I did not change for your benefit, <CHARNAME>. The Cowled Wizards do not like me like this, nor do my relatives. But I am able to do far more for the common good now.~ */
  IF ~~ THEN REPLY #65630 /* ~Well, I need a good mage in the party.~ */ GOTO 6
  IF ~~ THEN REPLY #65631 /* ~I could use your help, if you're willing.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #65632 /* ~I still care, <CHARNAME>. The Cowled Wizards and my noble relatives might oppose my delving into the arts, but I can do far more for the common good now than before.~ */
  IF ~~ THEN REPLY #65635 /* ~Well, I need a good mage in the party.~ */ GOTO 6
  IF ~~ THEN REPLY #65636 /* ~I could use your help, if you're willing.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.2 4.0 4.1 5.0 5.1
  SAY #65637 /* ~I am a bit... wary... of involving myself in your struggle, <CHARNAME>. To try and avoid it is to fight fate, however. I suppose I can only hope that good comes of it in the end.~ */
  IF ~~ THEN REPLY #65639 /* ~All right, let's go then.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65640 /* ~Wait here awhile, and I'll deal with you later.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #65641 /* ~I hope you did not arrange for me to be here just to leave me on this plane. Or something worse. Very well... I will wait.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1483.1540])
Face(0)~ EXIT
END

IF ~Global("NaliaSummoned","GLOBAL",2)~ THEN BEGIN 8 // from:
  SAY #65643 /* ~Hello again. Have you found a need for me yet, or am I to continue waiting?~ [NALI2514] */
  IF ~~ THEN REPLY #65644 /* ~Yes, come with me now.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65645 /* ~Wait here a while longer.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #65647 /* ~I don't see what good I'm doing here. But I suppose some reading time is not going to kill me.~ */
  IF ~~ THEN EXIT
END
