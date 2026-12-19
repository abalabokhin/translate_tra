// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ISAEA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ISAEA~

IF ~!Dead("Nalia")
InParty("Nalia")
See("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
Global("IsaeaNalia","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #1761 /* ~Nalia, my dear! I have been worried sick about you!~ [ISAEAX02] */
  IF ~~ THEN DO ~SetGlobalTimer("IsaeaArrestTimer","GLOBAL",ONE_DAY)
SetGlobal("IsaeaNalia","GLOBAL",1)~ EXTERN ~NALIAJ~ 96
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1770 /* ~No, do not turn away. It has been so long since I have seen your face. So regal and... uh... a bit dirty actually. Have you been slumming again? Naughty!~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 97
END

IF ~~ THEN BEGIN 2 // from:
  SAY #1772 /* ~Of course, one must have one's little hobbies, but it is just about time you honored our... ahh... agreement? The honor of your house is at stake, you recall?~ */
  IF ~Global("PCKeepOwner","GLOBAL",1)~ THEN EXTERN ~NALIAJ~ 98
  IF ~Global("PCKeepOwner","GLOBAL",0)~ THEN EXTERN ~NALIAJ~ 99
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1777 /* ~Well, I... ahh...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 100
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1779 /* ~You know as well as I do that the arrangement is a fabrication! My word, you have brought them here? This... orc is ruling your house? Ridiculous!~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 101
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1781 /* ~You may be entitled to ruin your own reputation, but I will not have you dragging me down as well by denying what is mine by rights! I will not stand for it!~ */
  IF ~~ THEN REPLY #1782 /* ~Was that a threat? You had best stop short of intimidation tactics. I do not put up with such things.~ */ GOTO 6
  IF ~~ THEN REPLY #1783 /* ~How exactly is she ruining her own reputation? By being kind to those less fortunate? ~ */ GOTO 6
  IF ~~ THEN REPLY #1784 /* ~Now then, I think we are getting just a bit too excited here. Perhaps we can come to some sort of understanding?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #1785 /* ~It can speak! Nalia trained you well. Oh, did I provoke you? Your reaction will be violent, no doubt. On your first move, I shall have my guard cut you to p...~ */
  IF ~~ THEN EXTERN ~FARTHIN~ 0
END

IF ~~ THEN BEGIN 7 // from:
  SAY #1796 /* ~THANK you, Father, but it's NOT that simple. Nalia made a rash decision and we'll sort it all out shortly. Aren't the Curstwerds downstairs? Give them my best.~ */
  IF ~~ THEN EXTERN ~FARTHIN~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #1797 /* ~Thank you, Father, but shouldn't you be getting back to the guests? Do not mind Nalia; she is still somewhat "lost" without her father. You understand.~ */
  IF ~~ THEN EXTERN ~FARTHIN~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #1800 /* ~Nalia, descend further into these whims of yours and you shall be a laughingstock. Come now, our combined names would carry quite the weight. What do you say?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 107
END

IF ~~ THEN BEGIN 10 // from:
  SAY #1802 /* ~Do not anger me, Nalia. I can help or hinder; I've done it before.~ */
  IF ~~ THEN REPLY #1803 /* ~She has said her wishes. Whether you respect them or not, you will let them stand.~ */ GOTO 11
  IF ~~ THEN REPLY #1804 /* ~Now that WAS a threat. I'm watching you. Best hope I don't find something I don't like. Understand?~ */ GOTO 12
  IF ~~ THEN REPLY #1805 /* ~I think it best if we all just take a step back and cool off. Only spite will come out of comments like that.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #1806 /* ~Your comment is asinine. Obviously she does not know what her wishes should be. Just look at her choice of company. I will leave... for now. This is unfinished.~ */
  IF ~~ THEN DO ~SetGlobalTimer("FuneralLeaveTimer","GLOBAL",20)
EscapeArea()~ UNSOLVED_JOURNAL #16028 /* ~Nalia's father's funeral

At the funeral, Nalia ran into the son of Lord Roenall, Isaea, who seems determined that Nalia live up to the betrothal that her father made for her... and quite angry at her continued refusal. There is more to his demands than meets the eye. No doubt this is not the last we've seen of him.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #1807 /* ~Kindly turn your eyes downward; your gaze makes me feel unclean. As for your threat, you should really know whom you are addressing before you do such things.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #1808 /* ~Crawl back under the rock you were born of, and leave my comments to those that understand them. Nalia will, and perhaps you will learn too. This is unfinished.~ */
  IF ~~ THEN DO ~SetGlobalTimer("FuneralLeaveTimer","GLOBAL",20)
EscapeArea()~ UNSOLVED_JOURNAL #16028 /* ~Nalia's father's funeral

At the funeral, Nalia ran into the son of Lord Roenall, Isaea, who seems determined that Nalia live up to the betrothal that her father made for her... and quite angry at her continued refusal. There is more to his demands than meets the eye. No doubt this is not the last we've seen of him.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #1820 /* ~Well, if it isn't Nalia's trained chimps come to call. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #46211 /* ~The indignity! I demand satisfaction!~ */
  IF ~~ THEN EXTERN ~CORGEIG~ 29
END

IF ~~ THEN BEGIN 16 // from:
  SAY #46213 /* ~You believe the lies this ditch rat is spewing? Need I remind you how respected I am? I am Isaea Roenall.~ */
  IF ~~ THEN EXTERN ~CORGEIG~ 30
END

IF ~~ THEN BEGIN 17 // from:
  SAY #46214 /* ~This is preposterous!~ */
  IF ~~ THEN EXTERN ~CORGEIG~ 31
END

IF ~~ THEN BEGIN 18 // from:
  SAY #46218 /* ~An outrage!~ */
  IF ~~ THEN EXTERN ~NALIAP~ 11
END

IF ~~ THEN BEGIN 19 // from:
  SAY #46220 /* ~This is not over by any means!~ [ISAEAX08] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut39c")~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.0
  SAY #46233 /* ~If I wished a scene, I would have you flogged where you stand. For now, I will leave this be. It is unfinished, however.~ */
  IF ~~ THEN DO ~SetGlobalTimer("FuneralLeaveTimer","GLOBAL",20)
EscapeArea()~ UNSOLVED_JOURNAL #16028 /* ~Nalia's father's funeral

At the funeral, Nalia ran into the son of Lord Roenall, Isaea, who seems determined that Nalia live up to the betrothal that her father made for her... and quite angry at her continued refusal. There is more to his demands than meets the eye. No doubt this is not the last we've seen of him.~ */ EXIT
END

IF ~!Dead("Nalia")
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
Global("IsaeaNalia","GLOBAL",1)
Global("NaliaArrested","GLOBAL",0)
~ THEN BEGIN 21 // from:
  SAY #46235 /* ~Nalia! I would ask that you drop this foolishness at once and return to your proper duties! Honor the commitment you made to me!~ [ISAEAX07] */
  IF ~~ THEN DO ~SetGlobal("NaliaArrested","GLOBAL",1)~ EXTERN ~NALIAJ~ 218
END

IF ~~ THEN BEGIN 22 // from:
  SAY #46237 /* ~Then I have little choice but to forcefully show you the error of your ways. Nalia de'Arnise, I place you under arrest by order of the Amnian army.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 219
END

IF ~~ THEN BEGIN 23 // from:
  SAY #46239 /* ~You are a danger to yourself and your lands. You have not been thinking straight since your father died. It is for your own good!~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 220
END

IF ~~ THEN BEGIN 24 // from:
  SAY #46241 /* ~I have every right. I am an officer in the army and a liaison to the nobility. It is my function to see that everyone is well in their proper station.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #46242 /* ~You have demonstrated that you are under some strange influence, and I must act to protect you. ~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 221
END

IF ~~ THEN BEGIN 26 // from:
  SAY #46244 /* ~No, <PRO_HESHE> will not. I act with full sanction of the military. Even if you were the type to attack guards, you would not survive the result.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #46245 /* ~No, I am simply going to walk away, and there is nothing you can do. To attack would mean your death, as I am a respected officer.~ */
  IF ~~ THEN REPLY #46246 /* ~I will find a way to stop you! This affects me personally now!~ */ GOTO 28
  IF ~~ THEN REPLY #46247 /* ~I will risk all manner of death to stop you!~ */ GOTO 30
  IF ~~ THEN REPLY #46248 /* ~This will delay my own plans considerably! You have made a dangerous enemy!~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.2 30.0
  SAY #46249 /* ~Bleat as you must, but Nalia is under arrest. I will secrete her away so that you and your ilk can no longer poison her mind.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #46250 /* ~Don't take it so hard; I am just better than you. Oh, feel free to lodge a complaint to the proper authority. That... would be me.~ [ISAEAX06] */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")~ THEN DO ~StartCutSceneMode()
StartCutScene("cut39a")~ UNSOLVED_JOURNAL #5811 /* ~Nalia abducted by Isaea Roenall

Isaea has returned and arrested Nalia through the abuse of his own power in the military. He claims that she is "under bad influences" and not acting according to her station. Nalia protested, but he is the only one who can be complained to, apparently, so there seems to be no recourse. I am not even sure where she is being held.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #5811 /* ~Nalia abducted by Isaea Roenall

Isaea has returned and arrested Nalia through the abuse of his own power in the military. He claims that she is "under bad influences" and not acting according to her station. Nalia protested, but he is the only one who can be complained to, apparently, so there seems to be no recourse. I am not even sure where she is being held.~ */ EXTERN ~KELDORJ~ 232
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN UNSOLVED_JOURNAL #5811 /* ~Nalia abducted by Isaea Roenall

Isaea has returned and arrested Nalia through the abuse of his own power in the military. He claims that she is "under bad influences" and not acting according to her station. Nalia protested, but he is the only one who can be complained to, apparently, so there seems to be no recourse. I am not even sure where she is being held.~ */ EXTERN ~ANOMENJ~ 285
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Yoshimo")~ THEN UNSOLVED_JOURNAL #5811 /* ~Nalia abducted by Isaea Roenall

Isaea has returned and arrested Nalia through the abuse of his own power in the military. He claims that she is "under bad influences" and not acting according to her station. Nalia protested, but he is the only one who can be complained to, apparently, so there seems to be no recourse. I am not even sure where she is being held.~ */ EXTERN ~YOSHJ~ 95
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Yoshimo")
IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #5811 /* ~Nalia abducted by Isaea Roenall

Isaea has returned and arrested Nalia through the abuse of his own power in the military. He claims that she is "under bad influences" and not acting according to her station. Nalia protested, but he is the only one who can be complained to, apparently, so there seems to be no recourse. I am not even sure where she is being held.~ */ EXTERN ~JAHEIRAJ~ 500
END

IF ~~ THEN BEGIN 30 // from: 27.1
  SAY #46251 /* ~There is no risk! It is a certainty! I am the word of law at this moment! You cannot touch me! This is my will, and you will obey it!~ */
  IF ~~ THEN GOTO 28
END

IF ~OR(5)
!Name("Nalia",LastTalkedToBy(Myself))
Dead("Nalia")
!InParty("Nalia")
!See("Nalia")
StateCheck("Nalia",STATE_SLEEPING)
Global("IsaeaNalia","GLOBAL",0)~ THEN BEGIN 31 // from:
  SAY #46254 /* ~Do stand away from me; I find your presence here an insult as it is. Lord de'Arnise slummed around entirely too much, if you ask me.~ */
  IF ~~ THEN EXIT
END
