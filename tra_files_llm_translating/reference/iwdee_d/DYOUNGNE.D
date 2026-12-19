// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DYOUNGNE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DYOUNGNE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 11 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21699 /* ~Har, mateys! How ye be doing? The name's Ned, Young Ned. I be the sharpest sailor 'round these parts. Who be ye?~ */
  IF ~~ THEN REPLY #21700 /* ~I be... I mean, my name is <GABBER>. What do you do in Lonelywood?~ */ DO ~SetGlobal("Ned_Talky","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~SetGlobal("Ned_Talky","GLOBAL",1)
~ GOTO 2
  IF ~  !Global("Drunk_Quest","GLOBAL",0)
~ THEN REPLY #21702 /* ~Are you any relation to Old Jed, the fisherman from Easthaven?~ */ DO ~SetGlobal("Ned_Talky","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21703 /* ~I row boats out in the great Maer Dualdon. I keeps me *eye* open for rocks and ice under the water. Some say I be the best sailor in Icewind Dale since... since me old Uncle Jed.~ */
  IF ~  !Global("Hjollder_Banished","GLOBAL",1)
~ THEN REPLY #26838 /* ~That's a nice boat you're working on.~ */ GOTO 4
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
~ THEN REPLY #26839 /* ~That's a nice boat you have over there.~ */ GOTO 5
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~  !Global("Drunk_Quest","GLOBAL",0)
~ THEN REPLY #21707 /* ~Old Jed, the fisherman from Easthaven, is your uncle?~ */ GOTO 3
  IF ~~ THEN REPLY #21708 /* ~I must take my leave now, Young Ned. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.2 4.0 5.1 7.0 8.0 11.0
  SAY #21709 /* ~Oh, I know bits and pieces. Haven't heard much good gossip lately, but I can tell ye that the Three D's be rubbin' Emmerich's fur the wrong way recently.~ */
  IF ~~ THEN REPLY #21710 /* ~"Three D's"?~ */ GOTO 6
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.3 11.4
  SAY #21712 /* ~Aye! He's me mother's brother. And he be the feistiest bastard and the toughest sailor in these parts. Least, he used to be. How's the old piece o' sun-baked whale blubber doing these days, anyhow?~ */
  IF ~~ THEN REPLY #21713 /* ~To tell the truth, he's an old drunk wasting away in his hut.~ */ GOTO 7
  IF ~~ THEN REPLY #21714 /* ~He's doing just fine.~ */ GOTO 8
  IF ~~ THEN REPLY #21715 /* ~I should really be going now, Young Ned. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #21716 /* ~Oh, that be Selara. Thom named her after his dear dead wife. She aren't done yet, though. When Thom finishes her, I can take ye out on the lake. The other boats are all just too small, see?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21717 /* ~Thanks, Young Ned. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #21718 /* ~Oh, that be Selara. Thom named her after his dear dead wife. He just finished her up recently. If ye want, I can take ye out on the lake in her.~ */
  IF ~~ THEN REPLY #21719 /* ~Actually, Young Ned, could you take me to the Burial Isle?~ */ GOTO 9
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21721 /* ~Not right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #21722 /* ~Aye. Dingbat, Dumbbutt, and... whatever that other one be called. They be thugs, the worst kind o' scum. Emmerich knows they be up to no good. Only a matter o' time, says I.~ */
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #21723 /* ~Oh... *sob*... that... *sob* makes me... just about the proudest nephew in Icewind Dale. Umberlee willing, I hope I be half that drunk when I turn old.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21708 /* ~I must take my leave now, Young Ned. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.1
  SAY #21725 /* ~Aye... that shiftless, lazy bastard! Once was a time me uncle could down five tankards of southern rum, cut a man from gut to gullet, and wrestle a kraken to the depths o' the sea all in the same day.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21708 /* ~I must take my leave now, Young Ned. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0 11.1
  SAY #21727 /* ~Aye! Wait, no! *choke* *sputter* What ye be wantin' to go out there for?! Only the dead be on that isle, and they aren't moved on just yet, if ye get me meanin'.~ */
  IF ~~ THEN REPLY #21728 /* ~It's very important, Young Ned.~ */ GOTO 10
  IF ~~ THEN REPLY #21729 /* ~Very well. Farewell, Young Ned.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0 11.2
  SAY #21730 /* ~Fine, fine. I suppose I can take ye. Do ye want to leave right now?~ */
  IF ~~ THEN REPLY #21731 /* ~Yes, let's go.~ */ DO ~SetGlobal("In_9300","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("lwNedTvl")
~ EXIT
  IF ~~ THEN REPLY #21732 /* ~No, not right now, Young Ned. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Ned_Talky","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #21733 /* ~Ahoy, mateys! What can Young Ned do for ye now?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("In_9300","GLOBAL",1)
!Global("AR9300_Visited","GLOBAL",1)
~ THEN REPLY #21734 /* ~Can you take me to the Burial Isle, Young Ned?~ */ GOTO 9
  IF ~  Global("Hjollder_Banished","GLOBAL",1)
!Global("In_9300","GLOBAL",1)
Global("AR9300_Visited","GLOBAL",1)
~ THEN REPLY #21734 /* ~Can you take me to the Burial Isle, Young Ned?~ */ GOTO 10
  IF ~  Global("Press_Preview","GLOBAL",0)
Global("In_9300","GLOBAL",1)
~ THEN REPLY #21736 /* ~Can you take me back to Lonelywood, Young Ned?~ */ GOTO 12
  IF ~  !Global("Drunk_Quest","GLOBAL",0)
~ THEN REPLY #21702 /* ~Are you any relation to Old Jed, the fisherman from Easthaven?~ */ GOTO 3
  IF ~~ THEN REPLY #21738 /* ~I must take my leave now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.3
  SAY #21739 /* ~By Umberlee's wicked cloak, I been hoping ye would ask me that. Are ye ready to go right now?~ */
  IF ~~ THEN REPLY #21740 /* ~Yes, let's go.~ */ DO ~SetGlobal("In_9300","GLOBAL",0)
ClearAllActions()
StartCutSceneMode()
StartCutScene("biNedTvl")
~ EXIT
  IF ~~ THEN REPLY #19527 /* ~No, not right now. Farewell.~ */ EXIT
END
