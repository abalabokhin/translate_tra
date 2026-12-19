// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAGALVAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAGALVAR~

IF ~  Detect([PC])
Range(LastSeenBy(Myself),15)
NumberOfTimesTalkedTo(0)
Allegiance(Myself,NEUTRAL)
~ THEN BEGIN 0 // from:
  SAY #16760 /* ~Jaheira, my dear, it is good to see you!~ */
  IF ~~ THEN DO ~RealSetGlobalTimer("JaheiraRomance","GLOBAL",1800)
~ EXTERN ~JAHEIRAJ~ 112
END

IF ~~ THEN BEGIN 1 // from:
  SAY #16762 /* ~Ahh, I know well the importance of this. It was I that called you.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 113
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16796 /* ~This area lacks a Herald currently, and I seek to establish one. You will help, by doing what's right. You know what is right, don't you?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 114
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16809 /* ~Herald requires the will to establish the position. The High Heralds will judge if it is deserved. Really, Jaheira, this is a matter aside. You know this.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 115
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16813 /* ~Very good. You serve the greater cause that we all do. Now then, <CHARNAME>, do you know why you are here?~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN REPLY #16819 /* ~I am here because Harpers meddle in the affairs of others, an activity they take sadistic pleasure in.~ */ EXTERN ~JAHEIRAJ~ 116
  IF ~~ THEN REPLY #16820 /* ~I would assume this is about the destruction in Waukeen's Promenade. I assure you that it was not of my doing.~ */ GOTO 7
  IF ~~ THEN REPLY #16821 /* ~I simply do not care. Stop with these games and state your case, whatever it is.~ */ GOTO 8
  IF ~~ THEN REPLY #16822 /* ~You are, of course, concerned about my background. You are specifically interested in my parentage.~ */ GOTO 9
  IF ~~ THEN REPLY #16833 /* ~I have no idea, though I am waiting to hear with great interest.~ */ GOTO 11
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN REPLY #16834 /* ~I am here because Harpers meddle in the affairs of others, an activity they take sadistic pleasure in.~ */ EXTERN ~JAHEIRAJ~ 118
END

IF ~~ THEN BEGIN 5 // from:
  SAY #16837 /* ~Ahh, you are being playful. He said as such just to get a reaction from you, Jaheira. I imagine he cares for you somewhat. I wonder what Khalid would say...~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 117
END

IF ~~ THEN BEGIN 6 // from:
  SAY #16839 /* ~Fine, fine, I meant no offense. No, <CHARNAME>, you are not here for my amusement. You are here because of who and what you are.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #16879 /* ~Ahh, but it was... indirectly. Things like this seem to surround you at every turn, even if you are not the active participant. That is why you are here.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 4.2
  SAY #17005 /* ~You are blunt, as is your life... an existence pushing through everything in its path. That is why you are here, because of who and what you are.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 4.3
  SAY #17008 /* ~You are astute. What could possibly overshadow your heritage as a matter of concern? I will outline exactly what I wish to know.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 10 // from:
  SAY #17013 /* ~No need to scold, Jaheira, <PRO_HESHE> was just trying to turn the conversation in <PRO_HISHER> favor. No, you are here because of who and what you are.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 4.4
  SAY #17014 /* ~Then I shall keep you waiting no longer, though I am certain you do indeed know why we are concerned about you.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 6.0 7.0 8.0 9.0 10.0 11.0
  SAY #17018 /* ~Let me ask you a few things straight away, <CHARNAME>. Nothing too intrusive, I assure you. What are your earliest memories? Are they happy ones?~ */
  IF ~~ THEN REPLY #17032 /* ~I remember running, but I am not sure from what exactly. My stepfather Gorion led the way.~ */ GOTO 13
  IF ~~ THEN REPLY #17036 /* ~Well, I remember coming in that door behind me. Beyond that, it is all a blur. Sorry.~ */ GOTO 14
  IF ~~ THEN REPLY #17037 /* ~I do not have to answer your questions. You know so much about me already; why are you bothering with this?~ */ GOTO 16
  IF ~~ THEN REPLY #17039 /* ~Do you have reason for intruding on my private thoughts? I should like to hear it.~ */ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #17025 /* ~Running, hmm? No doubt from your past. I remember Gorion... the idealist. I was with those who thought it was a mistake. Ahh... I will clarify later.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #17046 /* ~You are very combative. Not good. Not good at all. This only supports my position, as I knew it would. Next question then.~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEIRAJ~ 119
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN GOTO 17
END

IF ~~ THEN BEGIN 15 // from:
  SAY #17061 /* ~No coaching, my dear, he will answer as he must. On to the next question then.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 12.2
  SAY #17062 /* ~Evasive answer. Illustrates your deceptive nature, I am sure. Not good. Next question.~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEIRAJ~ 119
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 13.0 14.1 15.0 16.1 18.0
  SAY #17063 /* ~As a child of Bhaal, have you... violent thoughts?~ */
  IF ~~ THEN REPLY #17072 /* ~No more so than the next person. I use violence where I must and avoid it when I can.~ */ GOTO 19
  IF ~~ THEN REPLY #17073 /* ~I'm having several right now. Really good ones too. You'd laugh if you could see them. Well, no, maybe YOU wouldn't.~ */ GOTO 25
  IF ~~ THEN REPLY #17074 /* ~That is a loaded question. Violence is part of our world. It is unavoidable in some measure.~ */ GOTO 24
END

IF ~~ THEN BEGIN 18 // from: 12.3
  SAY #17082 /* ~Are you always this uncooperative? Yes, I suppose you would be. Basic nature to be objectionable. Not good. Next question.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #17075 /* ~Hmm... must use violence. To be expected from one with such a despicable heritage. ~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEIRAJ~ 121
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN EXTERN ~JAHEIRAJ~ 120
END

IF ~~ THEN BEGIN 20 // from:
  SAY #17092 /* ~Never what? You are clouded by personal feelings. He may not think like us at all. Can you understand an illithid? Or a beholder? He is akin to these. ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 122
END

IF ~~ THEN BEGIN 21 // from:
  SAY #17095 /* ~The questions will continue nonetheless. I do hope there will be no further outbursts.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from:
  SAY #17097 /* ~Deception is woven into <PRO_HISHER> very being, Jaheira. Can you comprehend the thoughts of an illithid? Or a beholder? Your <CHARNAME> is akin to these.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 122
END

IF ~~ THEN BEGIN 23 // from: 21.0 26.0
  SAY #17100 /* ~Now then, <CHARNAME>, what is your favorite color?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 124
END

IF ~~ THEN BEGIN 24 // from: 17.2
  SAY #17101 /* ~Hmm... finds that violence is unavoidable. Certainly to be expected in a creature such as you.~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEIRAJ~ 121
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN EXTERN ~JAHEIRAJ~ 120
END

IF ~~ THEN BEGIN 25 // from: 17.1
  SAY #17176 /* ~Well, no surprises in that answer. Ingrained response, I would assume.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 123
END

IF ~~ THEN BEGIN 26 // from:
  SAY #17206 /* ~Yes, Jaheira, yes I would, because I am not born of evil. This person is proving to be just as I thought <PRO_HESHE> would be.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 27 // from:
  SAY #17217 /* ~Jaheira! I question your loyalty to our cause. My method will become clear in the end. I ask again, <CHARNAME>, what is your favorite color?~ */
  IF ~~ THEN REPLY #17220 /* ~Blue, I would have to say.~ */ GOTO 28
  IF ~~ THEN REPLY #17222 /* ~Red is my color of choice.~ */ GOTO 29
  IF ~~ THEN REPLY #17223 /* ~Yellow is what I prefer.~ */ GOTO 30
  IF ~~ THEN REPLY #17225 /* ~Green is my preference.~ */ GOTO 31
  IF ~~ THEN REPLY #17226 /* ~Black is preferable to any other.~ */ GOTO 32
  IF ~~ THEN REPLY #17234 /* ~Gray is quite pleasant to look at.~ */ GOTO 33
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #17319 /* ~Blue you say! The color of sadness and despair! It should have been obvious! ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 125
END

IF ~~ THEN BEGIN 29 // from: 27.1
  SAY #17336 /* ~Red! The color of blood! I should have guessed!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 126
END

IF ~~ THEN BEGIN 30 // from: 27.2
  SAY #17339 /* ~Yellow! The color of ichor, the blood of gods! Also that of a wound not cleaned!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 127
END

IF ~~ THEN BEGIN 31 // from: 27.3
  SAY #17342 /* ~Green! Jealousy, or the gangrenous limb!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 128
END

IF ~~ THEN BEGIN 32 // from: 27.4
  SAY #17344 /* ~Black like the void! Or shadows! Or death!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 129
END

IF ~~ THEN BEGIN 33 // from: 27.5
  SAY #17347 /* ~Grey! As despair or the ennui and entropy that will claim the world!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 130
END

IF ~~ THEN BEGIN 34 // from:
  SAY #17353 /* ~I suppose in part it does not matter. Obviously, this person causes much disturbance where'er <PRO_HESHE> goes. My interview is just to clarify the matter.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 132
END

IF ~~ THEN BEGIN 35 // from:
  SAY #17442 /* ~You were to bring <PRO_HIMHER> here so that we might have <PRO_HIMHER> here, nothing more. The course of action was always clear.~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN REPLY #17443 /* ~Excuse me, but I am still in the room. What is it you intend?~ */ EXTERN ~JAHEIRAJ~ 133
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN REPLY #17444 /* ~Excuse me, but I am still in the room. What is it you intend?~ */ EXTERN ~JAHEIRAJ~ 134
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN REPLY #17445 /* ~I take it I can expect more of this horrible treatment? ~ */ EXTERN ~JAHEIRAJ~ 133
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN REPLY #17446 /* ~I take it I can expect more of this horrible treatment? ~ */ EXTERN ~JAHEIRAJ~ 134
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN REPLY #17447 /* ~You presume to judge me? What are you to me? Nothing! Enough of this, I would know what you intend!~ */ EXTERN ~JAHEIRAJ~ 133
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN REPLY #17448 /* ~You presume to judge me? What are you to me? Nothing! Enough of this, I would know what you intend!~ */ EXTERN ~JAHEIRAJ~ 134
END

IF ~~ THEN BEGIN 36 // from:
  SAY #17451 /* ~You thought you would bring him here and I would determine he presented no danger? My dear, your emotions have clouded your duty.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 135
END

IF ~~ THEN BEGIN 37 // from:
  SAY #17453 /* ~Well, your mood confirms it. My dear, as a Harper... as a DRUID, how can you allow <PRO_HIMHER> to walk around freely? Think of the effects on balance!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 136
END

IF ~~ THEN BEGIN 38 // from:
  SAY #17455 /* ~It is simply not worth the risk. No, there is no choice in the matter. <CHARNAME>, you are to be... confined.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 138
END

IF ~~ THEN BEGIN 39 // from:
  SAY #17456 /* ~No, but you only needed to know enough to bring them here. Extraneous information would have endangered the mission. As Harpers, we...~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 137
END

IF ~~ THEN BEGIN 40 // from:
  SAY #17458 /* ~We have a greater duty to maintain the balance. How can you, as a Harper... as a DRUID, sanction the freedom of this person? What will <PRO_HESHE> do to the balance?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 136
END

IF ~~ THEN BEGIN 41 // from:
  SAY #17460 /* ~Nothing so barbaric. Imprisonment to contain the chaos <PRO_HESHE> might sow, either intentionally or unwittingly. It is a humane solution.~ */
  IF ~~ THEN REPLY #17461 /* ~Sounds monstrous to me! I will not have it! You'll never get me in any cell!~ */ GOTO 42
  IF ~~ THEN REPLY #17462 /* ~And where am I to be locked away? I hope someplace with a view?~ */ GOTO 42
  IF ~~ THEN REPLY #17463 /* ~And you assume I will submit to this? That is not very likely. ~ */ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0 41.1 41.2
  SAY #17464 /* ~No, <CHARNAME>, I mean the spell "imprisonment." You will find yourself in a small container a few leagues under the earth. Quite peaceful.~ */
  IF ~~ THEN REPLY #17465 /* ~This will not happen! I will fight to the last! You will not contain me!~ */ GOTO 43
  IF ~~ THEN REPLY #17466 /* ~You've no right to do this. I will not allow it.~ */ GOTO 43
  IF ~~ THEN REPLY #17467 /* ~You are welcome to try, but I doubt you shall succeed. I am in the right here!~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1 42.2
  SAY #17468 /* ~You have no voice here and little choice in the matter. Certainly you can fight, but there are six Harpers to contend with. The odds are quite clearly...~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 139
END

IF ~~ THEN BEGIN 44 // from:
  SAY #17476 /* ~Quite the effect you have on the ladies, <CHARNAME>. It suits your nature. Defend yourself if you must, but I intend to prevent your madness from spreading!~ */
  IF ~~ THEN DO ~EraseJournalEntry(4838)
EraseJournalEntry(4840)
EraseJournalEntry(4841)
EraseJournalEntry(47980)
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",EscapeArea())
SetGlobal("JaheiraAbandoned","GLOBAL",1)
SetGlobal("HarperFight","GLOBAL",1)~ SOLVED_JOURNAL #47982 /* ~Summoned to the Harper Hold

I presented myself before the Harpers at their base and discovered that I was there only to bolster the ambitions of a man by the name of Galvarey. Imprisoning the "child of Bhaal" to restore the balance, as he claimed, would improve his position amongst the Harpers and bolster his chance of obtaining the position of Herald.

Jaheira had apparently brought me there to show Galvarey my true nature, but the decision had obviously already been made. She was upset, but could not take arms against her own kind. She fled as I fought against Galvarey and his fellow Harpers. I won... but Jaheira is now gone.~ */ EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #17478 /* ~You have made a mistake, Jaheira. With <PRO_HISHER> imprisonment, I could get sponsored as Herald! But now you fight the Harpers with this monster!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 143
END

IF ~~ THEN BEGIN 46 // from:
  SAY #17482 /* ~The fervor you inspire is dangerous, <CHARNAME>. Your imprisonment will help stop the spread of such chaos. When I am Herald, things will change.~ */
  IF ~~ THEN DO ~EraseJournalEntry(4838)
EraseJournalEntry(4840)
EraseJournalEntry(4841)
EraseJournalEntry(47980)
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",EscapeArea())
SetGlobal("JaheiraAbandoned","GLOBAL",1)
SetGlobal("HarperFight","GLOBAL",1)
~ JOURNAL #47982 /* ~Summoned to the Harper Hold

I presented myself before the Harpers at their base and discovered that I was there only to bolster the ambitions of a man by the name of Galvarey. Imprisoning the "child of Bhaal" to restore the balance, as he claimed, would improve his position amongst the Harpers and bolster his chance of obtaining the position of Herald.

Jaheira had apparently brought me there to show Galvarey my true nature, but the decision had obviously already been made. She was upset, but could not take arms against her own kind. She fled as I fought against Galvarey and his fellow Harpers. I won... but Jaheira is now gone.~ */ EXIT
END
