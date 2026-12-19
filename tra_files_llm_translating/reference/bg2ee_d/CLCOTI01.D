// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLCOTI01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLCOTI01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #36164 /* ~I would have a word with you, <CHARNAME>, and I think you should heed my words very carefully.~ */
  IF ~~ THEN REPLY #36166 /* ~Of course. Anything for the younger members of the faithful.~ */ GOTO 1
  IF ~~ THEN REPLY #36167 /* ~I shall listen, but the results of our talk are not mine to decide. Faith will lead.~ */ GOTO 1
  IF ~~ THEN REPLY #36168 /* ~If I must. Speak, and spare no tawdry detail of your confession.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #36165 /* ~This is not a matter of faith or conviction on my part. This is about you coming in here as a newcomer and bypassing the proper chain of advancement.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #36169 /* ~I have been slaving away here for some years, and I find it a great insult that you have been promoted above me. It is inexcusable and also quite perplexing.~ */
  IF ~~ THEN REPLY #36170 /* ~Perhaps it is a deficiency in your worship. How devout are you?~ */ GOTO 3
  IF ~~ THEN REPLY #36171 /* ~I am sorry, I meant no offense.~ */ GOTO 4
  IF ~~ THEN REPLY #36172 /* ~This is not my concern. If you have a problem, I suggest you file a complaint.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #36173 /* ~There is no deficiency! I perform exactly as I should, and I deserve to be rewarded appropriately! You have prevented this by being here!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #36174 /* ~And yet you have offended, simply by being here! I perform as I should, and I deserve to be compensated!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #36175 /* ~I am filing one. I am filing it with you. You have prevented my rightful advancement simply by being here, and it is not right.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #36176 /* ~I demand satisfaction, and I demand it now. You have made offense, albeit indirectly, and now you will duel me, and you will die. ~ */
  IF ~~ THEN REPLY #36177 /* ~Then you will die! None that slander my name can be allowed to live!~ */ DO ~SetGlobal("Challenge","GLOBAL",1)
~ UNSOLVED_JOURNAL #55607 /* ~Cleric stronghold: A challenge

Cotirso has challenged me with language most insulting. I have accepted. Let battle decide who is favored by the church!~ */ GOTO 7
  IF ~Global("JoinTalos","GLOBAL",1)
~ THEN REPLY #36178 /* ~Whatever position I have is yours if you wish. I was not aware I had one of importance.~ */ DO ~SetGlobal("Challenge","GLOBAL",2)
~ UNSOLVED_JOURNAL #55608 /* ~Cleric stronghold: A challenge

Cotirso has challenged me with language most insulting. I have let him have whatever position it was that he thought I had. It is not worth fighting over.~ */ GOTO 8
  IF ~Global("JoinHelm","GLOBAL",1)
~ THEN REPLY #36179 /* ~Whatever position I have is yours if you wish. I was not aware I had one of importance.~ */ DO ~SetGlobal("Challenge","GLOBAL",2)
~ UNSOLVED_JOURNAL #55608 /* ~Cleric stronghold: A challenge

Cotirso has challenged me with language most insulting. I have let him have whatever position it was that he thought I had. It is not worth fighting over.~ */ GOTO 9
  IF ~Global("JoinLathander","GLOBAL",1)
~ THEN REPLY #36180 /* ~Whatever position I have is yours if you wish. I was not aware I had one of importance.~ */ DO ~SetGlobal("Challenge","GLOBAL",2)
~ UNSOLVED_JOURNAL #55608 /* ~Cleric stronghold: A challenge

Cotirso has challenged me with language most insulting. I have let him have whatever position it was that he thought I had. It is not worth fighting over.~ */ GOTO 10
  IF ~Global("JoinTalos","GLOBAL",1)
Dead("clrani01")
~ THEN REPLY #36210 /* ~I'll give you what you want... for now. Careful something doesn't happen to your precious reputation.~ */ DO ~SetGlobal("Challenge","GLOBAL",3)
~ UNSOLVED_JOURNAL #55609 /* ~Cleric stronghold: A challenge

Cotirso has challenged me with language most insulting. I have given him whatever title it was that he wanted... for now. It would be a shame if something were to happen to his reputation.~ */ GOTO 11
  IF ~Global("JoinTalos","GLOBAL",1)
~ THEN REPLY #36211 /* ~You'll not threaten me. I'll take this to Vilon!~ */ DO ~SetGlobal("Challenge","GLOBAL",4)
~ GOTO 12
  IF ~Global("JoinHelm","GLOBAL",1)
~ THEN REPLY #36215 /* ~You'll not threaten me. I'll take this to Byron!~ */ DO ~SetGlobal("Challenge","GLOBAL",4)
~ GOTO 13
  IF ~Global("JoinLathander","GLOBAL",1)
~ THEN REPLY #36216 /* ~You'll not threaten me. I'll take this to Lara!~ */ DO ~SetGlobal("Challenge","GLOBAL",4)
~ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #36212 /* ~We shall see who dies! Come! You will fall here!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #36213 /* ~It is of importance to me. Stand aside then, if you are too cowardly to duel! I will simply take my rightful place!~ */
  IF ~~ THEN DO ~CreateCreature("TALVILON",[1195.564],4)
ActionOverride("talvilon",SetNumTimesTalkedTo(1))
ActionOverride("talvilon",Dialogue([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #36214 /* ~It is of importance to me. Stand aside then, if you are too cowardly to duel! I will simply take my rightful place!~ */
  IF ~~ THEN DO ~CreateCreature("HELMBYR",[1066.774],4)
ActionOverride("helmbyr",SetNumTimesTalkedTo(1))
ActionOverride("helmbyr",Dialogue([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.3
  SAY #36217 /* ~It is of importance to me. Stand aside then, if you are too cowardly to duel! I will simply take my rightful place!~ */
  IF ~~ THEN DO ~CreateCreature("LATLARA",[1785.913],4)
ActionOverride("latlara",SetNumTimesTalkedTo(1))
ActionOverride("latlara",Dialogue([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.4
  SAY #36218 /* ~Go scheme your schemes somewhere else. You can do nothing to me; my reputation is impeccable. Bah! Run away. Go cry to the guards or some such!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.5
  SAY #36219 /* ~Why don't we just do that then?! When he sees my desire for the job, he'll oust you in a second! Of this I am sure! Vilon! Where in the Hells are you?!~ */
  IF ~~ THEN DO ~CreateCreature("TALVILON",[1195.564],4)
ActionOverride("talvilon",SetNumTimesTalkedTo(1))
ActionOverride("talvilon",Dialogue([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 6.6
  SAY #36220 /* ~Then let us bring this to his attention now! Byron! Where in blazes are you?! Come settle this mess!~ */
  IF ~~ THEN DO ~CreateCreature("HELMBYR",[1066.774],4)
ActionOverride("helmbyr",SetNumTimesTalkedTo(1))
ActionOverride("helmbyr",Dialogue([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.7
  SAY #36221 /* ~Then we shall set this before her now! Lara! Where in the Hells are you?! Come settle this matter now!~ */
  IF ~~ THEN DO ~CreateCreature("LATLARA",[1785.913],4)
ActionOverride("latlara",SetNumTimesTalkedTo(1))
ActionOverride("latlara",Dialogue([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #36223 /* ~That is what I want sorted out! This worm practically rolls over when I demand the position I was denied. This proves I want it more and that I am better suited for it!~ */
  IF ~~ THEN EXTERN ~TALVILON~ 42
END

IF ~~ THEN BEGIN 16 // from:
  SAY #36225 /* ~But... but I have worked so hard here!~ */
  IF ~~ THEN EXTERN ~TALVILON~ 43
END

IF ~~ THEN BEGIN 17 // from:
  SAY #36227 /* ~No! I'll have <PRO_HISHER> head for this!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #36229 /* ~This matter is not settled! <CHARNAME> clearly does not want this honor as much as I; <PRO_HESHE> was ready to hand it over to me! That proves I am the better choice!~ */
  IF ~~ THEN EXTERN ~HELMBYR~ 34
END

IF ~~ THEN BEGIN 19 // from:
  SAY #36236 /* ~This is not the last of this!~ */
  IF ~~ THEN EXTERN ~HELMBYR~ 38
END

IF ~~ THEN BEGIN 20 // from:
  SAY #36241 /* ~This matter is not settled! <CHARNAME> here clearly does not want this honor as much as I do and was all too ready to hand it over to me! That proves I am the better choice!~ */
  IF ~~ THEN EXTERN ~LATLARA~ 32
END

IF ~~ THEN BEGIN 21 // from:
  SAY #36243 /* ~By being here, <PRO_HESHE> has made it <PRO_HISHER> problem.~ */
  IF ~~ THEN EXTERN ~LATLARA~ 33
END

IF ~~ THEN BEGIN 22 // from:
  SAY #36245 /* ~But this is not over! It's not!~ */
  IF ~~ THEN EXTERN ~LATLARA~ 34
END

IF ~~ THEN BEGIN 23 // from:
  SAY #36248 /* ~I would have settled it in a duel with this fool. but <PRO_HESHE> insists on bringing it to your attention. Worried about me hurting <PRO_HIMHER>, I think. Unsure of <PRO_HISHER> ability and faith, I think!~ */
  IF ~~ THEN EXTERN ~LATLARA~ 36
END

IF ~~ THEN BEGIN 24 // from:
  SAY #36251 /* ~But this is not over!~ */
  IF ~~ THEN EXTERN ~LATLARA~ 38
END

IF ~Global("Challenge","GLOBAL",3)
~ THEN BEGIN 25 // from:
  SAY #36253 /* ~Leave me be. You can do nothing to harm me. Go crawl to your guard friends. I hear you have been dealing with those that would be the enemies of chaos—our enemies.~ */
  IF ~~ THEN EXIT
END
