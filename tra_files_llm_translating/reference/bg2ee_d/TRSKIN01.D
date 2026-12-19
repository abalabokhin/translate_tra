// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRSKIN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRSKIN01~

IF ~Global("tannerplot2","GLOBAL",2)
Global("Restored","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #44621 /* ~...uhhh... wh-what? Tiris? Is that... is that you?~ */
  IF ~~ THEN EXTERN ~TRSKIN06~ 27
END

IF ~~ THEN BEGIN 1 // from: 17.0
  SAY #44654 /* ~Y-you... you killed those monsters? It was so... horrible! They turned me into one of them. Peeled my skin from m-my bones and... and now I've put it back!~ */
  IF ~~ THEN REPLY #44682 /* ~What do you mean, "turned you into one of them"?~ */ GOTO 2
  IF ~~ THEN REPLY #44684 /* ~Well, you should be okay now. They're dead.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #44685 /* ~They turned me into one of them. He took my skin like it was some kind of coat and put it on. He told me that now I was a skin dancer too.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #44687 /* ~N-no, I'm not okay. Rejiek said he normally kills his victims, uses their flesh for... for a "grand project," but he had another fate in store for me.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #44693 /* ~I... I can feel the dark magic coursing through me, changing me. He laughed at me, said I had been given a gift, if only for a short time...~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #44695 /* ~He told me it was an honor when a skin dancer assumed a new form. He said he needed to change his identity, but that he didn't want heroes chasing after him.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #44697 /* ~He meant you, didn't he? He knew you were here. He meant to use both me and... and Tiris, but Tiris got away, so their plan had to change.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #44699 /* ~Thank the gods you found out, but I... I cannot go anywhere like this! I can feel that magic, that evil, growing inside of me! Please, my <PRO_LADYLORD>... help me!~ */
  IF ~~ THEN REPLY #44704 /* ~What can I do?~ */ GOTO 8
  IF ~~ THEN REPLY #44705 /* ~Sorry, I've done all I came here to do. I can do no more.~ */ GOTO 11
  IF ~~ THEN REPLY #44707 /* ~If this evil is taking you over, I can only offer you a merciful death.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #44708 /* ~Wh-when he was... taking my skin, Rejiek said the only way to stop the process was a spell of restoration. B-but he laughed, saying I would never receive it.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #44709 /* ~If... if you could find that spell, could you not cast it upon me? Maybe... maybe the temple superior at the Waukeenar temple would have something!~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #44710 /* ~Only... I have no coin. I know such magic is very expensive... but if you could find it in your heart to save me, I would be eternally grateful!~ */
  IF ~~ THEN REPLY #44711 /* ~I do not think I can help you, then. You are on your own.~ */ GOTO 11
  IF ~~ THEN REPLY #44712 /* ~I may have that spell on me here... I will check.~ */ GOTO 13
  IF ~~ THEN REPLY #44714 /* ~I will go to the temple and see if I can get this restoration spell you speak of. Wait here.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 7.1 10.0 14.0
  SAY #44715 /* ~Oh no! No! I... I cannot stay like this! These... urges... they overwhelm me! If you cannot help me, then... then I must flee!~ */
  IF ~~ THEN DO ~SetGlobal("tannerplot2","GLOBAL",4)
MoveToPointNoInterrupt([3662.2188])
EscapeArea()
~ UNSOLVED_JOURNAL #7024 /* ~Helping Tiris in Trademeet

After slaying Rejiek and Darsidian, I found out from Raissa that she, too, had been turned into a skin dancer. Apparently, Rejiek thought I was chasing him and had decided to change his identity. He and Darsidian had to change their plan when Tiris escaped. I couldn't help Raissa and she fled... I suppose all that is left now is to tell Tiris what has happened.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 7.2 14.1
  SAY #44716 /* ~D-death? I suppose it is better than living like this... Oooh, the evil... it's building in me! The urges! Aaah, y-your flesh! I must have your flesh!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #7026 /* ~Helping Tiris in Trademeet

After slaying Rejiek and Darsidian, I found out from Raissa that she too had been turned into a skin dancer. Apparently, Rejiek thought I was chasing him and had decided to change his identity. He and Darsidian had to change their plan when Tiris escaped. All I could offer Raissa was a quick death... I should go and tell Tiris what has occurred.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.1 10.2
  SAY #44720 /* ~Please! Please, if you have the spell or can get it... I beg you to help me!~ */
  IF ~~ THEN DO ~SetGlobalTimer("RaissaTimer","GLOBAL",ONE_DAY)
~ UNSOLVED_JOURNAL #7022 /* ~Helping Tiris in Trademeet

After slaying Rejiek and Darsidian, I learned from Raissa that she too had been turned into a skin dancer. Apparently, Rejiek thought I was chasing him and had decided to change his identity. He and Darsidian had to change their plan when Tiris escaped. The only way to save Raissa now is to cast restoration on her. She suggested that the Waukeenar temple might have a scroll if I did not. Either way, she must receive the spell quickly or she will be permanently changed.~ */ EXIT
END

IF ~GlobalTimerNotExpired("RaissaTimer","GLOBAL")
Global("Restored","LOCALS",0)
~ THEN BEGIN 14 // from:
  SAY #44721 /* ~Do... do you have the restoration spell? Can you help me?~ */
  IF ~~ THEN REPLY #44722 /* ~I cannot get the spell you need. I cannot help you, Raissa.~ */ GOTO 11
  IF ~~ THEN REPLY #44723 /* ~I cannot get the spell. All I can offer you is a quick death.~ */ GOTO 12
  IF ~PartyHasItem("RESTORE")
~ THEN REPLY #44724 /* ~I do have the spell, yes.~ */ GOTO 15
  IF ~~ THEN REPLY #44725 /* ~No, I don't yet... but I intend to.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #44726 /* ~Then, please... cast it upon me! Please!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.3
  SAY #44727 /* ~Please hurry! I... I don't know how much longer I can resist these... these urges!~ */
  IF ~~ THEN EXIT
END

IF ~Global("tannerplot2","GLOBAL",3)
Global("Restored","LOCALS",0)
Global("Change","LOCALS",2)
~ THEN BEGIN 17 // from:
  SAY #44728 /* ~It... it is good to be back in, in my own skin! Ahhhh, I c-cannot believe I am doing this! *sob*~ */
  IF ~~ THEN GOTO 1
END

IF ~Global("Restored","LOCALS",1)
~ THEN BEGIN 18 // from:
  SAY #44729 /* ~Oooh... I can feel it! I can feel my... my skin turning back to normal! Oh, thank you! Thank you!~ */
  IF ~~ THEN DO ~SetGlobal("tannerplot2","GLOBAL",5)~ GOTO 19
  IF ~Global("OHH_raissa","GLOBAL",0)
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_raissa","GLOBAL",1)~ EXTERN ~HEXXATJ~ 298
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #44730 /* ~I've got to go home! I've got to see Tiris! Thank you again, you wonderful, wonderful <PRO_MANWOMAN>!~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
DialogueInterrupt(FALSE)
SetGlobal("TrisLeave","GLOBAL",1)
AddexperienceParty(30000)
MoveToPointNoInterrupt([3662.2188])
EscapeArea()~ UNSOLVED_JOURNAL #7023 /* ~Helping Tiris in Trademeet

The restoration spell seems to have done the trick... Raissa has returned to normal. I should go to Tiris and give him the good news.~ */ EXIT
END
