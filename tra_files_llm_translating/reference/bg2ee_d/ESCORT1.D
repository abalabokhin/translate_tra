// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ESCORT1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ESCORT1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 18 17 12 even though they appear after this state */
~True()
!Dead("madam")
!StateCheck("madam",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #16602 /* ~I hope your room pleases you, my lord. And I hope that I please you as well. Do you wish to spend the night?~ */
  IF ~PartyGoldGT(49)~ THEN REPLY #16603 /* ~Yes, I think I would like that. Here is my 50 gold.~ */ DO ~TakePartyGold(50)~ GOTO 2
  IF ~PartyGoldLT(50)~ THEN REPLY #16605 /* ~I'm sorry to bother you. I don't think I can afford this.~ */ GOTO 3
  IF ~~ THEN REPLY #16606 /* ~I would prefer to get to know you a bit better, I think.~ */ GOTO 4
  IF ~~ THEN REPLY #16607 /* ~No, I'm not interested after all.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 4.1 5.3
  SAY #16608 /* ~As you wish, my lord. I am sorry to disappoint.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 4.2 5.2 7.1
  SAY #16609 /* ~As you wish, my lord. I hope my companionship will please you.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
RestParty()
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #16610 /* ~Ah, I see, my lord. As my lord says, of course.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #16611 /* ~Get to know me better? As I am sure my lord is aware, I am but a simple slave assigned the task of bringing pleasure to others. There is little else to know.~ */
  IF ~~ THEN REPLY #16612 /* ~You are a slave? Slaves are allowed here?~ */ GOTO 5
  IF ~~ THEN REPLY #16613 /* ~I have no interest in hiring a slave, whether it for the purpose of companionship or anything else.~ */ GOTO 1
  IF ~PartyGoldGT(49)~ THEN REPLY #16614 /* ~Very well, then. Here is my 50 gold pieces. I would like to spend the night, I suppose.~ */ DO ~TakePartyGold(50)~ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #16615 /* ~I should not speak but... Slavery is illegal, but the trade goes on. There is a terrible compound here in the slums, and many come through it, as did I.~ */
  IF ~~ THEN REPLY #16621 /* ~If that is true, then I shall do everything in my power to aid you and free these slaves.~ */ DO ~SetGlobal("spokeCCPros","GLOBAL",1)~ GOTO 6
  IF ~~ THEN REPLY #16623 /* ~That is terrible, but there is little I can do to help you at the moment.~ */ GOTO 7
  IF ~PartyGoldGT(49)~ THEN REPLY #16626 /* ~A pitiful story. I would still prefer to spend the night here, however. Here is my 50 gold pieces.~ */ DO ~TakePartyGold(50)~ GOTO 2
  IF ~~ THEN REPLY #16627 /* ~Excuse me, I think I must be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #16628 /* ~I doubt you can do anything, my lord. If anyone were able to free us, it would be a miracle. Did you still wish to spend the evening here, my lord?~ */
  IF ~PartyGoldGT(49)
~ THEN REPLY #16631 /* ~I do need the rest, actually, so I will stay. Here is the 50 gold pieces so your mistress will not be angry with you.~ */ DO ~TakePartyGold(50)
~ GOTO 8
  IF ~PartyGoldGT(49)
~ THEN REPLY #16632 /* ~Yes, of course. You're not free yet, are you?~ */ DO ~TakePartyGold(50)
~ GOTO 9
  IF ~~ THEN REPLY #16633 /* ~No, of course not. I shall see what I can do about this slave business. Farewell until then.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #16629 /* ~Of course, my lord. I expect nothing more. Do you still wish to spend the evening?~ */
  IF ~PartyGoldGT(49)
~ THEN REPLY #16637 /* ~I do need the rest, actually, so I will stay. Here is the 50 gold pieces so your mistress will not be angry with you.~ */ DO ~TakePartyGold(50)
~ GOTO 8
  IF ~PartyGoldGT(49)
~ THEN REPLY #16638 /* ~Yes, I think I would still like to. Here is my 50 gold pieces.~ */ DO ~TakePartyGold(50)
~ GOTO 2
  IF ~~ THEN REPLY #16639 /* ~No, of course not. Farewell to you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0
  SAY #16634 /* ~There should not be a problem with that, my lord. Thank you.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
RestParty()
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.1
  SAY #16635 /* ~Oh... I see. Of course, my lord. I... hope my companionship will please you.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
RestParty()
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.2
  SAY #16636 /* ~Bless you, my lord. It is too much to hope for, but I wish you well.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.2
  SAY #16640 /* ~Farewell, my lord. Thank you for your kindness.~ */
  IF ~~ THEN DO ~SetGlobal("EscortBusy","AR0406",0)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~False()
!Dead("madam")
!StateCheck("madam",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)
~ THEN BEGIN 12 // from:
  SAY #16641 /* ~Er, yes? I—I am not supposed to speak to customers, my <PRO_LADYLORD>.~ */
  IF ~~ THEN REPLY #16642 /* ~Really? Why is that?~ */ GOTO 14
  IF ~~ THEN REPLY #16644 /* ~And what if I want to speak to you? Am I not supposed to get whatever I wish here?~ */ GOTO 13
  IF ~~ THEN REPLY #16643 /* ~Oh, I apologize. Please excuse me.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #16645 /* ~It, it is not for me to... I mean, my <PRO_LADYLORD>, I am only a—~ */
  IF ~~ THEN EXTERN ~MADAM~ 9
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #16649 /* ~I am but a simple slave, my <LADYLORD>. You must speak to Madame Nin, not I.~ */
  IF ~~ THEN REPLY #16651 /* ~A slave? Is such a thing allowed?~ */ GOTO 16
  IF ~~ THEN REPLY #16652 /* ~I see. Perhaps I will do that.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.2 14.1
  SAY #16650 /* ~Of course, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.0
  SAY #16653 /* ~I do not think that I—~ */
  IF ~~ THEN EXTERN ~MADAM~ 9
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
GlobalLT("HendakReleased","AR0406",3)
!Dead("madam")
!StateCheck("madam",STATE_SLEEPING)
!Dead("escort2")
!StateCheck("escort2",STATE_SLEEPING)
!Dead("escort3")
!StateCheck("escort3",STATE_SLEEPING)
!Dead("escort4")
!StateCheck("escort4",STATE_SLEEPING)
~ THEN BEGIN 17 // from:
  SAY #16600 /* ~I will show you to your room, my lord. Please follow me.~ */
  IF ~~ THEN DO ~MoveToPoint([995.266])
MoveToPoint([1082.158])
~ EXIT
END

IF WEIGHT #2 ~Global("spokeCCPros","GLOBAL",10)
GlobalGT("HendakReleased","AR0406",2)~ THEN BEGIN 18 // from:
  SAY #59467 /* ~Thanks for freeing us from the slavers. Hendak has been kind enough to offer us slaves jobs in the Copper Coronet.~ */
  IF ~~ THEN EXIT
END
