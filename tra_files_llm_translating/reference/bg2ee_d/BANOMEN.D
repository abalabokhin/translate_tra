// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BANOMEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BANOMEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #2639 /* ~Aye, like a bird of raw and flaming power... You don't talk much, do you?~ [ANOMEN47] */
  IF ~~ THEN EXTERN ~BAERIE~ 20
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2641 /* ~You hesitate in your speech as if you are considering what to say next. Knights, such as myself, must be speaking with people constantly.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 21
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2643 /* ~Ha, I do not have the time to be frightened. And besides... the Order cannot turn me aside forever.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2649 /* ~You cannot always win, can you...?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 23
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2653 /* ~Run along then. I still have some prayers that I must get through before the sun again touches the earth with its rays.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 24
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2656 /* ~I need no pressure from you, Aerie. Leave me be.~ [ANOMEN48] */
  IF ~~ THEN EXTERN ~BAERIE~ 26
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2658 /* ~That's just it, isn't it? I was almost a paladin. I was almost strong enough. Well, almost isn't good enough, Aerie... so no, it doesn't mean a thing. Not anymore.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 27
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2661 /* ~Get out, girl! Did you hear me? I won't have you hounding me! Get out!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenChasesAerie","GLOBAL",1)
SetGlobalTimer("AnomenAttacksAerie","GLOBAL",30)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #7492 /* ~ 'Tis very unwise to meddle with the cornerstone of civilized life in the Faerûn. The brotherhood has brought peace to tumult, so that good might prevail over darkness.~ [ANOMEN63] */
  IF ~~ THEN EXTERN ~BEDWIN~ 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #7493 /* ~You'd best watch your tongue, spellfiddler, as your deliverance from this squalid plane may be at the point of a sword.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #33 /* Triggers after states #: 27 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  InParty("Edwin")
See("Edwin")
Gender("Edwin",FEMALE)
!StateCheck("Edwin",STATE_SLEEPING)
Global("BAnomen1","LOCALS",0)
~ THEN BEGIN 10 // from:
  SAY #6935 /* ~Hey hey hey, Edwina! I shall be your champion at the next tournament that we come to if only you give me a piece of your robe, uh, that is, dress to adorn my shield.~ [ANOMEN49] */
  IF ~~ THEN DO ~SetGlobal("BAnomen1","LOCALS",1)
~ EXTERN ~BEDWIN~ 104
END

IF ~~ THEN BEGIN 11 // from:
  SAY #6936 /* ~Fair Edwina, I am truly bereft by your nonacceptance. It is tragic when a knight has no fair maiden to moon over. Heh he he...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #35 /* Triggers after states #: 605 27 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("BAnomen2","LOCALS",0)
Global("AnomenMatch","GLOBAL",0)
!Global("AnomenIsKnight","GLOBAL",1)
!Global("AnomenIsNotKnight","GLOBAL",1)
Global("AnomenJamie","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #8186 /* ~In time, I shall surely command more respect with these fools. 'Tis hardly much of a party that you have put together.~ [ANOMEN66] */
  IF ~~ THEN REPLY #8165 /* ~An ancient adage this is, yet fitting: If you've nothing pleasant to say, Anomen, say nothing at all.~ */ DO ~SetGlobal("AnomenJamie","GLOBAL",1)
SetGlobal("BAnomen2","LOCALS",1)
~ GOTO 13
  IF ~~ THEN REPLY #8185 /* ~How might you command more respect, Anomen?~ */ DO ~SetGlobal("AnomenJamie","GLOBAL",1)
SetGlobal("BAnomen2","LOCALS",1)
~ GOTO 573
  IF ~~ THEN REPLY #8187 /* ~I'm not in the mood for your complaining. Silence yourself and fall back into line.~ */ DO ~SetGlobal("AnomenJamie","GLOBAL",1)
SetGlobal("BAnomen2","LOCALS",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #8188 /* ~If one cannot take criticism, then one has no right to travel these roads. I've put up with criticism all of my life. Once I become a knight, I shall put up with no more.~ */
  IF ~~ THEN REPLY #8189 /* ~Becoming a knight seems quite important to you.~ */ GOTO 575
  IF ~~ THEN REPLY #8190 /* ~Are you calling me weak-willed?~ */ GOTO 574
  IF ~~ THEN REPLY #8191 /* ~Look, it matters not. I've no patience for your complaining today. Silence yourself and fall back into line.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 573.0
  SAY #8192 /* ~With my knighthood, I shall be above the petty concerns of a field officer for the Order. That is where I shall command more respect.~ */
  IF ~~ THEN REPLY #8193 /* ~Becoming a knight seems quite important to you.~ */ GOTO 575
  IF ~~ THEN REPLY #8194 /* ~I'm not in the mood for your complaining. Silence yourself and fall back into line.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.2 13.2 14.1 16.1
  SAY #8195 /* ~I pity your father, Gorion, that he would have to put up with such foul moods. I shall leave you to fester.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 574.0
  SAY #8196 /* ~With my knighthood, I shall be above the petty concerns of a field officer for the Order. That is where I shall command more respect.~ */
  IF ~~ THEN REPLY #8197 /* ~Becoming a knight seems quite important to you.~ */ GOTO 575
  IF ~~ THEN REPLY #8198 /* ~Look, it matters not. I've no patience for your complaining today. Silence yourself and fall back into line.~ */ GOTO 15
END

IF ~~ THEN BEGIN 17 // from: 575.0
  SAY #8200 /* ~In short, I've bettered myself in every way so that I might someday be Judged worthy of knighthood. ~ */
  IF ~~ THEN REPLY #8202 /* ~Why are you not happy with your current position? You command respect as a warrior-cleric, do you not?~ */ GOTO 576
  IF ~~ THEN REPLY #8204 /* ~What made you want to become a knight?~ */ GOTO 577
  IF ~~ THEN REPLY #8206 /* ~This is all very interesting, but I hardly think that I have time to hear it. Perhaps on another day.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2 19.1
  SAY #8207 /* ~You asked. I pity your father, Gorion, that he would have to put up with such foul moods. I shall leave you to fester.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 576.0
  SAY #8208 /* ~A knight, however, has something of the stature that a paladin enjoys. ~ */
  IF ~~ THEN REPLY #8209 /* ~What made you want to become a knight?~ */ GOTO 577
  IF ~~ THEN REPLY #8210 /* ~This all seems rather petty. I do not wish to hear anymore of this.~ */ GOTO 18
END

IF ~~ THEN BEGIN 20 // from: 577.0
  SAY #8211 /* ~I've always dreamed of being a knight from the first time I saw an armored column from my mother's arm. Someday, I will thunder by beneath the Radiant Heart pennant.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #8216 /* ~But time has passed quickly. We've adventuring to do, and I suggest that we get back to it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #37 /* Triggers after states #: 616 605 27 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("BAnomen3","LOCALS",0)
~ THEN BEGIN 22 // from:
  SAY #8217 /* ~Ugh. These pathetic skirmishes of ours aren't worth the time I spend cleaning my weapons after the battle. Ah, the Order's campaign against the Hillgnasher giants—now that brought the blood up!~ [ANOMEN64] */
  IF ~~ THEN REPLY #8221 /* ~You served in campaigns against the giants?~ */ DO ~SetGlobal("BAnomen3","LOCALS",1)
~ GOTO 23
  IF ~~ THEN REPLY #8222 /* ~I don't care. Keep quiet and fall back into line.~ */ GOTO 24
  IF ~~ THEN REPLY #8223 /* ~You are very arrogant, Anomen.~ */ DO ~SetGlobal("BAnomen3","LOCALS",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #8224 /* ~Aye, and a bloody campaign it was. I slew twenty of the beasts during that scorching summer. ~ */
  IF ~~ THEN REPLY #8225 /* ~Very impressive. I can see how you might find these incidental skirmishes a bit easy.~ */ GOTO 26
  IF ~~ THEN REPLY #8226 /* ~Twenty giants, Anomen? I find that hard to believe. You are very arrogant.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #8228 /* ~Your skills in conversation are matched only by your inability to be friendly. So be it. I shall speak of this another time.~ */
  IF ~~ THEN DO ~SetGlobal("BAnomen3","LOCALS",0)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 22.2 23.1
  SAY #8231 /* ~Arrogant or extremely competent. Believe what you wish; my tale is true.~ */
  IF ~~ THEN DO ~SetGlobal("BAnomen3","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.0
  SAY #8232 /* ~This is true. Still, I should not complain. These incidental battles are a part of life and are over so quickly that they cause only a little inconvenience.~ */
  IF ~~ THEN DO ~SetGlobal("BAnomen3","LOCALS",1)
~ EXIT
END

IF WEIGHT #32 /* Triggers after states #: 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  AreaType(OUTDOOR)
!AreaType(CITY)
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
CombatCounter(0)
Global("BAnomen4","LOCALS",1)
~ THEN BEGIN 27 // from:
  SAY #8237 /* ~When we sleep in the field, there is always the chance that we will be beset by foes, yes? Hm, I cannot help but be reminded of my father at these times.~ [ANOMEN65] */
  IF ~  Global("TalkedCor","GLOBAL",0)
~ THEN REPLY #8240 /* ~How so?~ */ DO ~SetGlobal("BAnomen4","LOCALS",2)
~ GOTO 578
  IF ~  Global("TalkedCor","GLOBAL",1)
~ THEN REPLY #37393 /* ~How so?~ */ DO ~SetGlobal("BAnomen4","LOCALS",2)
~ GOTO 580
  IF ~~ THEN REPLY #8241 /* ~I care not for your childhood memories, Anomen.~ */ DO ~SetGlobal("BAnomen4","LOCALS",2)
~ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 579.0
  SAY #8242 /* ~Loud noises at night have a startling effect on me to this day. Perhaps this is a good thing, seeing as no creature can sneak up on a light sleeper.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 27.2
  SAY #8348 /* ~Obviously you have not gotten enough sleep. I shall leave you be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.0
  SAY #8349 /* ~But it matters not. I am no longer under his thumb. I've no reason to return to my father's house. Let us get back to sleep. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #8417 /* ~And what shall I tell you of?~ [ANOMEN61] */
  IF ~~ THEN EXTERN ~BYOSHIM~ 49
END

IF ~~ THEN BEGIN 32 // from:
  SAY #8419 /* ~Very well. Two summers past, chosen squires of Torm were invited to a tournament in Riatavin. I traveled as the captain of our delegation, of course.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 50
END

IF ~~ THEN BEGIN 33 // from: 581.0
  SAY #8432 /* ~It would have been a veritable slaughter had I not kept my wits about me. ~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 51
END

IF ~~ THEN BEGIN 34 // from:
  SAY #8439 /* ~I jumped on its back and impaled it through the spine with my spear.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 52
END

IF ~~ THEN BEGIN 35 // from:
  SAY #8456 /* ~I only did what I had to as captain of the group. The Order would have frowned heavily had I let the novice fools be diced by the creature.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 36 // from:
  SAY #8464 /* ~I assure you, noble Keldorn, that I am well versed in the statutes and moral laws of the Order.~ [ANOMEN55] */
  IF ~~ THEN EXTERN ~BKELDOR~ 23
END

IF ~~ THEN BEGIN 37 // from:
  SAY #8472 /* ~I know what you're about, Keldorn. Let me worry about training, and you may worry about your own affairs.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 24
END

IF ~~ THEN BEGIN 38 // from:
  SAY #8474 /* ~I shall take, Sir Keldorn, what path I deem appropriate. I have not bothered you, so it seems rude that you find the time to bother me.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 25
END

IF ~~ THEN BEGIN 39 // from:
  SAY #8490 /* ~Sir Keldorn, I thought that I made it clear the last time you brought this up: I have no need of further lessons, especially from you! I near my knighthood now.~ [ANOMEN56] */
  IF ~~ THEN EXTERN ~BKELDOR~ 130
END

IF ~~ THEN BEGIN 40 // from:
  SAY #8495 /* ~If that is so, then there is no reason that you need to be my teacher. Life will take care of it for you.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 28
END

IF ~~ THEN BEGIN 41 // from:
  SAY #8499 /* ~My thanks, Sir Keldorn. You're a fine example of honor and chivalry, and all in the Order look up to you. I feel that I must apologize for being rude to you before—the brashness of youth, as you have said.~ [ANOMEN57] */
  IF ~~ THEN EXTERN ~BKELDOR~ 30
END

IF ~~ THEN BEGIN 42 // from: 582.0
  SAY #8514 /* ~You've never known a day of hardship in your life, and yet you think that you know all! To the Hells with you, Keldorn!~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 32
END

IF ~~ THEN BEGIN 43 // from:
  SAY #8518 /* ~There is nothing wrong with my life that hasn't been caused by your ilk! I should kill you for treating me like a child.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 33
END

IF ~~ THEN BEGIN 44 // from:
  SAY #8522 /* ~Your words hold no meaning to me. Save them, ere I take mind to shove them back down your throat.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #8535 /* ~Oh, you are pathetic, Keldorn. You are a hypocrite and a liar! You care nothing for me, only for your honor. Why should I believe anything you say? I'd spit in your face, but you aren't worth even that!~ [ANOMEN59] */
  IF ~~ THEN EXTERN ~BKELDOR~ 35
END

IF ~~ THEN BEGIN 46 // from: 583.0
  SAY #8541 /* ~I am an instrument of justice, a redeemer of the weak, protector of the righteous and the fallen alike. I do this because I am compelled by forces beyond my ken. You?~ */
  IF ~~ THEN EXTERN ~BVICONI~ 11
END

IF ~~ THEN BEGIN 47 // from:
  SAY #8542 /* ~Well, Viconia, you don't have to sleep so far away next time. Your hands across these muscles would be more welcome than the brush of canvas, I'd venture.~ */
  IF ~~ THEN REPLY #8544 /* ~Anomen, snap out of it. She's playing you like a cheap violin.~ */ EXTERN ~BVICONI~ 12
  IF ~~ THEN REPLY #8558 /* ~Could you two wait until tonight before you start talking dirty and whispering sweet nothings?~ */ GOTO 586
  IF ~~ THEN REPLY #8559 /* ~Hey, Anomen... step aside! From where I'm standing, it doesn't look much like Viconia's buying what you're selling. ~ */ GOTO 584
END

IF ~~ THEN BEGIN 48 // from:
  SAY #8546 /* ~The line was crossed when your cursed Order dumped me like useless garbage. Stand and fight, maggot! I've been pushed too far!~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 36
END

IF ~~ THEN BEGIN 49 // from:
  SAY #8549 /* ~Die, you bastard!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenKeldornFight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 585.0
  SAY #8563 /* ~And what would you do if I don't move away? Berate me, coward? Tell me a story about Gorion until I fall asleep?~ */
  IF ~~ THEN REPLY #8564 /* ~Take that back. Step away, and I'll leave you your limbs and your breath.~ */ GOTO 586
  IF ~~ THEN REPLY #8565 /* ~Let's just keep it together and let this slide. It's not worth arguing about.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.1
  SAY #8566 /* ~Hah! Typical! You're worse than a bureaucrat. All talk, no action. It's all I've come to expect from you, <CHARNAME>. Filling the air with words and not the song of steel.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from: 586.0
  SAY #8567 /* ~Your territorial instinct is commendable, but sorely misguided. A woman's treats are no cause.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 13
END

IF WEIGHT #38 /* Triggers after states #: 616 605 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  See("Korgan")
InParty("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
Global("BAnomen5","LOCALS",0)
CombatCounter(0)
~ THEN BEGIN 53 // from:
  SAY #8726 /* ~I have been watching you in combat, Korgan. You fight well... for the unblessed. Perhaps the blood sacrifices that you make to your... primitive gods?... work after all.~ [ANOMEN50] */
  IF ~~ THEN DO ~SetGlobal("BAnomen5","LOCALS",1)
~ EXTERN ~BKORGAN~ 83
END

IF ~~ THEN BEGIN 54 // from:
  SAY #8802 /* ~Do not insult my faith, short one.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 84
END

IF ~~ THEN BEGIN 55 // from:
  SAY #8808 /* ~ 'Tis obvious, dwarf, that you speak out of jealousy. So too would I, in your position.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 85
END

IF ~~ THEN BEGIN 56 // from:
  SAY #8811 /* ~I shall not stand here and listen to this dwarven self-loathing any longer. Truly, you are the one who wallows though in self-pity.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #39 /* Triggers after states #: 616 605 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  InParty("Jaheira")
See("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
Global("BAnomen6","LOCALS",0)
~ THEN BEGIN 57 // from:
  SAY #8821 /* ~Lady Jaheira, it seems quite strange to me that a woman of clearly noble past would choose the life of an adventurer. What has brought you to this dangerous path?~ [ANOMEN51] */
  IF ~~ THEN DO ~SetGlobal("BAnomen6","LOCALS",1)
~ EXTERN ~BJAHEIR~ 22
END

IF ~~ THEN BEGIN 58 // from:
  SAY #8895 /* ~Of course not. The righteous path ever beckons. It is merely a dividend of the Order that a member can make a place for himself in this difficult world.~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 23
END

IF ~~ THEN BEGIN 59 // from:
  SAY #8903 /* ~It does, but I assure you that you will not be disappointed.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #41 /* Triggers after states #: 617 616 605 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("AnomenIsKnight","GLOBAL",0)
Global("AnomenIsNotKnight","GLOBAL",0)
Global("BAnomen7","LOCALS",0)
~ THEN BEGIN 60 // from:
  SAY #9108 /* ~In truth, when the Order sees my worth, I'll no longer need to travel with lowly folk such as you there, halfling.~ [ANOMEN52] */
  IF ~~ THEN DO ~SetGlobal("BAnomen7","LOCALS",1)
~ EXTERN ~BMAZZY~ 0
END

IF ~~ THEN BEGIN 61 // from:
  SAY #9109 /* ~Never will I heed a lowly halfling! Hold your tongue lest I cut it from your cursed mouth.~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 1
END

IF ~~ THEN BEGIN 62 // from:
  SAY #9110 /* ~Your implication is correct. You are no paladin, nor shall you ever be. Learn your place, for I shall suffer your delusions no longer.~ */
  IF ~~ THEN REPLY #9129 /* ~Enough! Silence yourself and fall behind me now! We haven't the time to waste on these pointless arguments.~ */ GOTO 63
  IF ~~ THEN REPLY #9133 /* ~No more bickering. We are a party and should act as such.~ */ GOTO 64
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #9111 /* ~We have greater responsibilities, so I shall fall behind you. But do not accustom yourself to ordering me about like a common peasant.~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 2
END

IF ~~ THEN BEGIN 64 // from: 62.1
  SAY #9112 /* ~As you will have it. I shall stay my hand for now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #42 /* Triggers after states #: 617 616 605 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("BAnomen8","LOCALS",0)
~ THEN BEGIN 65 // from:
  SAY #9113 /* ~ 'Tis truly an adventure for the weak-willed. I've fought campaigns against the Hillgnasher giants and slew twenty of the foul beasts.~ [ANOMEN53] */
  IF ~~ THEN DO ~SetGlobal("BAnomen8","LOCALS",1)
~ EXTERN ~BJAN~ 0
END

IF ~~ THEN BEGIN 66 // from:
  SAY #9114 /* ~You have not, and I've no wish to hear it.~ */
  IF ~~ THEN EXTERN ~BJAN~ 1
END

IF ~~ THEN BEGIN 67 // from:
  SAY #9115 /* ~I warn you, gnome. Cease your prattling immediately!~ */
  IF ~~ THEN EXTERN ~BJAN~ 4
END

IF ~~ THEN BEGIN 68 // from:
  SAY #9117 /* ~I'll suffer no insults from you, runtish one!~ */
  IF ~~ THEN EXTERN ~BJAN~ 7
END

IF ~~ THEN BEGIN 69 // from:
  SAY #9119 /* ~I shall not forget this, gnome! Your blood will flow yet!~ */
  IF ~~ THEN EXTERN ~BJAN~ 8
END

IF ~~ THEN BEGIN 70 // from:
  SAY #9120 /* ~I did, actor... So you can stop pushing your weight around and leave the fighting to those of us who can handle the front line.~ [ANOMEN46] */
  IF ~~ THEN EXTERN ~BHAERDA~ 5
END

IF ~~ THEN BEGIN 71 // from:
  SAY #9121 /* ~Look, harlequin, go on and tell your tales... I'm sure someone here believes them. Now get out of my sight before I skewer you and your liar's soul.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #9122 /* ~Heresy is a devil's bellow, dwarf. My service is to my lord.~ [ANOMEN60] */
  IF ~~ THEN EXTERN ~BKORGAN~ 8
END

IF ~~ THEN BEGIN 73 // from:
  SAY #9123 /* ~My god has a face and name, heretic. He leaves me free to draw his grand design upon the souls of the lapsed and faithless.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #44 /* Triggers after states #: 620 617 616 605 614 568 546 520 516 496 472 452 439 425 409 400 386 372 358 341 323 311 285 276 262 244 231 220 208 192 173 153 135 123 106 79 even though they appear after this state */
~  Global("AnomenIsKnight","GLOBAL",1)
InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
Global("BAnomen9","LOCALS",0)
~ THEN BEGIN 74 // from:
  SAY #10980 /* ~I wish to thank you, teacher... for all your help in the past. I do not think I ever said such to you before, Keldorn.~ [ANOMEN54] */
  IF ~~ THEN DO ~SetGlobal("BAnomen9","LOCALS",1)
~ EXTERN ~BKELDOR~ 59
END

IF ~~ THEN BEGIN 75 // from:
  SAY #10984 /* ~Aye, Keldorn... They say the best teachers are those with the patience to instruct the foolish... I know I have not always been the easiest of students.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 60
END

IF ~~ THEN BEGIN 76 // from:
  SAY #10990 /* ~I suppose that is true. Thank you... for everything.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #20057 /* ~I must. It is what pushes me forward. Doubt is the enemy.~ [ANOMEN62] */
  IF ~~ THEN EXTERN ~BJAHEIR~ 34
END

IF ~~ THEN BEGIN 78 // from:
  SAY #20064 /* ~The whole issue is not important. There is only the here and now, and what can be done within.~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 35
END

IF WEIGHT #0 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",2)
~ THEN BEGIN 79 // from:
  SAY #34904 /* ~I prithee, my lady... it fills me with no small amount of wonder that you have not asked me of my journeys ere we met? We have traveled a short while, and yet we know next to nothing of each other.~ [ANOMEN67] */
  IF ~~ THEN REPLY #34905 /* ~I am not interested in hearing of your travels, Anomen.~ */ GOTO 80
  IF ~~ THEN REPLY #34906 /* ~And that's exactly the way I like it.~ */ GOTO 81
  IF ~~ THEN REPLY #34907 /* ~All right, then... tell me of your journeys, if you wish.~ */ GOTO 82
  IF ~~ THEN REPLY #34908 /* ~Sorry, Anomen, this is no time to speak.~ */ GOTO 86
END

IF ~~ THEN BEGIN 80 // from: 79.0 91.0 93.0
  SAY #34909 /* ~I am interested in hearing something of yours, however, my lady. I have been told a little of your deeds in the Sword Coast, albeit they do sound quite fanciful and exaggerated.~ */
  IF ~~ THEN REPLY #34910 /* ~No more than your tales do, Anomen.~ */ GOTO 101
  IF ~~ THEN REPLY #34911 /* ~Well, most stories do grow with the telling, Anomen. My story is no more exceptional than anyone else's.~ */ GOTO 88
  IF ~~ THEN REPLY #34912 /* ~I assure you, whatever you have heard is likely true.~ */ GOTO 89
END

IF ~~ THEN BEGIN 81 // from: 79.1
  SAY #34913 /* ~As you wish, my lady. 'Tis disconcerting to me that you wish to remain so secretive and mysterious, but not completely unexpected from a woman.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 82 // from: 79.2
  SAY #34914 /* ~There is precious little to tell, although my few adventures have been glorious indeed. The path to knighthood is a long one, however... hence the need for my travels.~ */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #34915 /* ~But a few of my deeds have reached the ears of bards. Battle is commonplace enough throughout Amn, and the Order has fielded its army many times in recent years.~ */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #34916 /* ~Most recently, however... let me think... I was with our men when the orcs came down into the Ommlur Hills once again.~ */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #34919 /* ~In great numbers, they are a force to fear... but individually, they are no match for a warrior. I myself was able to fight through many of them alone and take the head of one of their foul chieftains.~ */
  IF ~~ THEN REPLY #34920 /* ~That sounds very impressive.~ */ GOTO 90
  IF ~~ THEN REPLY #34921 /* ~That hardly sounds likely.~ */ GOTO 87
  IF ~~ THEN REPLY #34922 /* ~I have little patience for such foolishness and lies, Anomen.~ */ GOTO 92
END

IF ~~ THEN BEGIN 86 // from: 79.3
  SAY #34924 /* ~Aye, perhaps you are right, my lady. The broadening of our acquaintance will have to be moved to another time, it seems.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 87 // from: 85.1
  SAY #34926 /* ~You wound me, fair lady. I may focus on my deeds more than those of some of my brothers-in-arms, but they are the truth. Is there reason for you to doubt me so?~ */
  IF ~~ THEN REPLY #34928 /* ~No, I suppose not.~ */ GOTO 94
  IF ~~ THEN REPLY #34929 /* ~There may be some truth in your tales, Anomen, but the truth is in the essence only. I cannot imagine anyone accomplishing the feats you describe.~ */ GOTO 97
  IF ~~ THEN REPLY #34931 /* ~Your tales have the ring of self-importance and an overblown imagination, Anomen.~ */ GOTO 98
END

IF ~~ THEN BEGIN 88 // from: 80.1
  SAY #34933 /* ~Aye, that has a ring of truth. I did not think that you truly stopped a war in the north on your own, skilled as you might be. Rumor brings exaggeration, I am told.~ */
  IF ~~ THEN REPLY #34935 /* ~Actually, that part is true. I did stop a war with Amn several months ago.~ */ GOTO 89
  IF ~~ THEN REPLY #34936 /* ~Actually, I did stop a war with Amn several months ago... but I didn't do it on my own, of course.~ */ GOTO 99
  IF ~~ THEN REPLY #34937 /* ~You speak the truth, as always.~ */ GOTO 101
END

IF ~~ THEN BEGIN 89 // from: 80.2 88.0
  SAY #34938 /* ~Hmph. I find it hard to believe that one woman alone could have performed such deeds. Perhaps you are not aware of the scope of the tales that I have been told.~ */
  IF ~~ THEN REPLY #34939 /* ~You find it hard to believe that I have done such things... or is it solely because I am a woman?~ */ GOTO 101
  IF ~~ THEN REPLY #34940 /* ~I didn't do it alone, Anomen, but my life has been nothing but danger and adventure since I left Candlekeep.~ */ GOTO 99
  IF ~~ THEN REPLY #34941 /* ~Perhaps you're right... the tales have probably grown larger as time has passed.~ */ GOTO 103
  IF ~~ THEN REPLY #34942 /* ~You'll keep your insulting comments to yourself, priest, or you'll lose your tongue.~ */ GOTO 105
END

IF ~~ THEN BEGIN 90 // from: 85.0 95.0 96.0
  SAY #34943 /* ~Aye, it has been a struggle to prove my worth to the Order. I wish nothing more than to ride into battle with the crest of the Radiant Heart flying over my head.~ */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #34946 /* ~But I speak too much of my own deeds. One would think me preoccupied with pride. I would not blame you were you not interested in hearing tales of my prowess, truly.~ */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 92 // from: 85.2
  SAY #34949 /* ~You wound me, lady. I have gone to great pains to prove my worth to the knights, performing feats greater than those of ordinary men. I do not exaggerate.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0 97.0
  SAY #34950 /* ~Have I given you reason to treat me so harshly? Perhaps I speak too much of myself. 'Tis a vanity that will be my downfall. I do not blame you if you are uninterested in my history.~ */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 94 // from: 87.0
  SAY #34953 /* ~Then I would thank you to give me the benefit of the doubt. You once told me you were a force righteous, and I have allowed the possibility no matter my occasional doubts.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
~ THEN GOTO 95
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 94.0
  SAY #34954 /* ~I apologize if I am not as charming as some. I had to fight for my place as a squire without the benefit of a patron father and the wealth that goes with it.~ */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 96 // from: 94.1
  SAY #34955 /* ~I apologize if I am not as charming as Keldorn here. I had to fight for my place as a squire, without the benefit of a patron father and the privilege that goes with it.~ */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 97 // from: 87.1
  SAY #34958 /* ~My prowess is true, dear lady. One must perform great feats to attain knighthood in the Order, and I am no liar.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 98 // from: 87.2
  SAY #34960 /* ~I cannot imagine why you injure me so. I have done nothing but serve your cause faithfully. If this is what you truly think, then I would prefer to ride in silence.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 99 // from: 88.1 89.1
  SAY #34967 /* ~Well, of course you had fellow companions who aided you then as now. And together you performed deeds as great as those I hope to accomplish in your service.~ */
  IF ~~ THEN GOTO 100
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #34968 /* ~A wondrous thing, indeed. Perhaps you will tell me more, <CHARNAME>, as we walk... I would hear more of these former companions of yours and your valiant tales of the Sword Coast.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 101 // from: 80.0 88.2 89.0
  SAY #34971 /* ~I suspect a taint of sarcasm in your voice, my lady. I do not discount your deeds entirely... I have seen you in action, and you are quite impressive; do not misunderstand me.~ */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0 105.0
  SAY #34972 /* ~Perhaps another time, <CHARNAME>, when you are less suspicious of me, you might relent and tell me more of your former companions and a tale or two from your time in the north.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 103 // from: 89.2
  SAY #34978 /* ~Maybe. Although I know that you are capable of impressive feats yourself, my lady. I have been bewildered by your competency while in action. 'Tis most wondrous, for a woman.~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #34979 /* ~But I mean no criticism by it. I have had little experience with the fairer sex in my time and likely speak as a blunt tool. Perhaps some other time you will tell me more of your own feats.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from: 89.3
  SAY #34981 /* ~I mean no insult, my lady. I have little enough experience with the fairer sex; I likely speak as a blunt tool. I have witnessed your prowess with my own eyes.~ */
  IF ~~ THEN GOTO 102
END

IF WEIGHT #1 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",4)
~ THEN BEGIN 106 // from:
  SAY #34998 /* ~How much do you know of my Order of the Most Radiant Heart?~ [ANOMEN68] */
  IF ~~ THEN REPLY #35022 /* ~Not very much, I'm afraid.~ */ GOTO 107
  IF ~~ THEN REPLY #35023 /* ~A little.~ */ GOTO 112
  IF ~~ THEN REPLY #35025 /* ~All I know is that it is full of arrogant and pompous knights like yourself.~ */ GOTO 113
  IF ~~ THEN REPLY #35026 /* ~I don't care to discuss this right now, Anomen.~ */ GOTO 114
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #35106 /* ~Then you should be made aware of it, certainly. It is the greatest force for righteousness in Faerûn... an army of knights and paladins ready to combat evil wherever it may be found.~ */
  IF ~~ THEN GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 107.0 112.0
  SAY #35107 /* ~We exist to serve, but we follow no commands except those of our hearts and our conscience. 'Tis a rare thing that can stand up to the full array of the Order's armies, my lady.~ */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #35108 /* ~I do not understand why the Order does not take control of the council, personally. It could do far more to turn this into a fair and equitable land, don't you think?~ */
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~BKELDOR~ 125
  IF ~  !IfValidForPartyDialogue("Keldorn")
~ THEN GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.1
  SAY #35111 /* ~I mean... think of all the suffering your average commoner must endure. The hunger, the inequity and injustices... the rebellions in the south. All things of chaos.~ */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 111 // from: 110.0
  SAY #35112 /* ~Surely these things would not occur with the Order placed in command... a force of true goodness and honest brotherhood? It baffles me why more people don't see it.~ */
  IF ~~ THEN REPLY #35130 /* ~I agree... there is a lot more that the Order could do.~ */ GOTO 117
  IF ~~ THEN REPLY #35131 /* ~I disagree... the Order should remain separate from such things.~ */ GOTO 118
  IF ~~ THEN REPLY #35132 /* ~I have no opinion on the matter.~ */ GOTO 119
  IF ~~ THEN REPLY #35134 /* ~You're an idiot, Anomen. It's no wonder you haven't become a knight yet.~ */ GOTO 120
END

IF ~~ THEN BEGIN 112 // from: 106.1
  SAY #35113 /* ~You have heard of it? That is good. I have always been in awe of the Order, ever since I was a child... a force of righteous knights and paladins in a brotherhood of arms.~ */
  IF ~~ THEN GOTO 108
END

IF ~~ THEN BEGIN 113 // from: 106.2
  SAY #35114 /* ~I... I apologize most humbly, my lady, if I have given offense. I did not mean to come across as such an overbearing lout. I shall refrain from bothering you further.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 114 // from: 106.3
  SAY #35117 /* ~Ah. You are a quiet one, <CHARNAME>, it seems. Well, I'll not drag your tongue along the ground. Let us continue our journey quietly, then.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 115 // from:
  SAY #35118 /* ~I have long since passed the time when I needed a knight of the Order to answer my every thought, Sir Keldorn. I have heard many express the idea you repeat, and I disagree with it.~ */
  IF ~~ THEN GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 115.0
  SAY #35119 /* ~There is far too much inequity and injustice for the common man... the Order could do much to eradicate such hopeless existences. What do you think, my lady?~ */
  IF ~~ THEN REPLY #35120 /* ~I agree with Keldorn. Your Order must remain separate to maintain its purity.~ */ GOTO 118
  IF ~~ THEN REPLY #35121 /* ~I think you're right... there's a lot more the Order could do.~ */ GOTO 117
  IF ~~ THEN REPLY #35127 /* ~I have no opinion on the matter.~ */ GOTO 119
  IF ~~ THEN REPLY #35129 /* ~I think you're an idiot, Anomen.~ */ GOTO 120
END

IF ~~ THEN BEGIN 117 // from: 111.0 116.1
  SAY #35135 /* ~Aye, you see the right of it, I think. It is something I shall keep in mind once I pass the Test... the Order must become more active beyond simply combating the most obvious evils.~ */
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~BKELDOR~ 127
  IF ~  !IfValidForPartyDialogue("Keldorn")
~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from: 111.1 116.0
  SAY #35139 /* ~Hmph. You're entitled to your opinion, my lady, but I think there is more that can be done to fight chaos than simply combating the most obvious evils with a sword.~ */
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~BKELDOR~ 127
  IF ~  !IfValidForPartyDialogue("Keldorn")
~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from: 111.2 116.2
  SAY #35141 /* ~You are a foreigner and a wanderer, true... but surely, my lady, you must think that evil can be fought with more than just a sword.~ */
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~BKELDOR~ 128
  IF ~  !IfValidForPartyDialogue("Keldorn")
~ THEN EXIT
END

IF ~~ THEN BEGIN 120 // from: 111.3 116.3
  SAY #35143 /* ~An idiot, am I? If you've such a low opinion of me, then I shall simply remain silent... and watch you most carefully.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 121 // from:
  SAY #35149 /* ~Perhaps, Sir Keldorn. I shall ponder your words, but I still believe the flaw exists in those who do not think of new ways to combat chaos.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 122 // from:
  SAY #35154 /* ~I have thought well on the matter, Sir Keldorn, and do not need your guidance. Let us return our attention to our travels.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",6)
~ THEN BEGIN 123 // from:
  SAY #35156 /* ~I understand that Gorion was very much like a father to you. ...What was your relationship with him like?~ [ANOMEN69] */
  IF ~~ THEN REPLY #35158 /* ~He was a kind and patient man, and a great mentor.~ */ GOTO 124
  IF ~~ THEN REPLY #35160 /* ~Gorion was a good man who meant well. I shall miss him.~ */ GOTO 124
  IF ~~ THEN REPLY #35162 /* ~Our relationship was nothing special, Anomen, and I am glad to have moved on.~ */ GOTO 128
  IF ~~ THEN REPLY #35161 /* ~I do not wish to discuss Gorion with you, Anomen.~ */ GOTO 129
END

IF ~~ THEN BEGIN 124 // from: 123.0 123.1
  SAY #35163 /* ~Ah, I see. I must admit, my lady, that I am rather jealous of you. My own father, Lord Cor, is nothing like your Gorion, and he and I did not have a good relationship.~ */
  IF ~~ THEN GOTO 125
END

IF ~~ THEN BEGIN 125 // from: 124.0 128.0 129.0
  SAY #35164 /* ~If Lord Cor was not deep into his cups, he was demanding that I uphold the family honor... or telling me what a worthless son I had become.~ */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.0
  SAY #35166 /* ~He was derisive of my choice to join the Order. He wanted me to take over his mercantile business... something I truly had no stomach for.~ */
  IF ~~ THEN GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 126.0
  SAY #35169 /* ~I would have given much for my father to be my mentor... but instead, I endured his abuse until I was able to squire for the Order. I fled as quickly as I was able to.~ */
  IF ~~ THEN REPLY #35170 /* ~Why are you telling me this?~ */ GOTO 130
  IF ~~ THEN REPLY #35171 /* ~That's horrible, Anomen. You must be glad to be away from him.~ */ GOTO 130
  IF ~~ THEN REPLY #35172 /* ~You should have stood up to him. I would have.~ */ GOTO 134
  IF ~~ THEN REPLY #35173 /* ~I see no need to endure this whining over your father. Get a backbone, Anomen.~ */ GOTO 133
END

IF ~~ THEN BEGIN 128 // from: 123.2
  SAY #35174 /* ~Ah, I see. Then your relationship with Gorion was not so special after all. I suspect that it was still better than mine with my father. At least Gorion wanted you there, yes?~ */
  IF ~~ THEN GOTO 125
END

IF ~~ THEN BEGIN 129 // from: 123.3
  SAY #35175 /* ~I think I understand. I do not wish to intrude on your memories, <CHARNAME>. My own relationship with my father left plenty to be desired.~ */
  IF ~~ THEN GOTO 125
END

IF ~~ THEN BEGIN 130 // from: 127.0 127.1 134.0
  SAY #35176 /* ~I... I suppose I am telling you this because you remind me a little of my sister, Moira. She is young and determined... I miss her... perhaps the only thing of my family I miss.~ */
  IF ~~ THEN GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.0
  SAY #35177 /* ~I regret abandoning her to her fate, alone with Lord Cor... but there was... little I could do. She... I am sure she...~ */
  IF ~~ THEN GOTO 132
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #35178 /* ~No. Never mind. I do not wish to speak further about this, <CHARNAME>... excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 133 // from: 127.3
  SAY #35180 /* ~Whining, is it? I simply mean to talk, and you wound me so casually? Very well, then... I shall henceforth keep my thoughts to myself and away from your barbed tongue.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 134 // from: 127.2
  SAY #35181 /* ~I think you might have at that. I could not... I just never could stand up to him. He raises his voice, and suddenly I am a little boy hiding in the pantry once again.~ */
  IF ~~ THEN GOTO 130
END

IF WEIGHT #3 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",8)
~ THEN BEGIN 135 // from:
  SAY #35183 /* ~I—I do wish to apologize for so abruptly ending our conversation yesterday. I meant no offense by it.~ [ANOMEN70] */
  IF ~~ THEN REPLY #35184 /* ~There was no offense taken, Anomen.~ */ GOTO 136
  IF ~~ THEN REPLY #35185 /* ~Watch yourself then, Anomen.~ */ GOTO 138
  IF ~~ THEN REPLY #35186 /* ~This is not a good time to speak of such things... let us just continue on.~ */ GOTO 140
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #35188 /* ~I am glad to hear of it. I... I think of my sister sometimes, alone in the manor with my father. From the last letter I received, it seemed as if she was bearing up well.~ */
  IF ~~ THEN GOTO 137
END

IF ~~ THEN BEGIN 137 // from: 136.0 139.0
  SAY #35189 /* ~I think she was merely trying to ease my guilt, though. It cannot be easy for her, and I wish that I could take her away and send her somewhere where she would be happy.~ */
  IF ~~ THEN REPLY #35190 /* ~Why don't you, then?~ */ GOTO 141
  IF ~~ THEN REPLY #35191 /* ~Why do I remind you of her?~ */ GOTO 142
  IF ~~ THEN REPLY #35196 /* ~I tire of your constant whining... let's just continue on.~ */ GOTO 145
END

IF ~~ THEN BEGIN 138 // from: 135.1
  SAY #35192 /* ~I shall try. My sister used to curse my temper and the arguments that I would get into with Father because of it. If we were ever civil, it was only due to Moira's intervention.~ */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #35193 /* ~I wonder sometimes what has become of her... alone in that mansion with my father. From the last letters I have received, she seems to be bearing up fairly well.~ */
  IF ~~ THEN GOTO 137
END

IF ~~ THEN BEGIN 140 // from: 135.2
  SAY #35194 /* ~Yes... yes, of course, my lady. It pains me that you are always so silent, but I will abide by your wishes.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 141 // from: 137.0
  SAY #35197 /* ~The Order does not pay well, my lady. And even had I the wealth, Moira would refuse to go anywhere. She stays to take care of him, even at his drunken worst.~ */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 142 // from: 137.1
  SAY #35198 /* ~There is a sense of her in your bearing, my lady. Moira can be stubborn... she refuses to leave our father's side even at his drunken worst, staying to take care of him.~ */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 141.0 142.0
  SAY #35199 /* ~Since our mother died, I think she can hardly imagine doing anything else. I hope that old bastard does not treat her too harshly.~ */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 144 // from: 143.0
  SAY #35200 /* ~I am told that you have something of a sister as well, my lady. Imoen, I believe the name is. You are close to her?~ */
  IF ~  GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #35206 /* ~Imoen isn't really my sister, but we did grow up together and we are very close.~ */ GOTO 146
  IF ~  GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #35207 /* ~She's a bit of a brat, but I'm fond of her.~ */ GOTO 146
  IF ~  GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #35208 /* ~We grew up together and I've tolerated her presence... beyond that, she's proven herself useful occasionally.~ */ GOTO 147
  IF ~~ THEN REPLY #35209 /* ~I've no wish to discuss my feelings for Imoen. Let's just continue on, shall we?~ */ GOTO 149
END

IF ~~ THEN BEGIN 145 // from: 137.2
  SAY #35201 /* ~If I am such a burden and a caustic presence to you, my lady, perhaps you would prefer it if I sought my adventures elsewhere. I've no wish to disturb you... nor to be insulted.~ */
  IF ~~ THEN REPLY #35202 /* ~Fine, leave. I don't care.~ */ GOTO 150
  IF ~~ THEN REPLY #35203 /* ~No, you don't have to leave, Anomen. Just keep quiet.~ */ GOTO 151
  IF ~~ THEN REPLY #35204 /* ~I'm sorry, Anomen... I didn't mean to insult you. Please forgive me.~ */ GOTO 152
END

IF ~~ THEN BEGIN 146 // from: 144.0 144.1
  SAY #35210 /* ~That is good. It is a terrible thing, then, that she has been taken away. Let us continue your quest, then, and strive to seek her freedom.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 147 // from: 144.2
  SAY #35211 /* ~Ah. If Moira were to be placed in the same situation as your Imoen, I... I am not sure what lengths I would go to free her. I would give my own soul, if need be.~ */
  IF ~~ THEN GOTO 148
END

IF ~~ THEN BEGIN 148 // from: 147.0
  SAY #35212 /* ~I'm sure you have your reasons for seeking Imoen's rescue... even if it is just to find this wizard. I shall devote myself to seeking her freedom.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 149 // from: 144.3
  SAY #35213 /* ~Of course, <CHARNAME>. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 150 // from: 145.0
  SAY #35214 /* ~I had not thought you so thoughtless, my lady. So be it. I shall return to that foul inn and seek my fortunes with other, more amenable companions.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
LeaveParty()
EscapeAreaMove("AR0406",0,0,S)
~ EXIT
END

IF ~~ THEN BEGIN 151 // from: 145.1
  SAY #35215 /* ~You are a cruel woman, <CHARNAME>. So be it. I shall continue on, for now, and be silent.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 152 // from: 145.2
  SAY #35216 /* ~Very well, <CHARNAME>. I am as quick to forgive as I am to give offense. Let us continue on, as you suggested.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",10)
~ THEN BEGIN 153 // from:
  SAY #35217 /* ~*sigh* Speaking of my father has left me plenty of time to think. Perhaps too much. It is as if an ill wind has blown across my soul.~ [ANOMEN71] */
  IF ~~ THEN REPLY #35218 /* ~Why? What are you thinking of?~ */ GOTO 154
  IF ~~ THEN REPLY #35219 /* ~I've no time for your melancholy, Anomen.~ */ GOTO 161
  IF ~~ THEN REPLY #35220 /* ~This is no time for reminiscing, Anomen. Let us continue on.~ */ GOTO 162
END

IF ~~ THEN BEGIN 154 // from: 153.0 165.0
  SAY #35221 /* ~I speak of memories that are best put aside, <CHARNAME>, lest they fester at my heart. I find, sometimes, however, that I cannot.~ */
  IF ~~ THEN GOTO 155
END

IF ~~ THEN BEGIN 155 // from: 154.0
  SAY #35222 /* ~I remember when I first achieved the rank of squire. It had been a difficult task... my father had refused to be my patron, so I was no better off than a commoner would be.~ */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 155.0
  SAY #35223 /* ~Most knights would not take me in, since I had no coin to pay for my equipment. I had to prove myself. A knight by the name of Sir Blethyn took pity on me and had me squired.~ */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 156.0
  SAY #35224 /* ~I was proud during the ceremony, and happy... but it was not to last. My father, Lord Cor, stumbled into the Order's headquarters... he was filthy drunk and full of rage.~ */
  IF ~~ THEN GOTO 158
END

IF ~~ THEN BEGIN 158 // from: 157.0
  SAY #35225 /* ~He began shouting at the knights... at Sir Ryan Trawl, no less... that I had been stolen from him. That I was a worthless and weak son who should not be in the Order.~ */
  IF ~~ THEN GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.0
  SAY #35226 /* ~Sir Ryan Trawl told him that I had proven myself... but the old bastard would hear none of it. They were finally forced to drag him out of the headquarters, kicking and screaming.~ */
  IF ~~ THEN GOTO 160
END

IF ~~ THEN BEGIN 160 // from: 159.0
  SAY #35227 /* ~Leave it to Lord Cor to stain the one moment of pure pleasure I was able to steal during my time in the Order, the one thing I had achieved despite all of his opposition. Bah!~ */
  IF ~~ THEN REPLY #35228 /* ~You should not let your father eat away at you like this, Anomen.~ */ GOTO 166
  IF ~~ THEN REPLY #35229 /* ~That's awful! I'm sorry that happened like that.~ */ GOTO 167
  IF ~~ THEN REPLY #35230 /* ~Are you finished whining? Can we continue on, here?~ */ GOTO 169
END

IF ~~ THEN BEGIN 161 // from: 153.1
  SAY #35231 /* ~You stab at me with your words when I simply thought to find comfort in speaking to another. Perhaps you would prefer if I left your company!~ */
  IF ~~ THEN REPLY #35232 /* ~I don't care what you do, Anomen. Leave if you must.~ */ GOTO 163
  IF ~~ THEN REPLY #35233 /* ~No, don't go. Just keep quiet.~ */ GOTO 164
  IF ~~ THEN REPLY #35234 /* ~No, I'm sorry, Anomen. I meant nothing by it. Please... tell me what you were thinking of, if you still wish to.~ */ GOTO 165
END

IF ~~ THEN BEGIN 162 // from: 153.2
  SAY #35235 /* ~*sigh* As... as you wish, my lady. I was hoping to speak to another for a moment, but I've no desire to burden you.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 163 // from: 161.0
  SAY #35236 /* ~Then I shall. I have no desire to be ridiculed. Likely I will find better companions among the rats at the foul inn where I met you. Farewell, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 164 // from: 161.1
  SAY #35237 /* ~You've left me little choice, my lady. So be it... so long as you remain a force for righteousness, I shall remain by your side, silent. For now.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 165 // from: 161.2
  SAY #35238 /* ~Well... as you wish. I have often been accused of a worrisome tongue and a quick temper myself. I accept your apology, my lady.~ */
  IF ~~ THEN GOTO 154
END

IF ~~ THEN BEGIN 166 // from: 160.0
  SAY #35239 /* ~ 'Tis difficult, my lady. Since the death of my mother, my father has been a cancer in my soul... a force against which I have struggled for years to prove myself.~ */
  IF ~~ THEN GOTO 168
END

IF ~~ THEN BEGIN 167 // from: 160.1
  SAY #35240 /* ~As am I. Since my mother's death, my father has been the force against which I have always struggled to prove myself... an invisible cancer which I cannot vanquish.~ */
  IF ~~ THEN GOTO 168
END

IF ~~ THEN BEGIN 168 // from: 166.0 167.0
  SAY #35241 /* ~Ah, but listen to me. What a pathetic knight I must seem, blubbering like a boy to you over such a thing as my father's disapproval. You must think me a fool, my lady.~ */
  IF ~~ THEN REPLY #35243 /* ~No, I don't think you a fool, Anomen.~ */ GOTO 170
  IF ~~ THEN REPLY #35244 /* ~Don't be ridiculous, Anomen. You've overcome many obstacles... you should be proud of your accomplishments.~ */ GOTO 170
  IF ~~ THEN REPLY #35245 /* ~I think you should harden yourself, Anomen. If you cannot get over such a small thing as that, you will never achieve what you want.~ */ GOTO 171
  IF ~~ THEN REPLY #35246 /* ~A bit of a fool, yes.~ */ GOTO 172
END

IF ~~ THEN BEGIN 169 // from: 160.2
  SAY #35242 /* ~I... yes, I am finished with my whining, my lady. My... apologies... for burdening you with my dark thoughts. I shall refrain in the future.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 170 // from: 168.0 168.1
  SAY #35247 /* ~You are kind to say so, my lady. Thank you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 171 // from: 168.2
  SAY #35248 /* ~Yes... I should harden myself. I suppose you are correct. Let us... continue on our journey here, my lady.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 172 // from: 168.3
  SAY #35249 /* ~Ah, I see. I apologize for burdening you with my foolish thoughts, then. I shall refrain in the future.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #5 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",12)
~ THEN BEGIN 173 // from:
  SAY #35250 /* ~Have I told you how I became a priest?~ [ANOMEN72] */
  IF ~~ THEN REPLY #35254 /* ~No, but I'd like to hear the tale.~ */ GOTO 174
  IF ~~ THEN REPLY #35255 /* ~No, and I've no interest in hearing about it.~ */ GOTO 179
  IF ~~ THEN REPLY #35256 /* ~I thought you were trying to become a knight.~ */ GOTO 180
END

IF ~~ THEN BEGIN 174 // from: 173.0 180.0
  SAY #35259 /* ~As I've said before, I approached the Order without the benefit of my father's sponsorship. Most young lords come to the Order with patrons paying for their armor and such.~ */
  IF ~~ THEN GOTO 175
END

IF ~~ THEN BEGIN 175 // from: 174.0
  SAY #35260 /* ~I had possession of not even a sword, and the knight-trainers would not accept me without my father's permission.~ */
  IF ~~ THEN GOTO 176
END

IF ~~ THEN BEGIN 176 // from: 175.0
  SAY #35261 /* ~My mother, however, was a follower of Helm and known to Sir Ryan Trawl. She... petitioned the knight commander on my behalf, begging him not to turn me away.~ */
  IF ~~ THEN GOTO 177
END

IF ~~ THEN BEGIN 177 // from: 176.0
  SAY #35262 /* ~So Sir Ryan Trawl allowed me to enter as a novitiate to Helm. I trained as a cleric and learned my sword arts from the guardians of the temple... and was able to eventually squire.~ */
  IF ~~ THEN GOTO 178
END

IF ~~ THEN BEGIN 178 // from: 177.0
  SAY #35263 /* ~A long road it has been for me, <CHARNAME>... but I am pleased to serve in the Order under Helm's name. And I trust that Helm is pleased with me as well.~ */
  IF ~  ReactionLT(Player1,NEUTRAL_LOWER)
~ THEN GOTO 183
  IF ~  ReactionGT(Player1,HOSTILE_UPPER)
ReactionLT(Player1,FRIENDLY_LOWER)
~ THEN GOTO 182
  IF ~  ReactionGT(Player1,NEUTRAL_UPPER)
~ THEN GOTO 181
  IF ~  !Kit(Player1,Blackguard)
Class(Player1,PALADIN_ALL)
~ THEN GOTO 181
END

IF ~~ THEN BEGIN 179 // from: 173.1
  SAY #35264 /* ~As you wish. Perhaps I shall tell you of it some other time.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 180 // from: 173.2
  SAY #35265 /* ~I am. But that is not the way it has always been, my lady. One does not show up young and penniless and begin a career to knighthood straight away... not within the Order.~ */
  IF ~~ THEN GOTO 174
END

IF ~~ THEN BEGIN 181 // from: 178.2 178.3
  SAY #35266 /* ~What of you, then, <CHARNAME>? You are a force for righteousness and honor... why do you not join the Most Noble Order of the Radiant Heart and achieve glory as well?~ */
  IF ~~ THEN REPLY #35269 /* ~I would be interested in doing so, if they would have me.~ */ GOTO 184
  IF ~~ THEN REPLY #35270 /* ~I doubt they would have me, Anomen... besides that, I am hardly interested.~ */ GOTO 186
  IF ~~ THEN REPLY #35271 /* ~I have no interest in joining an organization of such pompous fools.~ */ GOTO 187
END

IF ~~ THEN BEGIN 182 // from: 178.1
  SAY #35267 /* ~What of you, then, <CHARNAME>? You told me once that you were a force for righteousness... does that still hold true? Do you still seek to defend the lands against evil?~ */
  IF ~~ THEN REPLY #35272 /* ~Of course I do; that hasn't changed.~ */ GOTO 188
  IF ~~ THEN REPLY #35273 /* ~I'll do whatever I need to... I hold myself to no tenets, Anomen.~ */ GOTO 189
  IF ~~ THEN REPLY #35274 /* ~I resent your implication, Anomen. Why not judge for yourself?~ */ GOTO 190
END

IF ~~ THEN BEGIN 183 // from: 178.0
  SAY #35268 /* ~What of you, then? You told me once that you were righteous, but I have hardly seen evidence of this. Will you seek to improve and defend the land from evil?~ */
  IF ~~ THEN REPLY #35275 /* ~I've always tried the best that I can.~ */ GOTO 188
  IF ~~ THEN REPLY #35276 /* ~I'll do what I want to, Anomen, and nothing more.~ */ GOTO 189
  IF ~~ THEN REPLY #35277 /* ~Hah! What do you know, fool? Your head's so high up in the clouds you wouldn't know evil if you found it!~ */ GOTO 191
END

IF ~~ THEN BEGIN 184 // from: 181.0
  SAY #35286 /* ~Hmph! It is that easy, is it? A simple desire to do so, and you think the Order would just take you in? You've got to do a lot better than that, my lady!~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 185 // from: 184.0 186.0 187.0 188.0 189.0 190.0 191.0
  SAY #35287 /* ~Bah! I tire of all this talk... let us just continue your quest here in silence for a while.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 186 // from: 181.1
  SAY #35288 /* ~Hardly interested, eh? Well, you are likely right, my lady. They would not be interested in one who could not even muster a sufficient desire to halt the tides of chaos!~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 187 // from: 181.2
  SAY #35294 /* ~Pompous fools, are we? We strive to save those who are in need and uphold virtue and honor, and that makes us tiresome to you? Obviously, I was mistaken to think you valiant!~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 188 // from: 182.0 183.0
  SAY #35295 /* ~It is that easy, is it? I see little evidence of you protecting anything or placing much effort into maintaining your valor. All I see is someone interested mostly in themselves.~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 189 // from: 182.1 183.1
  SAY #35300 /* ~Aye, and that is how it shall be, is it? No worries and no morals either. You care neither for evil or good, it seems to me.~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 190 // from: 182.2
  SAY #35301 /* ~I do judge for myself. You must try harder, for I see little evidence of your fight against evil! All I see is one with purely self-interest, and that interests me not!~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 191 // from: 183.2
  SAY #35302 /* ~I think I know it well enough, woman, for I see evidence enough of it before me! You had best improve your ways soon, or it will quickly be the last you see of me!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ GOTO 185
END

IF WEIGHT #6 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",14)
~ THEN BEGIN 192 // from:
  SAY #35311 /* ~My lady, I... I feel most terrible about my burst of temper the previous day. Would... would you allow me the opportunity to apologize and try to explain?~ [ANOMEN73] */
  IF ~~ THEN REPLY #35312 /* ~Very well... I will listen to what you have to say.~ */ GOTO 193
  IF ~~ THEN REPLY #35313 /* ~You can apologize, but I don't want an explanation.~ */ GOTO 197
  IF ~~ THEN REPLY #35314 /* ~Forget it, Anomen. I'm not interested in hearing your apologies.~ */ GOTO 198
  IF ~~ THEN REPLY #35315 /* ~Anomen, this is not the appropriate time to talk about this.~ */ GOTO 199
END

IF ~~ THEN BEGIN 193 // from: 192.0 198.0
  SAY #35319 /* ~I am most thankful, <CHARNAME>. Sometimes, you see... my zeal for justice and valor can become too much. There is an anger in my heart that I... cannot seem to control.~ */
  IF ~~ THEN GOTO 194
END

IF ~~ THEN BEGIN 194 // from: 193.0 197.0
  SAY #35321 /* ~I see injustices everywhere, my lady, and... and I wish to do nothing but strike out against them. But even when I do... I keep on striking out... the hate and anger only grow...~ */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 195 // from: 194.0
  SAY #35322 /* ~When I spoke to you of fighting against evil... I became angry, but it... it was more anger at my own inability to... to be as good and lawful as I might wish to be.~ */
  IF ~~ THEN GOTO 196
END

IF ~~ THEN BEGIN 196 // from: 195.0
  SAY #35323 /* ~I am sorry, <CHARNAME>, truly I am. I am unworthy of my vows.~ */
  IF ~~ THEN REPLY #35324 /* ~I accept your apology, Anomen.~ */ GOTO 200
  IF ~~ THEN REPLY #35325 /* ~Everyone feels at least a little as you do, Anomen... I am sure even the most noble paladin feels anger and hate.~ */ GOTO 202
  IF ~~ THEN REPLY #35326 /* ~You are not unworthy... you just need to strive harder to achieve self-control, Anomen.~ */ GOTO 203
  IF ~~ THEN REPLY #35327 /* ~I cannot believe how weak and pathetic you are. Stop crying over your feelings and get a backbone, will you?~ */ GOTO 205
END

IF ~~ THEN BEGIN 197 // from: 192.1
  SAY #35328 /* ~But I must. An apology alone is not enough... this harsh zeal overtakes me at times. There... there is an anger inside me that I cannot seem to control, <CHARNAME>...~ */
  IF ~~ THEN GOTO 194
END

IF ~~ THEN BEGIN 198 // from: 192.2
  SAY #35335 /* ~Please, my lady... you must hear me through. Allow me to explain my actions or you shall leave me to feel truly unworthy!~ */
  IF ~~ THEN REPLY #35337 /* ~Fine. I'll listen.~ */ GOTO 193
  IF ~~ THEN REPLY #35339 /* ~That's too bad; you should have thought of that earlier.~ */ GOTO 207
END

IF ~~ THEN BEGIN 199 // from: 192.3
  SAY #35340 /* ~I... I see. Please... accept my most humble apology, then, and we can... continue on, and I shall remain silent.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 200 // from: 196.0
  SAY #35341 /* ~I am glad that you are so kind to me. Not many have given me the benefit of the doubt, my lady, and do not believe that I do not appreciate it.~ */
  IF ~~ THEN GOTO 201
END

IF ~~ THEN BEGIN 201 // from: 200.0 202.0
  SAY #35342 /* ~Again you remind me of my sister, Moira. She too has a decent soul and a benevolent heart. You should meet her sometime, <CHARNAME>... I truly think you would like each other.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceCheck","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 202 // from: 196.1
  SAY #35343 /* ~I... do not think that is true. The paladins in the Order speak only of contentment... and I have none of that. But I thank you for your kind words, regardless.~ */
  IF ~~ THEN GOTO 201
END

IF ~~ THEN BEGIN 203 // from: 196.2
  SAY #35346 /* ~I suppose you are correct, my lady. I must... struggle... to continue my battle against evil. And I must struggle to achieve this contentment that others speak of.~ */
  IF ~~ THEN GOTO 204
END

IF ~~ THEN BEGIN 204 // from: 203.0
  SAY #35347 /* ~Perhaps a time will come when such a thing will come naturally to me, I do not know. The Test will be the final arbiter of it.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceCheck","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 205 // from: 196.3
  SAY #35348 /* ~You... you wound me, my lady. I had thought to find a sympathetic soul to confess my sin... you are far less like my dear Moira than I thought.~ */
  IF ~~ THEN GOTO 206
END

IF ~~ THEN BEGIN 206 // from: 205.0
  SAY #35349 /* ~Very well, then. I shall burden you no further with my weaknesses. Let us continue our journey in silence, and I will earn my accolades with my skill at arms instead.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 207 // from: 198.1
  SAY #35351 /* ~You are correct, of course. I was a fool to let my anger overtake me... but I had hoped you might be able to discern my true intentions. I shall leave you be then, my lady.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #7 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",16)
Dead("Saerk")
~ THEN BEGIN 208 // from:
  SAY #35355 /* ~I... I have done something most heinous. This killing of Saerk and his... his daughter. I am not sure that I have done the right thing.~ [ANOMEN74] */
  IF ~~ THEN GOTO 209
END

IF ~~ THEN BEGIN 209 // from: 208.0
  SAY #35358 /* ~The whole business has left the taste of ashes in my mouth. I have defended my family's honor, but I cannot help feeling that I have also betrayed the tenets of my Order.~ */
  IF ~~ THEN GOTO 210
END

IF ~~ THEN BEGIN 210 // from: 209.0
  SAY #35360 /* ~You... you suggested that I take this course of action, my lady. I need your reassurance that there was nothing else that could be done... please.~ */
  IF ~~ THEN REPLY #35362 /* ~Saerk was not going to be brought to justice, Anomen, and you know that he was responsible for your sister's death. She had to be avenged!~ */ GOTO 211
  IF ~~ THEN REPLY #35363 /* ~You had to uphold your family's honor, Anomen... nothing is more important than that.~ */ GOTO 214
  IF ~~ THEN REPLY #35364 /* ~Saerk was an evil man, and his family were accomplices. You know they had to be punished.~ */ GOTO 215
  IF ~~ THEN REPLY #35365 /* ~I cannot support what you did, Anomen. You took your vengeance too far, I think.~ */ GOTO 216
  IF ~~ THEN REPLY #35366 /* ~Now is not the time to discuss such matters, Anomen. You must come to terms with this on your own.~ */ GOTO 219
END

IF ~~ THEN BEGIN 211 // from: 210.0
  SAY #35371 /* ~Yes... yes, you speak the truth, and I am glad to hear it. That monster would never have paid as he should have for Moira's death!~ */
  IF ~~ THEN GOTO 212
END

IF ~~ THEN BEGIN 212 // from: 211.0 214.0 215.0
  SAY #35372 /* ~Regardless of what my father did during his long feud with Saerk, it was Saerk who murdered an innocent. And that forced myself to become involved.~ */
  IF ~~ THEN GOTO 213
END

IF ~~ THEN BEGIN 213 // from: 212.0
  SAY #35373 /* ~But... still, my lady... it does not sit well with me that I gave into my great hate so easily. Nor that I enjoyed it so much. I thank you for speaking with me of it, though.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 214 // from: 210.1
  SAY #35374 /* ~Yes, I suppose you are correct. I know not how much honor my father has, but I have a duty to my family that I cannot ignore. I... had to do it for Moira, if nothing else.~ */
  IF ~~ THEN GOTO 212
END

IF ~~ THEN BEGIN 215 // from: 210.2
  SAY #35375 /* ~Yes, Saerk had to be destroyed. I am... uncomfortable with the thought of having killed his daughter, but it was his actions that forced me to those extremes.~ */
  IF ~~ THEN GOTO 212
END

IF ~~ THEN BEGIN 216 // from: 210.3
  SAY #35376 /* ~Too far? I did only what I had to... and what you suggested! If I... if I killed the girl, it was only because Saerk forced my hand. It was his fault!~ */
  IF ~~ THEN GOTO 217
END

IF ~~ THEN BEGIN 217 // from: 216.0
  SAY #35377 /* ~I... had a duty to protect my family... to avenge my sister's death. Saerk... had to understand what he had done. I... did my best, <CHARNAME>... and now you abandon me...~ */
  IF ~~ THEN GOTO 218
END

IF ~~ THEN BEGIN 218 // from: 217.0
  SAY #35378 /* ~I no longer know what I should do. I... shall have to think on this. Let us... walk on for now.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 219 // from: 210.4 223.4
  SAY #35379 /* ~I shall try, my lady. I had hoped to receive your good council again as I did to resolve my conflict before. Perhaps... perhaps another time.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF WEIGHT #8 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",16)
!Dead("Saerk")
~ THEN BEGIN 220 // from:
  SAY #35380 /* ~My anger has built to the point when I am shaking with pure rage. I—I must speak to you! I must gain some reassurance!~ [ANOMEN75] */
  IF ~~ THEN GOTO 221
END

IF ~~ THEN BEGIN 221 // from: 220.0
  SAY #35383 /* ~My father... that rude, drunken bastard! He has cast me out of the family when I was only doing what I must! I cannot take vengeance when there is no proof, and he knows it!~ */
  IF ~~ THEN GOTO 222
END

IF ~~ THEN BEGIN 222 // from: 221.0
  SAY #35384 /* ~And yet... my heart cries out for vengeance! That my sister should lie murdered and the murderer laugh, untouched...! I am so full of hate I can barely control it!~ */
  IF ~~ THEN GOTO 223
END

IF ~~ THEN BEGIN 223 // from: 222.0
  SAY #35385 /* ~Please, my lady... you are the one I turned to for guidance when I was torn. Did I do the right thing? Should the dictates of honor truly overcome duty and justice?!~ */
  IF ~~ THEN REPLY #35386 /* ~Of course, Anomen... how would you feel if you killed Saerk and found him to be innocent after the fact?~ */ GOTO 224
  IF ~~ THEN REPLY #35387 /* ~It is not your place to seek justice... that is the duty of the law. You did all you could.~ */ GOTO 226
  IF ~~ THEN REPLY #35388 /* ~You must learn to control this anger, Anomen. You knew this was the right path... and it is the way of the Order as well.~ */ GOTO 227
  IF ~~ THEN REPLY #35389 /* ~I cannot answer you. This is for you to figure out.~ */ GOTO 228
  IF ~~ THEN REPLY #35390 /* ~This is not the time for us to discuss this, Anomen. You will have to come to terms with this yourself.~ */ GOTO 219
END

IF ~~ THEN BEGIN 224 // from: 223.0
  SAY #35391 /* ~Aye... aye, that would be a stain to my honor I surely could not bear. But I still feel so helpless. Surely... surely Saerk will pay eventually for what he has done.~ */
  IF ~~ THEN GOTO 225
END

IF ~~ THEN BEGIN 225 // from: 224.0 226.0 227.0
  SAY #35392 /* ~I feel a little better now, my lady. My thanks for your consolation. Nothing, however, will take away this burning pain in my heart. *sigh* Let us just move on.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 226 // from: 223.1
  SAY #35393 /* ~Aye, but it feels so wrong that the law will find no one guilty of my sister's murder. I feel helpless, watching as my family has been beaten down and vanquished most cruelly.~ */
  IF ~~ THEN GOTO 225
END

IF ~~ THEN BEGIN 227 // from: 223.2
  SAY #35394 /* ~I know what you say is true, my lady. But my sister lies cold and unavenged, and the murderer laughs free. Surely the gods will... make him pay. *sigh* I know I cannot.~ */
  IF ~~ THEN GOTO 225
END

IF ~~ THEN BEGIN 228 // from: 223.3
  SAY #35395 /* ~But you were the one who advised me! How can I rest when I know that there was no other course than for me to avenge my sister?! The murderer is free, and my heart cries out for his blood!~ */
  IF ~~ THEN GOTO 229
END

IF ~~ THEN BEGIN 229 // from: 228.0
  SAY #35396 /* ~And my father turns me away as well. My family truly is destroyed now, and what would the Order say of that? Do nothing. And now you abandon me as well.~ */
  IF ~~ THEN GOTO 230
END

IF ~~ THEN BEGIN 230 // from: 229.0
  SAY #35397 /* ~I... I will have to think on this. It was... the path of honor, and I should be content. But... but... *sigh* No. I will not speak to you of this. Let us move on now.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #9 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",18)
~ THEN BEGIN 231 // from:
  SAY #35398 /* ~My lady? Might I bend your ear for a moment?~ [ANOMEN76] */
  IF ~~ THEN REPLY #35399 /* ~Certainly, Anomen. What would you like?~ */ GOTO 232
  IF ~~ THEN REPLY #35400 /* ~If you must.~ */ GOTO 232
  IF ~~ THEN REPLY #35401 /* ~This really isn't the time, Anomen.~ */ GOTO 236
END

IF ~~ THEN BEGIN 232 // from: 231.0 231.1
  SAY #35402 /* ~I have been thinking much on my Test of late. It will dictate my entire future, as the Order will decide whether or not I will be allowed into their ranks.~ */
  IF ~~ THEN GOTO 233
END

IF ~~ THEN BEGIN 233 // from: 232.0
  SAY #35403 /* ~It is everything I have strived for... after years spent proving myself. I... don't know what I would do if I failed the Test...~ */
  IF ~~ THEN GOTO 234
END

IF ~~ THEN BEGIN 234 // from: 233.0
  SAY #35404 /* ~And yet, suddenly I am quite sure that I will fail it. It is my heart that will betray me. I feel faithless and worthless in my soul... and they will know of it.~ */
  IF ~~ THEN GOTO 235
END

IF ~~ THEN BEGIN 235 // from: 234.0
  SAY #35405 /* ~What do you think, my lady? Am I really so terrible? I have tried so hard, and yet it all seems to come to naught. Do you... do you think I will fail the Test as well?~ */
  IF ~~ THEN REPLY #35406 /* ~No, I don't think you will fail, Anomen. You worry too much.~ */ GOTO 237
  IF ~~ THEN REPLY #35407 /* ~You may... and you should be prepared for such an eventuality.~ */ GOTO 238
  IF ~~ THEN REPLY #35408 /* ~You must be confident that you follow the right path, Anomen. If you follow your conscience, how can they refuse you?~ */ GOTO 240
  IF ~~ THEN REPLY #35409 /* ~I have nothing to say, Anomen. I cannot help you.~ */ GOTO 241
  IF ~~ THEN REPLY #35410 /* ~I don't see how you think you could pass.~ */ GOTO 242
END

IF ~~ THEN BEGIN 236 // from: 231.2
  SAY #35411 /* ~*sigh* When is it the time, then? My heart rends in two with worry, and you have not even a minute for me. As you wish, my lady.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 237 // from: 235.0
  SAY #35412 /* ~You... you truly think so, my lady? It is a pleasure to hear you say such, but I somehow doubt it will be so simple. Even if you are just reassuring me, I do thank you for it.~ */
  IF ~~ THEN GOTO 239
END

IF ~~ THEN BEGIN 238 // from: 235.1
  SAY #35413 /* ~Aye, I must always be prepared. For failure. That is what comes to me most naturally, I suppose. If I pass the Test, perhaps it will be because the Order is blind.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ GOTO 239
END

IF ~~ THEN BEGIN 239 // from: 237.0 238.0 240.0 241.0
  SAY #35414 /* ~Aaahh... the Test will come for me soon enough, I suppose. And I doubt there is much more I can do between now and then to rectify my failings. What will come will come.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 240 // from: 235.2
  SAY #35415 /* ~Because I do not know my own conscience, my lady. I would not turn to others for guidance if I did... but I do thank you humbly for your counsel. You are most kind.~ */
  IF ~~ THEN GOTO 239
END

IF ~~ THEN BEGIN 241 // from: 235.3
  SAY #35416 /* ~I suppose that is expected... You cannot counsel my heart, can you? I simply wish that I knew what my own conscience dictated. A worthy knight would know, yes?~ */
  IF ~~ THEN GOTO 239
END

IF ~~ THEN BEGIN 242 // from: 235.4
  SAY #35417 /* ~No? There is nothing that you see that is worthy in me? Harsh words, but likely true. Always must I be prepared for failure, as that is all I ever seem to achieve.~ */
  IF ~~ THEN GOTO 243
END

IF ~~ THEN BEGIN 243 // from: 242.0
  SAY #35418 /* ~You have made it plain for me, my lady. As plain as your thinly disguised contempt for my heart. I will pass or fail the Test, I suppose... but it will be no thanks to you.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #10 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",20)
~ THEN BEGIN 244 // from:
  SAY #35419 /* ~I have come to understand a few things of your past, and I have a question—if I might be permitted to pose it...~ [ANOMEN77] */
  IF ~~ THEN REPLY #35420 /* ~Go ahead and ask.~ */ GOTO 245
  IF ~~ THEN REPLY #35421 /* ~What exactly have you heard?~ */ GOTO 245
  IF ~~ THEN REPLY #35422 /* ~I'm not interested in discussing my past with you.~ */ GOTO 248
  IF ~~ THEN REPLY #35423 /* ~Now is not the time, Anomen.~ */ GOTO 249
END

IF ~~ THEN BEGIN 245 // from: 244.0 244.1
  SAY #35424 /* ~I have been told a few things of your travels in the north and in Baldur's Gate in particular. Your adventures are... impressive, my lady. The equal of any great heroine.~ */
  IF ~~ THEN GOTO 246
END

IF ~~ THEN BEGIN 246 // from: 245.0
  SAY #35425 /* ~Most in particular, however, I have been told of your defeat of the man Sarevok and the ruin of his plans for stirring war and strife in the area.~ */
  IF ~~ THEN GOTO 247
END

IF ~~ THEN BEGIN 247 // from: 246.0
  SAY #35426 /* ~This man, Sarevok... I am told he was your brother. Is this true?~ */
  IF ~~ THEN REPLY #35427 /* ~Not exactly, no. I didn't consider him any relative of mine.~ */ GOTO 250
  IF ~~ THEN REPLY #35428 /* ~Well... he was my half-brother, more or less. We... had the same father.~ */ GOTO 250
  IF ~~ THEN REPLY #35429 /* ~He was my brother in that I am a child of the god Bhaal, and so was he... if that's what you mean.~ */ GOTO 255
  IF ~~ THEN REPLY #35430 /* ~I am not about to discuss Sarevok with you. I killed him and destroyed his plans, and that's the end of it.~ */ GOTO 249
END

IF ~~ THEN BEGIN 248 // from: 244.2
  SAY #35431 /* ~Ah, I see. I meant no offense, my lady. I suppose we all have things in our past that we do not wish all to know of. Please forgive my intrusion.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 249 // from: 244.3 247.3
  SAY #35432 /* ~Of course, <CHARNAME>. I will not bother you with it, then.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 250 // from: 247.0 247.1
  SAY #35433 /* ~You... speak so carefully, my lady, because you have been accused of some manner of relation with the dead god of murder, yes? He who was named Bhaal?~ */
  IF ~  ReactionGT(Player1,NEUTRAL_UPPER)
~ THEN GOTO 251
  IF ~  ReactionLT(Player1,FRIENDLY_LOWER)
~ THEN GOTO 252
END

IF ~~ THEN BEGIN 251 // from: 250.0
  SAY #35434 /* ~You need not deny it. I was surprised, however, since you have maintained an honorable existence. I... I cannot imagine what impulses your heritage must fill you with...~ */
  IF ~~ THEN GOTO 253
END

IF ~~ THEN BEGIN 252 // from: 250.1
  SAY #35435 /* ~You need not deny it... I see evidence of this from some of your more base impulses. I do not judge you, however. I myself can lay claim to no pure heart.~ */
  IF ~~ THEN GOTO 253
END

IF ~~ THEN BEGIN 253 // from: 251.0 252.0 255.0
  SAY #35436 /* ~This Sarevok was a man of great power and of similar godly heritage... and yet you maintained the higher road and saved the north from great chaos and destruction.~ */
  IF ~~ THEN GOTO 254
END

IF ~~ THEN BEGIN 254 // from: 253.0
  SAY #35437 /* ~And yet surely the blood calls to you in some manner. How did you maintain your sense of good under such conditions? Did you see this as a test of your own, my lady?~ */
  IF ~~ THEN REPLY #35439 /* ~I killed him because he feared me and forced my hand, no other reason.~ */ GOTO 257
  IF ~~ THEN REPLY #35440 /* ~I have always tried to do the right thing, regardless of any influence by my blood.~ */ GOTO 259
  IF ~~ THEN REPLY #35441 /* ~If it was a test, then I passed it. And that is all that need be said.~ */ GOTO 256
  IF ~~ THEN REPLY #35443 /* ~I am not discussing Sarevok with you, Anomen... or my activities in the Sword Coast.~ */ GOTO 260
  IF ~~ THEN REPLY #35444 /* ~Your situation is nothing like that of Sarevok and I, Anomen, so forget about it.~ */ GOTO 261
END

IF ~~ THEN BEGIN 255 // from: 247.2
  SAY #35438 /* ~Yes, I know of this. And I can see the signs. I cannot imagine what it must be like... and I can claim no purity myself, so I can only judge your actions.~ */
  IF ~~ THEN GOTO 253
END

IF ~~ THEN BEGIN 256 // from: 254.2
  SAY #35446 /* ~Aye... and were that I could be so calm about my own. I do wish you would trust me with more details, but I have no need to pry. Forgive me, my lady.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 257 // from: 254.0
  SAY #35447 /* ~Hmm. I suppose that is what I should expect, but your actions speak for themselves, regardless of your motivations. Perhaps this is something I should think on.~ */
  IF ~~ THEN GOTO 258
END

IF ~~ THEN BEGIN 258 // from: 257.0 259.0 261.0
  SAY #35448 /* ~Come... let us continue on your journey so that I may think.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 259 // from: 254.1
  SAY #35449 /* ~But you have not always succeeded, yes? I suppose calls of the blood do not need to rule one. Your actions belie whatever motivations you might have... something to ponder.~ */
  IF ~~ THEN GOTO 258
END

IF ~~ THEN BEGIN 260 // from: 254.3
  SAY #35450 /* ~Then I shall leave you be, my lady, and quit disturbing you. 'Twas not my intent to pry.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 261 // from: 254.4
  SAY #35451 /* ~There are more similarities than you might think, my lady. Just because my tale is not so epic makes it no less harsh. I shall have to think on this some more.~ */
  IF ~~ THEN GOTO 258
END

IF WEIGHT #11 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",22)
ReactionGT(Player1,NEUTRAL_UPPER)
~ THEN BEGIN 262 // from:
  SAY #35452 /* ~My lady... I have been pondering your situation for some time, this matter of your peculiar heritage... and I find myself filled with admiration and wonder for you—truly!~ [ANOMEN78] */
  IF ~~ THEN GOTO 263
END

IF ~~ THEN BEGIN 263 // from: 262.0
  SAY #35453 /* ~The blood of the former god of murder flows through your veins... and yet you are an honorable woman. You have done many great things and have earned respect.~ */
  IF ~~ THEN GOTO 264
END

IF ~~ THEN BEGIN 264 // from: 263.0
  SAY #35454 /* ~How is it that you are able to do these things, my lady? Is there no internal struggle against urges you cannot control? Do you not feel awash in a sea of evil impulses?~ */
  IF ~~ THEN REPLY #35455 /* ~My path is quite clear, Anomen. There is no internal struggle... I am not controlled by my blood.~ */ GOTO 265
  IF ~~ THEN REPLY #35456 /* ~There is always a struggle against my blood, but I do what I must.~ */ GOTO 269
  IF ~~ THEN REPLY #35457 /* ~There is nothing so melodramatic about it, Anomen. Get over yourself already.~ */ GOTO 272
  IF ~~ THEN REPLY #35458 /* ~I do not feel comfortable discussing this.~ */ GOTO 275
END

IF ~~ THEN BEGIN 265 // from: 264.0
  SAY #35459 /* ~There is no struggle, you say?~ */
  IF ~~ THEN GOTO 266
END

IF ~~ THEN BEGIN 266 // from: 265.0
  SAY #35460 /* ~A fine thing for you! How easy it must be not to have any emotion at all, to walk through life without any difficulty in controlling your darker urges!~ */
  IF ~~ THEN GOTO 267
END

IF ~~ THEN BEGIN 267 // from: 266.0
  SAY #35461 /* ~I suppose I should just ride off now and impale myself on a spear and save the rest of the world the trouble, that I cannot walk through life as easily as you!~ */
  IF ~~ THEN GOTO 268
END

IF ~~ THEN BEGIN 268 // from: 267.0 271.0
  SAY #35462 /* ~Just... just stand away from me, woman! I stand on the precipice of a test that will decide whether my dream dies, and you are not helping! Away from me, so that I might think!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 269 // from: 264.1
  SAY #35463 /* ~Yes... always a struggle. And yet, you always manage to come out on top, do you not?~ */
  IF ~~ THEN GOTO 270
END

IF ~~ THEN BEGIN 270 // from: 269.0
  SAY #35464 /* ~It must be so easy for you, my lady... you are a force for good, and this blood seems to have no powerful influence over you. "Always a struggle"? Bah!~ */
  IF ~~ THEN GOTO 271
END

IF ~~ THEN BEGIN 271 // from: 270.0
  SAY #35465 /* ~If I had such evil blood in me, I would be writhing on the ground! I... I could not do what you do! Why must I constantly endure this?!~ */
  IF ~~ THEN GOTO 268
END

IF ~~ THEN BEGIN 272 // from: 264.2 278.2
  SAY #35466 /* ~Melodramatic. I stand on the precipice of a test that will decide whether or not my life's dream dies, and I am being melodramatic.~ */
  IF ~~ THEN GOTO 273
END

IF ~~ THEN BEGIN 273 // from: 272.0
  SAY #35467 /* ~I am full of an anger that I cannot quench, yet one that places my soul in peril... and this is something that I should get over? You are a cruel woman, <CHARNAME>.~ */
  IF ~~ THEN GOTO 274
END

IF ~~ THEN BEGIN 274 // from: 273.0 275.0
  SAY #35468 /* ~Stand away from me, so that I might think in peace. Obviously, going to you for any sort of assistance was a mistake.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 275 // from: 264.3 278.3
  SAY #35469 /* ~I thought we had become better confidantes than this. I stand on the precipice of a test that will decide whether my dream dies, and you are hesitant to even help me?~ */
  IF ~~ THEN GOTO 274
END

IF WEIGHT #12 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",22)
ReactionLT(Player1,FRIENDLY_UPPER)
~ THEN BEGIN 276 // from:
  SAY #35470 /* ~My lady, I have been pondering your situation for some time—this matter of your peculiar heritage—and I find myself filled with questions that I am almost loath to ask.~ [ANOMEN79] */
  IF ~~ THEN GOTO 277
END

IF ~~ THEN BEGIN 277 // from: 276.0
  SAY #35472 /* ~I see in your actions, at times, the urges that I can only assume to be from an evil god's blood. Yet you are not abandoned to this, or you would be indistinguishable from Sarevok.~ */
  IF ~~ THEN GOTO 278
END

IF ~~ THEN BEGIN 278 // from: 277.0
  SAY #35473 /* ~Is there a struggle inside you, my lady? Do you have your rage bottled up inside you, as I do? Is there... is there a fight against evil in your heart?~ */
  IF ~~ THEN REPLY #35474 /* ~There is no struggle, Anomen. I do what I like because I want to, that is all.~ */ GOTO 279
  IF ~~ THEN REPLY #35475 /* ~Of course there is a struggle. I do what I must to fight it.~ */ GOTO 282
  IF ~~ THEN REPLY #35476 /* ~It is nothing so melodramatic, Anomen. Get over yourself already.~ */ GOTO 272
  IF ~~ THEN REPLY #35477 /* ~I do not feel comfortable discussing this with you.~ */ GOTO 275
END

IF ~~ THEN BEGIN 279 // from: 278.0
  SAY #35478 /* ~No struggle? So you lie to me yet again. What am I supposed to think of this? I, who am always full of struggle, know it when I see it in another.~ */
  IF ~~ THEN GOTO 280
END

IF ~~ THEN BEGIN 280 // from: 279.0
  SAY #35479 /* ~How easy it must be for you, then, to wander through life without a care. I cannot have it quite so easy. I must worry over each action and its effect on my immortal soul.~ */
  IF ~~ THEN GOTO 281
END

IF ~~ THEN BEGIN 281 // from: 280.0 284.0
  SAY #35481 /* ~I stand on the precipice of a test that will decide the fate of my dream, and now you have abandoned me to it! Stand away from me, then, and let me worry on my own!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 282 // from: 278.1
  SAY #35482 /* ~Ah. I see. Things are that simple for you, are they, my lady?~ */
  IF ~~ THEN GOTO 283
END

IF ~~ THEN BEGIN 283 // from: 282.0
  SAY #35486 /* ~This struggle against your blood is just chalked up to "trying harder" to fight against it? If only I could have it so easy. I am not so strong as you claim to be.~ */
  IF ~~ THEN GOTO 284
END

IF ~~ THEN BEGIN 284 // from: 283.0
  SAY #35487 /* ~Had I your blood, I would be writhing on the ground in agony and calling to Helm in the sky to end my torture. Why must I be forced to endure this? Bah!~ */
  IF ~~ THEN GOTO 281
END

IF WEIGHT #13 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",24)
~ THEN BEGIN 285 // from:
  SAY #35490 /* ~I... I am truly sorry, my lady. I asked a question of you, and my response to your answer was nothing short of reprehensible. Please... please forgive me.~ [ANOMEN80] */
  IF ~~ THEN REPLY #35491 /* ~Very well, Anomen. I suppose I can understand your situation.~ */ GOTO 286
  IF ~~ THEN REPLY #35492 /* ~Of course... it is no trouble.~ */ GOTO 286
  IF ~~ THEN REPLY #35493 /* ~Forget it, Anomen. I've received enough abuse from you... and more than enough apologies.~ */ GOTO 289
  IF ~~ THEN REPLY #35494 /* ~Fine, fine... but let's get moving. We haven't time for chitchat right now.~ */ GOTO 292
END

IF ~~ THEN BEGIN 286 // from: 285.0 285.1
  SAY #35501 /* ~You must think me very odd to speak about my feelings and urges in such plain ways, but in the Order it is paramount to control these things. They have been part of my training.~ */
  IF ~~ THEN GOTO 287
END

IF ~~ THEN BEGIN 287 // from: 286.0
  SAY #35502 /* ~And the more that time passes, the more I feel that I am not worthy to join the Order. My rage gets so out of control, often, that it shames me. What will the Order think?~ */
  IF ~~ THEN GOTO 288
END

IF ~~ THEN BEGIN 288 // from: 287.0 309.0
  SAY #35507 /* ~*sigh* I wish I had your strength of resolve, my lady. Sometimes I think it would be so much easier to just give up on my dream and spare myself the worry.~ */
  IF ~  Dead("Saerk")
~ THEN REPLY #35513 /* ~Joining the Order is important to you, Anomen... you should remain vigilant and steel yourself.~ */ GOTO 293
  IF ~  !Dead("Saerk")
~ THEN REPLY #35515 /* ~Joining the Order is important to you, Anomen... you should remain vigilant and steel yourself.~ */ GOTO 298
  IF ~  Dead("Saerk")
~ THEN REPLY #35516 /* ~You should not worry about these things so much, Anomen. Nothing is worth that much agonizing.~ */ GOTO 302
  IF ~  !Dead("Saerk")
~ THEN REPLY #35518 /* ~You should not worry about these things so much, Anomen. Nothing is worth that much agonizing.~ */ GOTO 296
  IF ~~ THEN REPLY #35519 /* ~Maybe you should just give up, then.~ */ GOTO 305
  IF ~~ THEN REPLY #35520 /* ~I have nothing to say about it, Anomen. This is something you'll have to resolve yourself.~ */ GOTO 307
END

IF ~~ THEN BEGIN 289 // from: 285.2
  SAY #35522 /* ~Aye, perhaps that is so. I have abused our friendship badly, and you must think me a very strange sort to speak so plainly about my urges and feelings.~ */
  IF ~~ THEN GOTO 290
END

IF ~~ THEN BEGIN 290 // from: 289.0
  SAY #35523 /* ~ 'Tis the training of the Order, my lady. I must watch my every deed, my every thought, in the battle to keep myself pure. And it is a battle I fear I am losing.~ */
  IF ~~ THEN GOTO 291
END

IF ~~ THEN BEGIN 291 // from: 290.0
  SAY #35524 /* ~I had simply thought that you were a kindred sort, <CHARNAME>. I see a similar struggle in you... and thought that, as a friend, you might understand me a little.~ */
  IF ~~ THEN REPLY #35525 /* ~Perhaps I was hasty, then. I do wish to be your friend, Anomen.~ */ GOTO 309
  IF ~~ THEN REPLY #35526 /* ~Kindred or not, I've no need to hear your constant whining.~ */ GOTO 310
  IF ~~ THEN REPLY #35527 /* ~Fine, fine. Let's just continue on... we've no time for this chitchat.~ */ GOTO 292
END

IF ~~ THEN BEGIN 292 // from: 285.3 291.2
  SAY #35528 /* ~Y-yes... thank you for your understanding, I suppose. I simply wish we had more time to speak. More important matters press, however... let us continue your journey.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 293 // from: 288.0
  SAY #35529 /* ~You tell me this now, my lady? It was your suggestion that I seek vengeance on Saerk and his family. How vigilant do I seem with his family's blood on my hands?~ */
  IF ~~ THEN GOTO 294
END

IF ~~ THEN BEGIN 294 // from: 293.0
  SAY #35530 /* ~I appreciate your assistance, but it is most confusing. I shall... try to remain vigilant, as you suggest, but I think I will need to work it out for myself.~ */
  IF ~~ THEN GOTO 295
END

IF ~~ THEN BEGIN 295 // from: 294.0 297.0
  SAY #35531 /* ~Please leave me be. This is something that requires my own thoughts. I shall bother you no further.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 296 // from: 288.3
  SAY #35532 /* ~I am not to worry over joining the Order? Fine advice, now that I sit and regret not paying my duty to my family. Saerk sits alive... on your advice, I might add.~ */
  IF ~~ THEN GOTO 297
END

IF ~~ THEN BEGIN 297 // from: 296.0
  SAY #35533 /* ~I appreciate your assistance, <CHARNAME>, but it is most confusing. Perhaps the Order is not worth such agony... it is something I must devote some thought to on my own.~ */
  IF ~~ THEN GOTO 295
END

IF ~~ THEN BEGIN 298 // from: 288.1
  SAY #35534 /* ~Aye. Your advice has always been constant, pointing me back towards the good. Saerk is alive, which is sad but is the lawful course. And... and the Order is my dream.~ */
  IF ~~ THEN GOTO 299
END

IF ~~ THEN BEGIN 299 // from: 298.0
  SAY #35535 /* ~I shall try to remain vigilant, my lady. I have come this far already; it will not be much longer now.~ */
  IF ~~ THEN GOTO 300
END

IF ~~ THEN BEGIN 300 // from: 299.0 304.0
  SAY #35536 /* ~Thank you, <CHARNAME>... your kind words gladden me more than I can say. Your advice means much... you are a... a dark flame, my lady, that I am drawn to almost against my will.~ */
  IF ~~ THEN GOTO 301
END

IF ~~ THEN BEGIN 301 // from: 300.0
  SAY #35537 /* ~But 'tis a most pleasurable experience. You have been kind despite my own boorishness. Perhaps one day... we will speak of other things. I... I think I would like that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 302 // from: 288.2
  SAY #35538 /* ~Mmm. Your view of the Order's tenets are obvious. You advised me to do my duty by my family... and justice was brought to Saerk and his family, as it should have been.~ */
  IF ~~ THEN GOTO 303
END

IF ~~ THEN BEGIN 303 // from: 302.0
  SAY #35540 /* ~Perhaps the Order is not all I have always thought it to be. Perhaps you are right to advise me to worry less... no doubt I would be happier.~ */
  IF ~~ THEN GOTO 304
END

IF ~~ THEN BEGIN 304 // from: 303.0
  SAY #35543 /* ~I shall think on this. 'Tis a new thought that deserves exploration.~ */
  IF ~~ THEN GOTO 300
END

IF ~~ THEN BEGIN 305 // from: 288.4
  SAY #35544 /* ~This is the advice I receive from you, my lady? To simply give up? No matter my worth to the Order or the Order's deservedness of my oath?~ */
  IF ~~ THEN GOTO 306
END

IF ~~ THEN BEGIN 306 // from: 305.0
  SAY #35545 /* ~It seems that you know little of me after all. I had thought you a kindred spirit. Perhaps... perhaps I was wrong. *sigh* Let us just... continue, and I shall handle my problems myself.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 307 // from: 288.5
  SAY #35546 /* ~Aye, which is no less than I expected. Always I must struggle on my own. You are wise, my lady... as always. I had simply hoped for... for more.~ */
  IF ~~ THEN GOTO 308
END

IF ~~ THEN BEGIN 308 // from: 307.0
  SAY #35547 /* ~Let us just... move on then and continue your quest. It will not be long now anyway before my Test comes and my questions will be answered for myself.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 309 // from: 291.0
  SAY #35548 /* ~I am glad to hear that, my lady. I see within you one who goes through a similar struggle as I do... although you do not complain about it half as much as I.~ */
  IF ~~ THEN GOTO 288
END

IF ~~ THEN BEGIN 310 // from: 291.1
  SAY #35549 /* ~Then you shall not, disappointed as I am. I had thought you a friend and a kindred spirit. I see I was wrong. Let us move on, then, and I shall remain silent.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #14 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",26)
~ THEN BEGIN 311 // from:
  SAY #35558 /* ~My Test is coming very soon, my lady. I will need to go to the headquarters of the Order and speak to Ryan Trawl. I... I am not looking forward to the judgment I shall receive there.~ */
  IF ~~ THEN REPLY #35559 /* ~Why not? Are they not fair?~ */ GOTO 312
  IF ~~ THEN REPLY #35560 /* ~I think I understand.~ */ GOTO 313
  IF ~~ THEN REPLY #35561 /* ~I'm tired of hearing about your Test, Anomen. Talk to someone who cares.~ */ GOTO 317
  IF ~~ THEN REPLY #35562 /* ~This is not a good time to speak, Anomen.~ */ GOTO 318
END

IF ~~ THEN BEGIN 312 // from: 311.0
  SAY #35563 /* ~They are fair, my lady. I am not unsettled by the chance they will make the wrong decision... I am unsettled by the chance that they will make the right one.~ */
  IF ~~ THEN GOTO 313
END

IF ~~ THEN BEGIN 313 // from: 311.1 312.0
  SAY #35564 /* ~I... have been thinking on what we have spoken of. I have studied to join the Order as long as I can remember, and suddenly I am unsure if I should even want to.~ */
  IF ~~ THEN GOTO 314
END

IF ~~ THEN BEGIN 314 // from: 313.0
  SAY #35566 /* ~What if I am accepted into the Order and I find I have no true place in it? And what if I am refused... and I discover the future has no place for me?~ */
  IF ~  OR(2)
Dead("Saerk")
ReactionLT(Player1,NEUTRAL_LOWER)
~ THEN GOTO 315
  IF ~  !Dead("Saerk")
~ THEN GOTO 316
END

IF ~~ THEN BEGIN 315 // from: 314.0
  SAY #35567 /* ~Part of me is already sure of the answer to it. It seems like it would be so gratifying to throw off the shackles of hopeless duty, and yet the mere thought makes me ill.~ */
  IF ~~ THEN REPLY #35572 /* ~I'm sure everything will work out as it should, Anomen.~ */ GOTO 319
  IF ~~ THEN REPLY #35574 /* ~Perhaps you're right. I wouldn't want to be in your shoes.~ */ GOTO 321
  IF ~~ THEN REPLY #35575 /* ~Let's just move on, Anomen.~ */ GOTO 322
END

IF ~~ THEN BEGIN 316 // from: 314.1
  SAY #35569 /* ~I know, deep down inside, that I have maintained good faith. But... perhaps I am wrong. Perhaps I will only discover too late where my heart truly lies.~ */
  IF ~~ THEN REPLY #35576 /* ~I'm sure it won't be that bad... everything will work out as it should.~ */ GOTO 319
  IF ~~ THEN REPLY #35577 /* ~Perhaps you're right. I wouldn't want to be in your shoes.~ */ GOTO 321
  IF ~~ THEN REPLY #35578 /* ~Let's just move on, Anomen.~ */ GOTO 322
END

IF ~~ THEN BEGIN 317 // from: 311.2
  SAY #35579 /* ~I had thought that to be you, my lady. Obviously, I was mistaken. My apologies for offending you.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 318 // from: 311.3
  SAY #35580 /* ~Of course, my lady. I shall keep my own counsel, then, so we can continue your journey.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
SetGlobal("AnomenRomanceCheck","GLOBAL",1)
SetGlobalTimer("AnomenKnight","GLOBAL",250)
~ EXIT
END

IF ~~ THEN BEGIN 319 // from: 315.0 316.0
  SAY #35592 /* ~I hope that you are right, my lady. I have depended on your counsel up until this point, and it has always been good. Still, I am troubled within.~ */
  IF ~~ THEN GOTO 320
END

IF ~~ THEN BEGIN 320 // from: 319.0 321.0
  SAY #35593 /* ~Let us go to the Order's headquarters in the Temple District as soon as possible, <CHARNAME>. I know it is time, and I would be glad to have it all over with.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenGoesTrial","GLOBAL",1)
SetGlobal("AnomenRomanceCheck","GLOBAL",1)
SetGlobalTimer("AnomenKnight","GLOBAL",500)
~ EXIT
END

IF ~~ THEN BEGIN 321 // from: 315.1 316.1
  SAY #35594 /* ~You jest with me, my lady. I think you would do far better in my position. You are a strong woman. I, on the other hand, am too susceptible to my own desires.~ */
  IF ~~ THEN GOTO 320
END

IF ~~ THEN BEGIN 322 // from: 315.2 316.2
  SAY #35595 /* ~*sigh* Of course, <CHARNAME>. But we must make a detour as soon as possible to the Order's headquarters in Athkatla. I know it is time for the Test.~ */
  IF ~~ THEN DO ~IncrementGlobal("AnomenIgnore","GLOBAL",1)
SetGlobal("AnomenRomanceCheck","GLOBAL",1)
SetGlobal("AnomenGoesTrial","GLOBAL",1)
SetGlobalTimer("AnomenKnight","GLOBAL",250)
~ EXIT
END

IF WEIGHT #15 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",28)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 323 // from:
  SAY #35596 /* ~I have been thinking about Sir Cadril and the Order, and I have decided I am well rid of them! I cannot believe I wasted so much of my life on such ignorant fools!~ [ANOMEN82] */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
~ GOTO 324
END

IF ~~ THEN BEGIN 324 // from: 323.0
  SAY #35597 /* ~All the work and training, countless times proving myself over and again, only to discover that a life of denial and good deeds was not for me! I feel cheated, my lady.~ */
  IF ~~ THEN GOTO 325
END

IF ~~ THEN BEGIN 325 // from: 324.0
  SAY #35598 /* ~But, then again, I also feel as if my burden has vanished. My chains have been lifted, and I can finally experience the things in life that I have always denied myself!~ */
  IF ~~ THEN GOTO 326
END

IF ~~ THEN BEGIN 326 // from: 325.0
  SAY #35599 /* ~Do you understand me, <CHARNAME>? Good food, wine, and women! Adventuring without the need to prove myself! I am free! Ha ha!~ */
  IF ~~ THEN REPLY #35600 /* ~Sounds like you have sour grapes.~ */ GOTO 327
  IF ~~ THEN REPLY #35601 /* ~That's good to see... you could use a little freedom, I think.~ */ GOTO 329
  IF ~~ THEN REPLY #35602 /* ~Are you sure you won't miss the Order at all?~ */ GOTO 330
  IF ~~ THEN REPLY #35608 /* ~Good for you. Now let's get going.~ */ GOTO 332
END

IF ~~ THEN BEGIN 327 // from: 326.0
  SAY #35612 /* ~Hm, perhaps you are right, my lady. 'Tis difficult to lose even the worst of kinships after such a long association. But I do feel better than in a long while.~ */
  IF ~~ THEN GOTO 328
END

IF ~~ THEN BEGIN 328 // from: 327.0 329.0 331.0
  SAY #35613 /* ~Look at me, then, and tell me truly, my lady: Am I not better this way? Unfettered and ready to experience life? A ready smile and a laugh on my heart?~ */
  IF ~~ THEN REPLY #35615 /* ~No, I liked you better before.~ */ GOTO 335
  IF ~~ THEN REPLY #35616 /* ~Yes, this is much better.~ */ GOTO 337
  IF ~~ THEN REPLY #35617 /* ~I don't have an opinion either way.~ */ GOTO 339
END

IF ~~ THEN BEGIN 329 // from: 326.1
  SAY #35618 /* ~Aye, I could at that! Too long has this poor knight frowned and growled... I've enough of it, to tell the truth. I long to laugh and do as I like... and, by Helm, I shall!~ */
  IF ~~ THEN GOTO 328
END

IF ~~ THEN BEGIN 330 // from: 326.2
  SAY #35619 /* ~Miss that cadre of ne'er-do's and shan'ts? Miss the pedantic lectures and knights looking down their noses at me? Miss the constant badgering of goodness and law?~ */
  IF ~~ THEN GOTO 331
END

IF ~~ THEN BEGIN 331 // from: 330.0
  SAY #35620 /* ~Well... perhaps a little. I have been part of the Order too long to shrug it off. But I know what is better for my heart. I feel lighter than I have since... since ever, I suppose.~ */
  IF ~~ THEN GOTO 328
END

IF ~~ THEN BEGIN 332 // from: 326.3
  SAY #35621 /* ~So quick to move onwards, my lady? I know there is much that is urgent, but have you no desire to stop and look about you? The blue skies and fragrant flowers await us! Ha!~ */
  IF ~~ THEN GOTO 333
END

IF ~~ THEN BEGIN 333 // from: 332.0
  SAY #35622 /* ~But I won't keep a beautiful woman waiting for me to quit my childish gazing about. I've no need to linger and look at pretty things so long as I am traveling with you, my lady.~ */
  IF ~~ THEN GOTO 334
END

IF ~~ THEN BEGIN 334 // from: 333.0
  SAY #35623 /* ~Why do you look at me so? 'Tis true and fairly said. You've the grace of a painting and a confidence to win any man. Let us go, then, and complete your quest posthaste.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 335 // from: 328.0
  SAY #35624 /* ~Ah, then you'll be waiting a long time for him. The stiff branch stands here no longer. I cannot imagine the appeal of my worrisome old self, but then I know the mind of a lady not.~ */
  IF ~~ THEN GOTO 336
END

IF ~~ THEN BEGIN 336 // from: 335.0
  SAY #35625 /* ~I've come to this point partly from your own advice, <CHARNAME>. You do not like it? Fair enough... I do, and 'tis more than enough for me.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 337 // from: 328.1
  SAY #35626 /* ~Well said and much appreciated by this formerly dour knight, my lady! 'Tis a grand thing to be complimented by a beautiful lady, especially one with your grace.~ */
  IF ~~ THEN GOTO 338
END

IF ~~ THEN BEGIN 338 // from: 337.0 340.0
  SAY #35627 /* ~There's much I'd like to see and do... but for now, it will suffice to keep the company of such a grand woman as yourself. Come, let us complete your quest posthaste.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 339 // from: 328.2
  SAY #35628 /* ~No opinion, eh? Shall I dance a jig for you, my lady? Perhaps some flowers picked from the field to please you and make you laugh?~ */
  IF ~~ THEN GOTO 340
END

IF ~~ THEN BEGIN 340 // from: 339.0
  SAY #35629 /* ~I have become what I am partly at your urging, <CHARNAME>. I am a free creature now, and one that will win you away from your "no opinion" with a smile.~ */
  IF ~~ THEN GOTO 338
END

IF WEIGHT #16 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",30)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 341 // from:
  SAY #35630 /* ~My lady, I have been watching you most intently these past few hours, and I have come to a conclusion about you... Would you like to hear my thoughts?~ [ANOMEN83] */
  IF ~~ THEN REPLY #35635 /* ~A conclusion about me? What kind of conclusion?~ */ GOTO 342
  IF ~~ THEN REPLY #35636 /* ~If you must.~ */ GOTO 342
  IF ~~ THEN REPLY #35638 /* ~I'm not interested, Anomen.~ */ GOTO 348
END

IF ~~ THEN BEGIN 342 // from: 341.0 341.1 348.0
  SAY #35639 /* ~When I first met you, my lady, I knew there was something about you that drew me. Some measure of your heart, some hint of darkness behind the light of your soul... I am not sure.~ */
  IF ~~ THEN GOTO 343
END

IF ~~ THEN BEGIN 343 // from: 342.0
  SAY #35641 /* ~I refrained from telling you how I felt, of course... it is not proper for a knight of the Order to be so unbecoming. But I am under no such restrictions now.~ */
  IF ~~ THEN GOTO 344
END

IF ~~ THEN BEGIN 344 // from: 343.0
  SAY #35642 /* ~I have opened myself to you more than once, and I have followed your good advice. I have claimed you as a friend, and yet yearned for more than that.~ */
  IF ~~ THEN GOTO 345
END

IF ~~ THEN BEGIN 345 // from: 344.0
  SAY #35643 /* ~You are a beautiful woman, <CHARNAME>... full of a life that I have always desired. I wish to experience new things, now that I am free... and I wish to be closer to you.~ */
  IF ~~ THEN GOTO 346
END

IF ~~ THEN BEGIN 346 // from: 345.0
  SAY #35644 /* ~Turn me away or scorn me, I'll not fall away so easily. You have captured my heart with your enchanting spirit, <CHARNAME>, and there is naught that I can do to resist you.~ */
  IF ~~ THEN GOTO 347
END

IF ~~ THEN BEGIN 347 // from: 346.0
  SAY #35645 /* ~Will you allow this poor, fallen knight to lay his rose at your feet, my lady? Allow me one kiss on your petal lips, and I shall be to heaven bound...~ */
  IF ~~ THEN REPLY #35646 /* ~Ha ha! You may do as you like, good Anomen.~ */ GOTO 349
  IF ~~ THEN REPLY #35648 /* ~A kiss? I... I suppose so...~ */ GOTO 349
  IF ~~ THEN REPLY #35649 /* ~You can recite poetry as much as you wish, Anomen, but you'll not get a kiss from me.~ */ GOTO 352
  IF ~~ THEN REPLY #35651 /* ~Get your hands away from me, you lumbering lummox! I'll not have you pawing me like some overgrown boy!~ */ GOTO 357
END

IF ~~ THEN BEGIN 348 // from: 341.2
  SAY #35659 /* ~But I am most interested, my lady. Be affronted, if you will, but the new Anomen will open his heart to the woman he follows into the jaws of death daily.~ */
  IF ~~ THEN GOTO 342
END

IF ~~ THEN BEGIN 349 // from: 347.0 347.1
  SAY #35665 /* ~Then close your eyes, and I shall do the same... we shall meet for a moment as if we were two innocents coming together in the dark. A single brush of our lips, a kiss...~ */
  IF ~~ THEN GOTO 350
END

IF ~~ THEN BEGIN 350 // from: 349.0
  SAY #35666 /* ~...and there... I shall savor this, my dear, this most sweet favor of yours. I know many pretty lines of poetry from my teachings, but I have never known the favor of a woman.~ */
  IF ~~ THEN GOTO 351
END

IF ~~ THEN BEGIN 351 // from: 350.0
  SAY #35667 /* ~Of all the things I might wish to experience, this is the one I most longed for. A promise for what is to come. Let us... continue on now lest the others begin to stare.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 352 // from: 347.2
  SAY #35668 /* ~I know many pretty words, my lady, from my long studies. But I have never known the favor of a woman as yourself.~ */
  IF ~~ THEN GOTO 353
END

IF ~~ THEN BEGIN 353 // from: 352.0
  SAY #35669 /* ~You could turn the world aside with your power and skill as easily as you brush aside my advances... I follow you willingly and with vigor, and I shall continue to do so.~ */
  IF ~~ THEN GOTO 354
END

IF ~~ THEN BEGIN 354 // from: 353.0
  SAY #35670 /* ~You've refused me, of course... no less than I expected. I am a poor excuse for a courtier and a poorer excuse for a lover, but I shall not give up so easily, my lady.~ */
  IF ~~ THEN GOTO 355
END

IF ~~ THEN BEGIN 355 // from: 354.0 357.0
  SAY #35671 /* ~You may have captured me, but I am not so helpless... one day, I shall capture you, too. Either that or I am the simple fool that I appear to be, hmm? We shall see.~ */
  IF ~~ THEN GOTO 356
END

IF ~~ THEN BEGIN 356 // from: 355.0
  SAY #35672 /* ~Now... let us catch up with our companions before their stares grow more curious.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 357 // from: 347.3
  SAY #35673 /* ~Hah! You wound me with your words, my lady, but I am not so easily dissuaded. I know many pretty words, but I have never known the favor of a beautiful woman.~ */
  IF ~~ THEN GOTO 355
END

IF WEIGHT #17 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",32)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 358 // from:
  SAY #35674 /* ~While the others retire to their sacks, might I persuade you to come with me somewhere away from their ears? My words are for yours alone.~ [ANOMEN84] */
  IF ~~ THEN REPLY #35677 /* ~Very well, I will go with you.~ */ GOTO 359
  IF ~~ THEN REPLY #35678 /* ~As you wish... but no funny business.~ */ GOTO 362
  IF ~~ THEN REPLY #35679 /* ~I am tired, Anomen... I wish only to sleep.~ */ GOTO 363
  IF ~~ THEN REPLY #35680 /* ~Forget it. Go somewhere by yourself if you want to be alone.~ */ GOTO 365
END

IF ~~ THEN BEGIN 359 // from: 358.0 364.0 365.0
  SAY #35683 /* ~Come aside, then, and let us talk in earnest. I... I spoke to you earlier of my feelings for you, <CHARNAME>. If you thought that I was being facetious, then I apologize.~ */
  IF ~~ THEN GOTO 360
END

IF ~~ THEN BEGIN 360 // from: 359.0 362.0
  SAY #35685 /* ~Nothing would make me happier than to please you... and to lie with you tonight. I have dreamt about this moment, my lady, and I believe the moment is right.~ */
  IF ~~ THEN GOTO 361
END

IF ~~ THEN BEGIN 361 // from: 360.0
  SAY #35687 /* ~Here... in this place. Let me remove my tunic, and you may gaze upon my body, honed through years of exertion... and you may decide for yourself if I am worthy of you.~ */
  IF ~~ THEN REPLY #35688 /* ~You are, Anomen...~ */ GOTO 366
  IF ~~ THEN REPLY #35691 /* ~Say no more, Anomen. You needn't exert yourself so just to warm my bed...~ */ GOTO 366
  IF ~~ THEN REPLY #35689 /* ~I came here to talk, not to spend the night.~ */ GOTO 367
  IF ~~ THEN REPLY #35690 /* ~Forget it, Anomen. I'm not falling for a few lines.~ */ GOTO 369
END

IF ~~ THEN BEGIN 362 // from: 358.1 364.1 365.1
  SAY #35692 /* ~Come with me, then, for I consider nothing I have to say or offer to be funny. If you consider me flippant, then I apologize... my yearning for you is both true and honest.~ */
  IF ~~ THEN GOTO 360
END

IF ~~ THEN BEGIN 363 // from: 358.2
  SAY #35693 /* ~There is time enough for all of us to sleep, my lady. But the time for an embrace comes seldom enough to those who face death on a moment's notice.~ */
  IF ~~ THEN GOTO 364
END

IF ~~ THEN BEGIN 364 // from: 363.0
  SAY #35695 /* ~Please reconsider, <CHARNAME>. I cannot stand alone a moment longer, looking upon you without touching... Come aside with me, and let me speak plainly of these things.~ */
  IF ~~ THEN REPLY #35696 /* ~Very well, I will go with you.~ */ GOTO 359
  IF ~~ THEN REPLY #35697 /* ~Fine... but no funny business.~ */ GOTO 362
  IF ~~ THEN REPLY #35698 /* ~Forget it... I said I wasn't interested, and I meant it.~ */ GOTO 371
END

IF ~~ THEN BEGIN 365 // from: 358.3
  SAY #35700 /* ~I do not wish to be alone, my lady... I wish to be with you! For ones such as we, the time for solitude and love comes so seldom... do not turn me aside, <CHARNAME>, I beg of you.~ */
  IF ~~ THEN REPLY #35701 /* ~Very well... I will go with you.~ */ GOTO 359
  IF ~~ THEN REPLY #35702 /* ~Fine... but no funny business.~ */ GOTO 362
  IF ~~ THEN REPLY #35703 /* ~No, Anomen... and I mean it.~ */ GOTO 371
END

IF ~~ THEN BEGIN 366 // from: 361.0 361.1 368.1
  SAY #35704 /* ~Glad I am to hear it, my love. Never has a moment been more anticipated. Let me hold you tight through the night, then, as I show you how gentle a man may be...~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 367 // from: 361.2
  SAY #35706 /* ~This is talk, my lady... this is me telling you of my desire and my love. I want to listen to your heartbeat, and I want you to feel mine.~ */
  IF ~~ THEN GOTO 368
END

IF ~~ THEN BEGIN 368 // from: 367.0
  SAY #35707 /* ~I want to experience passion, <CHARNAME>, and I want to experience it with you. Please do not deny me this... I do not think I could stand it.~ */
  IF ~~ THEN REPLY #35708 /* ~That's too bad. I'm going back to rest.~ */ GOTO 371
  IF ~~ THEN REPLY #35709 /* ~Very well then, Anomen... you've won me over.~ */ GOTO 366
END

IF ~~ THEN BEGIN 369 // from: 361.3
  SAY #35710 /* ~These are not "lines," my lady. These are feelings honestly expressed. But if you cannot conceive of it, then I'll not bother you further.~ */
  IF ~~ THEN GOTO 370
END

IF ~~ THEN BEGIN 370 // from: 369.0 371.0
  SAY #35711 /* ~I shall find another, <CHARNAME>. One day, perhaps... and I hope she will be as beautiful and alluring as you.~ */
  IF ~~ THEN DO ~RestParty()
SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 371 // from: 364.2 365.2 368.0
  SAY #35712 /* ~That saddens me, for my feelings were truly meant. If you cannot conceive of passion with me, however, I'll not force it upon you, nor bother you further.~ */
  IF ~~ THEN GOTO 370
END

IF WEIGHT #18 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",34)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 372 // from:
  SAY #35714 /* ~Hmm. I have been thinking—I am still a bit bitter at being rejected by the Order, but... in many ways, I have never felt so... happy. Ha! Is that not odd?~ [ANOMEN85] */
  IF ~~ THEN REPLY #35718 /* ~Sometimes I find myself capable of believing anything.~ */ GOTO 373
  IF ~~ THEN REPLY #35719 /* ~And why are you so happy, Anomen?~ */ GOTO 379
  IF ~~ THEN REPLY #35721 /* ~Hmph. You're happy because we laid together, is that it?~ */ GOTO 380
  IF ~~ THEN REPLY #35722 /* ~Not now, Anomen. This is not a good time.~ */ GOTO 381
END

IF ~~ THEN BEGIN 373 // from: 372.0
  SAY #35723 /* ~Aye, I know what you mean. I've seen much in recent days that easily rivals and even surpasses anything I have encountered before now.~ */
  IF ~~ THEN GOTO 374
END

IF ~~ THEN BEGIN 374 // from: 373.0 379.0 380.0
  SAY #35724 /* ~But it is not just that. Not a month ago, I never would have foreseen this. Rejected by the Order, I would have thought my life over. But the freedom... it is most intoxicating.~ */
  IF ~~ THEN GOTO 375
END

IF ~~ THEN BEGIN 375 // from: 374.0
  SAY #35726 /* ~I need no longer restrict myself to dusty codes of conduct and goodness. No more worrying about honor... I may do as I please and live life as I wish. And I have found you.~ */
  IF ~~ THEN GOTO 376
END

IF ~~ THEN BEGIN 376 // from: 375.0
  SAY #35727 /* ~I am glad that I listened to your direction, that you chose to push me onto this path, my lady. I never would have rested with Moira's death being unavenged.~ */
  IF ~~ THEN GOTO 377
END

IF ~~ THEN BEGIN 377 // from: 376.0
  SAY #35728 /* ~And I know that I have not done anything untoward. Helm has not been offended... he accepts my worship still. The Order has turned me aside, but my god knows better.~ */
  IF ~~ THEN GOTO 378
END

IF ~~ THEN BEGIN 378 // from: 377.0
  SAY #35729 /* ~Things have gone well, I think. Helm has worked a mysterious trick on my destiny. We are meant to be together, you and I... I am interested to see what will come of it.~ */
  IF ~~ THEN REPLY #35730 /* ~I agree... we are meant to be together.~ */ GOTO 382
  IF ~~ THEN REPLY #35731 /* ~I do not think you should talk so flippantly of what Helm is thinking... overconfidence can be dangerous.~ */ GOTO 383
  IF ~~ THEN REPLY #35733 /* ~I don't know if we're meant to be together, really.~ */ GOTO 384
  IF ~~ THEN REPLY #35734 /* ~Don't go making plans... you may not be around to see them through.~ */ GOTO 385
END

IF ~~ THEN BEGIN 379 // from: 372.1
  SAY #35753 /* ~Hmm. Do you suspect me of still being bitter against the Order, then, my lady? Perhaps a little, I am... but moreover I am glad to be rid of the yoke of that sad group of men.~ */
  IF ~~ THEN GOTO 374
END

IF ~~ THEN BEGIN 380 // from: 372.2
  SAY #35754 /* ~Ha! That is part of my reasoning, perhaps, but not in the manner that your glare suggests. I have been touched by your heart and am the better for it by far, believe me.~ */
  IF ~~ THEN GOTO 374
END

IF ~~ THEN BEGIN 381 // from: 372.3
  SAY #35755 /* ~Yes, yes, of course. I suppose I can espouse theories on the cause of my delirium at any time. Come, then, and let us continue our meanderings.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 382 // from: 378.0
  SAY #35756 /* ~Well, I'm pleased to hear you say that, my lady. I've become quite used to your company over our time together... and I have no wish to see us part ways.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 383 // from: 378.1
  SAY #35757 /* ~I think I know what Helm approves or disapproves of better than some, my lady. He has not abandoned me... at least not yet.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 384 // from: 378.2
  SAY #35758 /* ~Deny it if you wish, my lady, 'tis destiny and there is no denying it. But... you are likely correct. Fate likely has a few surprises in store for us yet.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 385 // from: 378.3
  SAY #35759 /* ~Aye. Death may come at any time for either of us, 'tis true. No one may know what fate has up its sleeve... but I'll make a wager on it regardless, my lady.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #19 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",36)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 386 // from:
  SAY #35760 /* ~We are to rest now, are we? Well, that is good. Come, my lady... I wish to speak with you for a moment away from the ears of others.~ [ANOMEN86] */
  IF ~~ THEN GOTO 387
END

IF ~~ THEN BEGIN 387 // from: 386.0
  SAY #35761 /* ~I... have something I must say to you, <CHARNAME>. I do not wish you to think me flippant or lacking in sincerity... I mean this most honestly, what I will say.~ */
  IF ~~ THEN GOTO 388
END

IF ~~ THEN BEGIN 388 // from: 387.0
  SAY #35762 /* ~I love you. A profound declaration, I know, but never have I felt its like. You have been patient and yet strong. You have set the recent course of my life, and I am the better for it.~ */
  IF ~~ THEN GOTO 389
END

IF ~~ THEN BEGIN 389 // from: 388.0
  SAY #35763 /* ~My... my life is full of chaos now, and I wish for there to be one thing that is permanent. So I offer my heart to you, along with my service and my companionship.~ */
  IF ~~ THEN GOTO 390
END

IF ~~ THEN BEGIN 390 // from: 389.0
  SAY #35764 /* ~I wish to remain with you until fate tears us apart, and even then I will brave death itself to be together with you. Will you have me, <CHARNAME>? Will you accept my heart?~ */
  IF ~~ THEN REPLY #35767 /* ~I will accept it gladly, Anomen.~ */ GOTO 391
  IF ~~ THEN REPLY #35768 /* ~If that is what it will take to keep you at my side, I accept.~ */ GOTO 392
  IF ~~ THEN REPLY #35769 /* ~Death may take either of us at any moment, Anomen. I cannot accept your pledge.~ */ GOTO 393
  IF ~~ THEN REPLY #35770 /* ~No, Anomen... I do not love you.~ */ GOTO 394
  IF ~~ THEN REPLY #35771 /* ~Don't be ridiculous. You are out of your mind, fool, if you think I would ever accept such a pledge.~ */ GOTO 397
END

IF ~~ THEN BEGIN 391 // from: 390.0
  SAY #35772 /* ~Most wondrous occasion! I will shout my love to the heavens themselves! I shall be your faithful servant and your lover... let nothing else come between us.~ */
  IF ~~ THEN DO ~SetGlobalTimer("SpawnTerl","GLOBAL",TWO_DAYS)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 392 // from: 390.1
  SAY #35773 /* ~I... I hope that means that I have some measure of affection from you as well. If that is so, then I agree to your acceptance. I shall be your faithful servant for as long as fate allows.~ */
  IF ~~ THEN DO ~SetGlobalTimer("SpawnTerl","GLOBAL",TWO_DAYS)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 393 // from: 390.2
  SAY #35774 /* ~Yes. Yes, you tell the truth of it. It matters not, my love... I shall remain at your side until this quest of yours is completed. And... perhaps then your mind will have changed its course.~ */
  IF ~~ THEN DO ~SetGlobalTimer("SpawnTerl","GLOBAL",TWO_DAYS)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 394 // from: 390.3
  SAY #35775 /* ~Ahhhh... the truth burns my soul, to hear such words from your lips!~ */
  IF ~~ THEN GOTO 395
END

IF ~~ THEN BEGIN 395 // from: 394.0
  SAY #35776 /* ~But... better to have it said now than to suffer at length. Turned away from the Order and my love both... 'tis my fate, it seems.~ */
  IF ~~ THEN GOTO 396
END

IF ~~ THEN BEGIN 396 // from: 395.0
  SAY #35777 /* ~I shall say it only one more time, then... I love you, <CHARNAME>. I love you faithfully and truly, and that shall never end. And... and I shall bother you no more.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 397 // from: 390.4
  SAY #35778 /* ~I am out of my mind, yes. Out of my mind with love and adoration. And yet, to be scorned so by you... it burns my soul to hear such.~ */
  IF ~~ THEN GOTO 398
END

IF ~~ THEN BEGIN 398 // from: 397.0
  SAY #35779 /* ~I... I thought that there was more between us. Or perhaps you mean to drive me away, I am unsure. If so... you are successful in your plan.~ */
  IF ~~ THEN GOTO 399
END

IF ~~ THEN BEGIN 399 // from: 398.0
  SAY #35780 /* ~I... I cannot stay, for I love you still and cannot remain in your sight knowing that you scorn me so. Farewell then, my love... you will see me not again.~ */
  IF ~~ THEN DO ~LeaveParty()
RestParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #20 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",28)
Global("AnomenIsKnight","GLOBAL",1)
~ THEN BEGIN 400 // from:
  SAY #35781 /* ~A glorious day it is, m'lady! I have achieved my dream, and I owe much of that to your assistance and counsel. I... I am most grateful to you for it.~ [ANOMEN87] */
  IF ~~ THEN REPLY #35782 /* ~Thank you... I was happy to help.~ */ DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
~ GOTO 401
  IF ~~ THEN REPLY #35783 /* ~I had nothing to do with it, Anomen. You were proving yourself long before I came.~ */ DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
~ GOTO 406
  IF ~~ THEN REPLY #35784 /* ~You seem quite pleased with yourself.~ */ DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
~ GOTO 407
  IF ~~ THEN REPLY #35785 /* ~Good for you... now we need to get moving.~ */ DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
~ GOTO 408
END

IF ~~ THEN BEGIN 401 // from: 400.0
  SAY #35786 /* ~And help you did. Meeting your group of fellows has affected me in the most fortunate way. To think I had such grave doubts... that seems like another time for me now.~ */
  IF ~~ THEN GOTO 402
END

IF ~~ THEN BEGIN 402 // from: 401.0 406.0 407.0
  SAY #35787 /* ~I spoke to Sir Ryan Trawl before I left the headquarters... he wishes me to lead an expedition to the far south. I will have my own soldiers under my command, <CHARNAME>!~ */
  IF ~~ THEN GOTO 403
END

IF ~~ THEN BEGIN 403 // from: 402.0
  SAY #35788 /* ~I was also told that they plan on giving me a squire or two, that I might teach my prowess to young initiates. That, and my own quarters within the Order building as well.~ */
  IF ~~ THEN GOTO 404
END

IF ~~ THEN BEGIN 404 // from: 403.0
  SAY #35790 /* ~Sir Ryan Trawl also mentioned that my duties with the Order could be put aside for the moment so that I might continue my travels with you. ~ */
  IF ~~ THEN GOTO 405
END

IF ~~ THEN BEGIN 405 // from: 404.0
  SAY #35792 /* ~Very few novices are given such permission after they achieve the rank of knight. I feel quite privileged. Come... let us continue your journey and save your sister, yes?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 406 // from: 400.1
  SAY #35794 /* ~Perhaps so, my lady, but my doubts almost derailed me from my quest. You led me through that dark path, and I have you to thank for it, modest as you might be.~ */
  IF ~~ THEN GOTO 402
END

IF ~~ THEN BEGIN 407 // from: 400.2
  SAY #35795 /* ~Aye, I truly am. The recent days with my doubt and dark musings seem far enough away, like an unpleasant memory. Your advice and aid was what brought me through that.~ */
  IF ~~ THEN GOTO 402
END

IF ~~ THEN BEGIN 408 // from: 400.3
  SAY #35796 /* ~Aye, indeed we do. Sir Ryan Trawl has told me I may remain with you for a while yet to complete the quest you have started. Lead on, fair lady, and I will follow faithfully.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #21 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",30)
Global("AnomenIsKnight","GLOBAL",1)
~ THEN BEGIN 409 // from:
  SAY #35797 /* ~You see this flower I have picked here? 'Tis a rare find... a crimson rhodelia, if I am not mistaken.~ [ANOMEN88] */
  IF ~~ THEN REPLY #35802 /* ~What of it?~ */ GOTO 410
  IF ~~ THEN REPLY #35803 /* ~It's a pretty enough flower.~ */ GOTO 410
  IF ~~ THEN REPLY #35804 /* ~Do you always go around picking flowers, Anomen?~ */ GOTO 412
END

IF ~~ THEN BEGIN 410 // from: 409.0 409.1 412.0
  SAY #35805 /* ~ 'Tis a most stately flower, my lady. Its color has the most fiery temperament, yet its aroma is sweet. It is the flower of lovers, yet it is also the flower of vengeance and warriors.~ */
  IF ~~ THEN GOTO 411
END

IF ~~ THEN BEGIN 411 // from: 410.0
  SAY #35806 /* ~It reminded me of you, my lady. Beautiful to look upon, yet with a powerful nature. I find myself drawn to its scent, giving myself over almost to distraction.~ */
  IF ~~ THEN REPLY #35810 /* ~You are quite the flatterer, Anomen.~ */ GOTO 413
  IF ~~ THEN REPLY #35812 /* ~I dislike being compared to a simple flower.~ */ GOTO 417
  IF ~~ THEN REPLY #35813 /* ~Do not be an idiot, Anomen. I am no flower, and your poetry fills the area with an aroma far more powerful than any plant.~ */ GOTO 418
END

IF ~~ THEN BEGIN 412 // from: 409.2
  SAY #35814 /* ~Not normally, no. And you may stare at me oddly, if you wish; I do not mind. I have grown accustomed of late to doing many odd things. Such as finding this rhodelia.~ */
  IF ~~ THEN GOTO 410
END

IF ~~ THEN BEGIN 413 // from: 411.0
  SAY #35815 /* ~Nonsense, my lady. Flattery would imply that I was exaggerating. I find instead that this flower is but a pale imitation of the attraction you hold for me.~ */
  IF ~~ THEN GOTO 414
END

IF ~~ THEN BEGIN 414 // from: 413.0 417.0
  SAY #35816 /* ~You may find what I say forward. And if you find it unwelcome, I shall desist. But I have discovered my feelings for you to have grown beyond that of mere friendship or alliance.~ */
  IF ~~ THEN GOTO 415
END

IF ~~ THEN BEGIN 415 // from: 414.0
  SAY #35817 /* ~I have said many times how grateful I am, but I have never told you that I was attracted to you from the start... your heart and your bright soul, not to mention your beauty.~ */
  IF ~~ THEN GOTO 416
END

IF ~~ THEN BEGIN 416 // from: 415.0
  SAY #35818 /* ~Do... do my words offend you, my lady? Have I overstepped myself?~ */
  IF ~~ THEN REPLY #35822 /* ~No, I take no offense. I rather like it.~ */ GOTO 420
  IF ~~ THEN REPLY #35823 /* ~I take no offense, Anomen, but I rarely tolerate such foolishness.~ */ GOTO 422
  IF ~~ THEN REPLY #35824 /* ~You have, and I'll have no more of it.~ */ GOTO 424
END

IF ~~ THEN BEGIN 417 // from: 411.1
  SAY #35819 /* ~And rightly you should be. It is but a pale comparison to your true beauty and possesses not a tenth of your merits... but it is the closest to you that I have found.~ */
  IF ~~ THEN GOTO 414
END

IF ~~ THEN BEGIN 418 // from: 411.2
  SAY #35820 /* ~I... I was not trying to be an idiot, as you say, my lady. I was seeking to speak pretty words to you, as pretty words I know well.~ */
  IF ~~ THEN GOTO 419
END

IF ~~ THEN BEGIN 419 // from: 418.0
  SAY #35821 /* ~But if I am... if I am being foolish, then I shall desist. Please forgive me for overstepping my bounds, my lady. I... I meant no harm.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 420 // from: 416.0
  SAY #35826 /* ~I am pleased. I know little in the way of pretty women such as yourself. My experience being thus, I'll express myself as best I am able, and be thrilled by your response.~ */
  IF ~~ THEN GOTO 421
END

IF ~~ THEN BEGIN 421 // from: 420.0
  SAY #35827 /* ~Come, then, good lady. Let us continue on your quest... We can talk more at a later time, and I shall be free to compliment you at your leisure.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 422 // from: 416.1
  SAY #35828 /* ~I was hoping not to appear foolish, my lady. I know little as to the favor of a pretty woman. My experience being thus, I try to express myself as best as I am able.~ */
  IF ~~ THEN GOTO 423
END

IF ~~ THEN BEGIN 423 // from: 422.0
  SAY #35829 /* ~Do not tease me, though... I mean well and am honest when I speak of you, my lady. But I shall push no more... Let us continue our travels... we can speak more later of it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 424 // from: 416.2
  SAY #35830 /* ~I... I see. It was not my intent to offend you, my lady. I shall bother you no more with my sorry courting, then. Please... please forgive me.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #22 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",32)
Global("AnomenIsKnight","GLOBAL",1)
~ THEN BEGIN 425 // from:
  SAY #35831 /* ~Might I be able to draw you away from the others for a while as they prepare to sleep? I have something to speak to you of, and 'tis for your ears only.~ [ANOMEN89] */
  IF ~~ THEN REPLY #35833 /* ~Very well, I shall go with you.~ */ GOTO 426
  IF ~~ THEN REPLY #35834 /* ~I'll go with you, Anomen... so long as there's no funny business.~ */ GOTO 430
  IF ~~ THEN REPLY #35835 /* ~Forget it, Anomen... I just want to sleep.~ */ GOTO 431
END

IF ~~ THEN BEGIN 426 // from: 425.0 430.0 431.0
  SAY #35848 /* ~Now that we are alone, I wish to tell you my adoration of you is sincere. I have met no one like you before, my lady, and I suspect that I will meet no one like you again.~ */
  IF ~~ THEN GOTO 427
END

IF ~~ THEN BEGIN 427 // from: 426.0
  SAY #35850 /* ~You have become the captain of my soul, and have kept me on the path of righteousness and good... and aided me in achieving a dream I had nearly thought to be impossible.~ */
  IF ~~ THEN GOTO 428
END

IF ~~ THEN BEGIN 428 // from: 427.0
  SAY #35851 /* ~I... I wish to become closer to you, <CHARNAME>. I wish to feel you in my arms, to caress your skin and lie with you in the night.~ */
  IF ~~ THEN GOTO 429
END

IF ~~ THEN BEGIN 429 // from: 428.0
  SAY #35852 /* ~Am I being too forward with you, my lady? Would you find a poor knight such as I an acceptable lover? I... would not be offended if you did not; I yearn only to be with you.~ */
  IF ~~ THEN REPLY #35853 /* ~You are not being too forward, Anomen... I wish to be with you as well.~ */ GOTO 432
  IF ~~ THEN REPLY #35854 /* ~I have no objections, so long as you stay with me.~ */ GOTO 433
  IF ~~ THEN REPLY #35855 /* ~I came here to talk, Anomen, nothing more.~ */ GOTO 435
  IF ~~ THEN REPLY #35856 /* ~Forget it, Anomen... I've no interest in this.~ */ GOTO 437
END

IF ~~ THEN BEGIN 430 // from: 425.1 431.1
  SAY #35857 /* ~I find nothing funny in what I wish to speak to you of, my lady. Know that all I say comes from my heart and is not meant to be frivolous or flippant.~ */
  IF ~~ THEN GOTO 426
END

IF ~~ THEN BEGIN 431 // from: 425.2
  SAY #35860 /* ~There is time enough for sleep, is there not? We have little enough time in our dangerous lives to steal a moment for ourselves... can I not persuade you to consider what I say?~ */
  IF ~~ THEN REPLY #35861 /* ~Very well, Anomen. I will go with you.~ */ GOTO 426
  IF ~~ THEN REPLY #35862 /* ~Fine. But nothing funny.~ */ GOTO 430
  IF ~~ THEN REPLY #35863 /* ~No, Anomen... I said no, and I meant it.~ */ GOTO 437
END

IF ~~ THEN BEGIN 432 // from: 429.0
  SAY #35865 /* ~I am glad to hear it, my love. Come to me, then... I shall remove my too-worn armor, and we can lie together for the eve... and I shall show you the love that I hold for you...~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",2)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 433 // from: 429.1 436.0
  SAY #35866 /* ~I would yearn to hear words of reciprocation... but I shall accept your agreement for now. I hope, in time, you will feel the same passion for me that I do for you.~ */
  IF ~~ THEN GOTO 434
END

IF ~~ THEN BEGIN 434 // from: 433.0
  SAY #35867 /* ~For now, however, I shall be content to show you passion... let me remove my worn armor, and we may lie together, and I will be content for a time, with you...~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 435 // from: 429.2
  SAY #35868 /* ~This is talk, my lady... this is me telling you of my desire and my love. I want to listen to your heartbeat, and I want you to feel mine.~ */
  IF ~~ THEN GOTO 436
END

IF ~~ THEN BEGIN 436 // from: 435.0
  SAY #35870 /* ~I want to show you the depth of the passion I feel for you, my lady. If you... if you truly do not wish it, however, I will understand.~ */
  IF ~~ THEN REPLY #35871 /* ~Very well, Anomen... show me your passion, if you wish.~ */ GOTO 433
  IF ~~ THEN REPLY #35872 /* ~I do not wish it. I would prefer to go back to the camp now.~ */ GOTO 437
  IF ~~ THEN REPLY #35874 /* ~Don't be a fool, Anomen. I said no, and I meant it... and I resent having to tell you twice!~ */ GOTO 438
END

IF ~~ THEN BEGIN 437 // from: 429.3 431.2 436.1
  SAY #35876 /* ~As you wish, my lady. Perhaps the time is not right, or... perhaps you do not feel the same as I. I wish no answer just yet. I am content to remain at your side, a follower and companion.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 438 // from: 436.2
  SAY #35879 /* ~I... I meant no offense. I only wished to express myself, and I seem to have done a poor job of it. I shall bother you no further, then, with my clumsy and inexperienced efforts.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
RestParty()
~ EXIT
END

IF WEIGHT #23 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",34)
Global("AnomenIsKnight","GLOBAL",1)
~ THEN BEGIN 439 // from:
  SAY #35880 /* ~I have been thinking of many things now, as we travel. I must admit that I never have felt happier and more content... and yet a week ago I would not have thought this even possible.~ [ANOMEN90] */
  IF ~~ THEN REPLY #35886 /* ~Why are you so happy?~ */ GOTO 440
  IF ~~ THEN REPLY #35887 /* ~I'll believe just about anything these days.~ */ GOTO 444
  IF ~~ THEN REPLY #35888 /* ~Good for you... now let's keep moving.~ */ GOTO 445
END

IF ~~ THEN BEGIN 440 // from: 439.0
  SAY #35906 /* ~I am simply glad, my lady, that things have worked out as they have. I am a full member of the Order, as I have always wished, and my heart has never felt so calm.~ */
  IF ~~ THEN GOTO 441
END

IF ~~ THEN BEGIN 441 // from: 440.0 444.0
  SAY #35907 /* ~I have also been thinking of Saerk... and I am glad that you pushed me to refrain from taking vengeance on the man. There was no real evidence of his involvement, was there?~ */
  IF ~~ THEN GOTO 442
END

IF ~~ THEN BEGIN 442 // from: 441.0
  SAY #35908 /* ~It would have been wrong of me to listen to my father's ravings. Moira... she would not have wanted me to take bloody vengeance for her, not if it wasn't true.~ */
  IF ~~ THEN GOTO 443
END

IF ~~ THEN BEGIN 443 // from: 442.0
  SAY #35909 /* ~And, if... if Saerk did those things... well. Well, he will pay for them. Someday... I suppose. The gods will see to that.~ */
  IF ~~ THEN REPLY #35910 /* ~You don't sound very convinced of that.~ */ GOTO 448
END

IF ~~ THEN BEGIN 444 // from: 439.1
  SAY #35911 /* ~Aye, I know what you mean. I have seen things in recent days that easily rival and surpass the few adventures I have had throughout my life. But that is not the entirety of it.~ */
  IF ~~ THEN GOTO 441
END

IF ~~ THEN BEGIN 445 // from: 439.2
  SAY #35912 /* ~Aye, perhaps now is not the best time to talk. I only wished to thank you, my lady... for pushing me towards keeping the righteous path during that business.~ */
  IF ~~ THEN GOTO 446
END

IF ~~ THEN BEGIN 446 // from: 445.0
  SAY #35913 /* ~It... it would not have been right for me to take vengeance. And I achieved my dream in the Order, after all that. Father... will just have to be satisfied with things as they are... yes.~ */
  IF ~~ THEN GOTO 447
END

IF ~~ THEN BEGIN 447 // from: 446.0
  SAY #35914 /* ~Ah, but yet I ramble on, don't I? Come, impatient woman... let us keep moving, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 448 // from: 443.0
  SAY #35915 /* ~Hm? Perhaps I don't at that. I simply find myself thinking of my father, alone in the mansion and drinking himself away with bitter thoughts of myself and my sister.~ */
  IF ~~ THEN GOTO 449
END

IF ~~ THEN BEGIN 449 // from: 448.0
  SAY #35916 /* ~I hope that he will find it in himself to forget about Saerk and rebuild what he has lost. Perhaps he can find a new wife... lose the hatred that festers in his heart as I have.~ */
  IF ~~ THEN GOTO 450
END

IF ~~ THEN BEGIN 450 // from: 449.0
  SAY #35917 /* ~Ahhhh, it is a simple hope, is all. But not likely. Perhaps Father will speak to me again when I next return to him. Moira... Moira would want me to, I think.~ */
  IF ~~ THEN GOTO 451
END

IF ~~ THEN BEGIN 451 // from: 450.0
  SAY #35918 /* ~*sigh* But the thought saddens me now when I wanted to think of glad things. Such as you. Come, my love... let us move on now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #24 ~  Global("AnomenMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",36)
Global("AnomenIsKnight","GLOBAL",1)
~ THEN BEGIN 452 // from:
  SAY #35919 /* ~We are going to rest here, are we? Then let us away to a secluded corner for a moment. I am eager to express something to you that I have been mulling over all day.~ [ANOMEN91] */
  IF ~~ THEN DO ~SetGlobalTimer("SpawnTerl","GLOBAL",THREE_DAYS)
~ GOTO 453
END

IF ~~ THEN BEGIN 453 // from: 452.0
  SAY #36022 /* ~When I first met you, my lady... there were many things that went through my head. The possibility that you were not what you seemed, for instance.~ */
  IF ~~ THEN GOTO 454
END

IF ~~ THEN BEGIN 454 // from: 453.0
  SAY #36023 /* ~But what was most striking was the immediacy with which you afflicted my heart. I ignored it, denied it... until recently. And now it consumes my every waking moment.~ */
  IF ~~ THEN GOTO 455
END

IF ~~ THEN BEGIN 455 // from: 454.0
  SAY #36024 /* ~I am completely in love with you, <CHARNAME>. I follow you into battle, trust your wisdom without reservation, and would, without hesitation, give my life to protect you.~ */
  IF ~~ THEN GOTO 456
END

IF ~~ THEN BEGIN 456 // from: 455.0
  SAY #36026 /* ~There is so much chaos in your... in our... life, I find myself yearning for something that is permanent. I... would not ask you to promise anything you could not give, my lady.~ */
  IF ~~ THEN GOTO 457
END

IF ~~ THEN BEGIN 457 // from: 456.0
  SAY #36028 /* ~There is death waiting around every corner for us, I know. All I ask, then, is that you accept me as your servant... that in the days to come, we shall struggle to remain together...~ */
  IF ~~ THEN GOTO 458
END

IF ~~ THEN BEGIN 458 // from: 457.0
  SAY #36029 /* ~That we shall not abandon each other. If I continue to remain with you, my love... I could not bear our parting. If... you cannot see that for us... please... tell me now...~ */
  IF ~~ THEN REPLY #36032 /* ~I love you too, Anomen... and I do not want us to part either.~ */ GOTO 459
  IF ~~ THEN REPLY #36033 /* ~I do not know what the future will bring, Anomen... but I do not want you to leave me.~ */ GOTO 461
  IF ~~ THEN REPLY #36034 /* ~The future is too uncertain, and I have too much else that I must do. I cannot accept your pledge.~ */ GOTO 463
  IF ~~ THEN REPLY #36035 /* ~I am sorry, Anomen, but I do not love you.~ */ GOTO 465
  IF ~~ THEN REPLY #36036 /* ~Don't be ridiculous, Anomen! You must be out of your mind to talk like this!~ */ GOTO 468
END

IF ~~ THEN BEGIN 459 // from: 458.0
  SAY #36037 /* ~That you say this... pleases me more than I can express. Suddenly I have the desire to shout my love to the heavens themselves. But I shall refrain... for now, at least.~ */
  IF ~~ THEN GOTO 460
END

IF ~~ THEN BEGIN 460 // from: 459.0
  SAY #36038 /* ~Let us return to the others, then, and spend the night together... and when we awake, we shall continue on your quest.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 461 // from: 458.1
  SAY #36039 /* ~I had hoped that your affection would rival mine, but it would be too much. I am glad to remain... and I will bear up under the possibility that you may grow to love me yet.~ */
  IF ~~ THEN GOTO 462
END

IF ~~ THEN BEGIN 462 // from: 461.0
  SAY #36040 /* ~I will prove myself worthy to you, my love. Let us... let us return to the others so that we may continue on your quest tomorrow.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 463 // from: 458.2
  SAY #36041 /* ~Aye, you speak the truth of it. This knight shall remain at your side regardless, because he loves you yet... I shall protect you regardless of your desire.~ */
  IF ~~ THEN GOTO 464
END

IF ~~ THEN BEGIN 464 // from: 463.0
  SAY #36042 /* ~And I shall bear the hope that, one day, you shall change your mind. Let us return to the others, then, and rest as we should. Tomorrow, we can continue the journey anew.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 465 // from: 458.3
  SAY #36043 /* ~Ahhhh, to hear the words from your lips burns my heart!~ */
  IF ~~ THEN GOTO 466
END

IF ~~ THEN BEGIN 466 // from: 465.0
  SAY #36044 /* ~But you are a merciful lady, 'tis true. Better to tell me now and be quick with it. I shall tell you only once more then, and I shall be silent afterwards... I love you.~ */
  IF ~~ THEN GOTO 467
END

IF ~~ THEN BEGIN 467 // from: 466.0
  SAY #36045 /* ~And now I shall bother you no more. Let us... let us return to the others so that we might get our rest.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 468 // from: 458.4
  SAY #36046 /* ~I... I am out of my mind. I am out of my mind with love and with passion. You occupy it completely, and to hear you scorn me so hurts... hurts me more than I can bear.~ */
  IF ~~ THEN GOTO 469
END

IF ~~ THEN BEGIN 469 // from: 468.0
  SAY #36047 /* ~That you have led me this far saddens me... I trusted you, my lady. I trusted you, and I gave you my heart, and you have abused it. Was I... was I so unworthy?~ */
  IF ~~ THEN GOTO 470
END

IF ~~ THEN BEGIN 470 // from: 469.0
  SAY #36048 /* ~But you have spoken your will, and I shall not disregard it. But... nor can I stay. I shall say this only once more, then, and then I shall be on my way... I love you.~ */
  IF ~~ THEN GOTO 471
END

IF ~~ THEN BEGIN 471 // from: 470.0
  SAY #36049 /* ~And now I shall bother you no more. I... I am sorry, my love, that... that this did not work out between us. Fare you well...~ */
  IF ~~ THEN DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)
LeaveParty()
RestParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #25 ~  GlobalTimerExpired("SpawnTerl","GLOBAL")
Global("AnomenCor","GLOBAL",0)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 472 // from:
  SAY #36050 /* ~Wait, now, who approaches here?~ [ANOMEN92] */
  IF ~~ THEN DO ~SetGlobal("RomancePartFour","GLOBAL",1)
~ EXTERN ~TERL~ 3
END

IF ~~ THEN BEGIN 473 // from:
  SAY #36052 /* ~Well, you have found me now, messenger. Out with your news.~ */
  IF ~~ THEN EXTERN ~TERL~ 4
END

IF ~~ THEN BEGIN 474 // from:
  SAY #36054 /* ~The drunken bastard sends you to track me down simply to deliver a letter? It must be dark news, then. Hand it over, boy.~ */
  IF ~~ THEN EXTERN ~TERL~ 5
END

IF ~~ THEN BEGIN 475 // from:
  SAY #36056 /* ~Yes, yes, as you wish.~ */
  IF ~~ THEN DO ~ActionOverride("Terl",EscapeArea())
~ GOTO 476
END

IF ~~ THEN BEGIN 476 // from: 475.0
  SAY #36057 /* ~Now, as for this letter...~ */
  IF ~~ THEN GOTO 477
END

IF ~~ THEN BEGIN 477 // from: 476.0
  SAY #36058 /* ~...~ */
  IF ~~ THEN GOTO 478
END

IF ~~ THEN BEGIN 478 // from: 477.0
  SAY #36059 /* ~...no... no, Helm's mercy, no!~ */
  IF ~~ THEN REPLY #36060 /* ~What is it, Anomen? What's wrong?~ */ GOTO 479
END

IF ~~ THEN BEGIN 479 // from: 478.0
  SAY #36061 /* ~My... my father writes, here: "...the authorities have found Moira's murderers... a pair of disgruntled workers who were once under my employ..."~ */
  IF ~~ THEN GOTO 480
END

IF ~~ THEN BEGIN 480 // from: 479.0
  SAY #36062 /* ~"...not finding anything of worth, they demanded valuables from your sister and killed her when she could produce nothing. The men have been caught and confessed all..."~ */
  IF ~~ THEN GOTO 481
END

IF ~~ THEN BEGIN 481 // from: 480.0
  SAY #36063 /* ~"...I hear that you have failed the Order, so this should come as no burden to you. Your assistance with Saerk has restored my business regardless, so I suppose I should thank you..."~ */
  IF ~~ THEN GOTO 482
END

IF ~~ THEN BEGIN 482 // from: 481.0
  SAY #36064 /* ~"...but, my fortunes restored, I cannot afford to have a scandalous son hanging about. A murderer and a failure... so I have declared that you are no longer my son..."~ */
  IF ~~ THEN GOTO 483
END

IF ~~ THEN BEGIN 483 // from: 482.0
  SAY #36065 /* ~"...it is not that I am ungrateful, but it just will not do to have myself associated with such a pathetic personage. Bad for business, you see. Regards... Lord Cor Delryn..."~ */
  IF ~~ THEN GOTO 484
END

IF ~~ THEN BEGIN 484 // from: 483.0
  SAY #36066 /* ~I... I lost everything I worked towards to perform my duty for my family... at his insistence... and he disowns me! He disowns me!~ */
  IF ~~ THEN REPLY #36067 /* ~That's terrible! I feel so awful for you!~ */ GOTO 485
  IF ~~ THEN REPLY #36068 /* ~Forget him, Anomen. He's not worth your anger.~ */ GOTO 486
  IF ~~ THEN REPLY #36069 /* ~You must go and take vengeance on him immediately!~ */ GOTO 487
END

IF ~~ THEN BEGIN 485 // from: 484.0
  SAY #36070 /* ~You... feel awful...~ */
  IF ~~ THEN GOTO 488
END

IF ~~ THEN BEGIN 486 // from: 484.1
  SAY #36071 /* ~Not... not worth my anger...~ */
  IF ~~ THEN GOTO 488
END

IF ~~ THEN BEGIN 487 // from: 484.2
  SAY #36072 /* ~...vengeance...~ */
  IF ~~ THEN GOTO 488
END

IF ~~ THEN BEGIN 488 // from: 485.0 486.0 487.0
  SAY #36073 /* ~NO! I am not about to listen to you! Ahhh, foulsome wench! I... I have murdered an innocent man and his daughter! I lost the Order! And ALL OF IT AT YOUR URGING!~ */
  IF ~~ THEN GOTO 489
END

IF ~~ THEN BEGIN 489 // from: 488.0
  SAY #36074 /* ~You are the one that has pushed me down this path! I... I cannot believe I have done all of this! For you! For my father!~ */
  IF ~~ THEN REPLY #36075 /* ~You blame me?! Why are you doing this?!~ */ GOTO 490
  IF ~~ THEN REPLY #36076 /* ~Anomen, I did not mean for this to happen!~ */ GOTO 493
  IF ~~ THEN REPLY #36077 /* ~Do not blame me for what you have done, Anomen! I did not push you into this!~ */ GOTO 494
  IF ~~ THEN REPLY #36078 /* ~Do not turn your anger on me, Anomen, or you'll regret it!~ */ GOTO 495
END

IF ~~ THEN BEGIN 490 // from: 489.0
  SAY #36079 /* ~I... I am doing what I must, <CHARNAME>. I love you... and I have lost everything. You... you did what you thought right... I forgive you, my love. But... but my father...~ */
  IF ~~ THEN GOTO 491
END

IF ~~ THEN BEGIN 491 // from: 490.0 493.0 494.0 495.0
  SAY #36080 /* ~...my father and I have a reckoning that will not be stopped. Him I do not forgive, nor will I ever. I am sorry, <CHARNAME>, but I must go to Athkatla now...~ */
  IF ~~ THEN GOTO 492
END

IF ~~ THEN BEGIN 492 // from: 491.0
  SAY #36081 /* ~...I must go and atone for what I have done. And my father will atone with me. Fare... fare you well...~ */
  IF ~~ THEN DO ~SetGlobalTimer("AnomenCorTimer","GLOBAL",FOUR_DAYS)
SetGlobal("AnomenCor","GLOBAL",1)
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
LeaveParty()
EscapeAreaMove("AR1001",674,226,SWW)
~ EXIT
END

IF ~~ THEN BEGIN 493 // from: 489.1
  SAY #36082 /* ~Aye, but it is happening anyway. As it must, for I have lost everything. You... you I forgive, for you meant well. But my father...~ */
  IF ~~ THEN GOTO 491
END

IF ~~ THEN BEGIN 494 // from: 489.2
  SAY #36083 /* ~Aye... aye, you are right in that. You meant well and are not responsible for my heart. I cannot blame you, my love. But... my father...~ */
  IF ~~ THEN GOTO 491
END

IF ~~ THEN BEGIN 495 // from: 489.3
  SAY #36084 /* ~Aye... you do not deserve my anger. What you did... you meant well by me, at least. I cannot blame you, my love. But... my father...~ */
  IF ~~ THEN GOTO 491
END

IF WEIGHT #26 ~  Global("AnomenMatch","GLOBAL",1)
Global("AnomenCor","GLOBAL",2)
Global("AnomenIsNotKnight","GLOBAL",1)
Global("ShesHere","LOCALS",0)
~ THEN BEGIN 496 // from:
  SAY #36085 /* ~This is the end, Father. Your thoughtless cruelty destroyed Mother, it destroyed Moira, and it destroyed me! I shall atone for my evil acts, and so shall you!~ [ANOMEN93] */
  IF ~~ THEN DO ~SetGlobal("ShesHere","LOCALS",1)
~ EXTERN ~COR~ 37
END

IF ~~ THEN BEGIN 497 // from:
  SAY #36087 /* ~You'll atone, Father, whether you like it or not. I shall kill you... we shall die together and end this madness as it should be ended!~ */
  IF ~~ THEN EXTERN ~COR~ 38
END

IF ~~ THEN BEGIN 498 // from:
  SAY #36089 /* ~It is no act. Prepare yourself, Father, for I... what?! <CHARNAME>? What are you doing here?!~ */
  IF ~~ THEN REPLY #36090 /* ~I came to stop you, Anomen. You cannot kill your father.~ */ GOTO 499
  IF ~~ THEN REPLY #36091 /* ~I came to see what you intended to do.~ */ GOTO 500
  IF ~~ THEN REPLY #36092 /* ~I came to help you.~ */ GOTO 501
END

IF ~~ THEN BEGIN 499 // from: 498.0 500.0
  SAY #36093 /* ~Why not, my love?! Tell me why he should not die!~ */
  IF ~~ THEN REPLY #36094 /* ~He is not responsible for what happened to you, Anomen. And you know it.~ */ GOTO 503
  IF ~~ THEN REPLY #36095 /* ~This will take you further down the path toward evil, Anomen... do not do it.~ */ GOTO 506
  IF ~~ THEN REPLY #36096 /* ~It's time for all this hate to end, Anomen... and you have to be the one to stop it!~ */ GOTO 507
  IF ~~ THEN REPLY #36097 /* ~Because I love you, and I don't want you to do this to yourself!~ */ GOTO 508
END

IF ~~ THEN BEGIN 500 // from: 498.1
  SAY #36098 /* ~You have seen, then. And you know. Do you intend to stop me?~ */
  IF ~~ THEN REPLY #36099 /* ~Yes, I do. You must not do this.~ */ GOTO 499
  IF ~~ THEN REPLY #36100 /* ~No, do as you will.~ */ GOTO 502
  IF ~~ THEN REPLY #36101 /* ~Actually, I intend to help you.~ */ GOTO 501
END

IF ~~ THEN BEGIN 501 // from: 498.2 500.2
  SAY #36102 /* ~I intend to do this myself. I do not want you to dirty your hands, my love... but I will not stop whatever you intend. As I said before, then, Father... prepare yourself!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF ~~ THEN BEGIN 502 // from: 500.1
  SAY #36103 /* ~Very well, then. I... I had no wish for you to see this, but it matters not. I am atoning for what I have done... and Father... as I said before... prepare yourself!~ */
  IF ~~ THEN DO ~SetGlobal("AttackedCor","GLOBAL",1)
SetGlobal("AnomenFinalFight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 503 // from: 499.0
  SAY #36104 /* ~Aye... aye, you speak the right of it. Father is not responsible solely for what I have done... it has always been I...~ */
  IF ~~ THEN GOTO 504
END

IF ~~ THEN BEGIN 504 // from: 503.0 506.0
  SAY #36105 /* ~There is an evil in my heart. I have always known this, and I spoke of it to you. Hate and anger, twisted and black... and I... I cannot control it. But... nor can I live with it...~ */
  IF ~~ THEN GOTO 505
END

IF ~~ THEN BEGIN 505 // from: 504.0
  SAY #36106 /* ~What can I do, <CHARNAME>? How am I supposed to go on with what I have done, with this in my heart? How will I know it will not overcome me one day?!~ */
  IF ~~ THEN REPLY #36107 /* ~Because I love you, and I will be there with you.~ */ GOTO 509
  IF ~~ THEN REPLY #36108 /* ~Because you will be stronger, then... because we will be together.~ */ GOTO 514
  IF ~~ THEN REPLY #36109 /* ~I cannot speak for you, Anomen. It is your struggle.~ */ GOTO 515
END

IF ~~ THEN BEGIN 506 // from: 499.1
  SAY #36110 /* ~Aye. Aye, you speak the right of it. I do not wish to go down this path, no matter what my father has done to me. But... I may have no choice, my love.~ */
  IF ~~ THEN GOTO 504
END

IF ~~ THEN BEGIN 507 // from: 499.2
  SAY #36111 /* ~I... I cannot, my love. My heart overflows with rage, and it always has. I cannot live with this... and there is only one way to quench it, one way to atone. I am sorry...~ */
  IF ~~ THEN DO ~SetGlobal("AttackedCor","GLOBAL",1)
SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF ~~ THEN BEGIN 508 // from: 499.3
  SAY #36112 /* ~Aye... I love you, too. But it is already done. There is a hate in my heart and only one way to quench it, to atone for what I have done. I... I am sorry, my love...~ */
  IF ~~ THEN DO ~SetGlobal("AttackedCor","GLOBAL",1)
SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF ~~ THEN BEGIN 509 // from: 505.0 514.0
  SAY #36113 /* ~Then... then that is enough for me. I will live on the hope that your love... will one day quench my hate. I thank you, <CHARNAME>, for... for stopping me.~ */
  IF ~~ THEN EXTERN ~COR~ 39
END

IF ~~ THEN BEGIN 510 // from:
  SAY #36115 /* ~I could have been more, Father, had you cared. I... I always loved you. And I still do.~ */
  IF ~~ THEN EXTERN ~COR~ 40
END

IF ~~ THEN BEGIN 511 // from:
  SAY #36117 /* ~Aye. And still I do. We are so much alike, you and I. More than you will ever know. We... could have been so much more.~ */
  IF ~~ THEN GOTO 512
END

IF ~~ THEN BEGIN 512 // from: 511.0
  SAY #36118 /* ~Go, then. Go and tend to your petty schemes; I'll have no more of it. Perhaps one day, if you find some shred of enlightenment... perhaps, then, we'll speak again.~ */
  IF ~~ THEN EXTERN ~COR~ 41
END

IF ~~ THEN BEGIN 513 // from:
  SAY #36120 /* ~I am sorry, my love, for all of this disturbance. You have a quest to attend to... and I intend to be there to assist you. Now... and forevermore...~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 514 // from: 505.1
  SAY #36124 /* ~Together. Together, yes... but do you love me, <CHARNAME>? Am I only your companion, or will I have your strength to draw on?~ */
  IF ~~ THEN REPLY #36125 /* ~I do love you, Anomen.~ */ GOTO 509
  IF ~~ THEN REPLY #36126 /* ~No... I do not love you in that way.~ */ GOTO 515
END

IF ~~ THEN BEGIN 515 // from: 505.2 514.1
  SAY #36127 /* ~Then what is done is done. I have always loved you, <CHARNAME>, but it ends here. I... I am sorry...~ */
  IF ~~ THEN DO ~SetGlobal("AttackedCor","GLOBAL",1)
SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF WEIGHT #27 ~  Global("AnomenMatch","GLOBAL",1)
Global("AnomenCor","GLOBAL",3)
Global("AnomenIsNotKnight","GLOBAL",1)
~ THEN BEGIN 516 // from:
  SAY #36129 /* ~It is done. My father is dead.~ [ANOMEN94] */
  IF ~~ THEN GOTO 517
END

IF ~~ THEN BEGIN 517 // from: 516.0
  SAY #36131 /* ~<CHARNAME>. I... I do love you, as I have said so many times. It is true. But... it is not enough. Not enough to assuage my dark soul.~ */
  IF ~~ THEN GOTO 518
END

IF ~~ THEN BEGIN 518 // from: 517.0
  SAY #36132 /* ~I cannot stay here, after what I have done. And I cannot stay with you. I... must go elsewhere. I am sorry... truly sorry.~ */
  IF ~~ THEN GOTO 519
END

IF ~~ THEN BEGIN 519 // from: 518.0
  SAY #36133 /* ~Fare you well, my love.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
SetGlobal("AnomenRomanceActive","GLOBAL",3)
EscapeArea()
~ EXIT
END

IF WEIGHT #28 ~  Global("AnomenMatch","GLOBAL",1)
Global("AnomenIsKnight","GLOBAL",1)
Global("AnomenSaerk","GLOBAL",0)
GlobalTimerExpired("SpawnTerl","GLOBAL")
~ THEN BEGIN 520 // from:
  SAY #36339 /* ~Wait—one approaches, and his appearance seems... familiar to me...~ [ANOMEN95] */
  IF ~~ THEN DO ~SetGlobal("RomancePartFour","GLOBAL",1)
~ EXTERN ~TERL~ 6
END

IF ~~ THEN BEGIN 521 // from:
  SAY #36341 /* ~Ah, yes... you are the messenger who brought me tidings of my sister. 'Tis not more grim news you bear, is it?~ */
  IF ~~ THEN EXTERN ~TERL~ 7
END

IF ~~ THEN BEGIN 522 // from:
  SAY #36343 /* ~A letter? You came all this way to deliver me a letter?~ */
  IF ~~ THEN EXTERN ~TERL~ 8
END

IF ~~ THEN BEGIN 523 // from:
  SAY #36345 /* ~Very well... give me your missive then, and be gone with my thanks.~ */
  IF ~~ THEN DO ~ActionOverride("Terl",EscapeArea())
~ GOTO 524
END

IF ~~ THEN BEGIN 524 // from: 523.0
  SAY #36346 /* ~Now, as for this letter...~ */
  IF ~~ THEN GOTO 525
END

IF ~~ THEN BEGIN 525 // from: 524.0
  SAY #36347 /* ~...~ */
  IF ~~ THEN GOTO 526
END

IF ~~ THEN BEGIN 526 // from: 525.0
  SAY #36348 /* ~...no... no, Helm's mercy, no!~ */
  IF ~~ THEN REPLY #36349 /* ~What is it, Anomen? What's wrong?~ */ GOTO 527
END

IF ~~ THEN BEGIN 527 // from: 526.0
  SAY #36350 /* ~The... the magistrate... she writes: "...it is my regret to inform you that your father, Lord Cor, was killed in an attempt to take vengeance on the merchant, Saerk, on his own..."~ */
  IF ~~ THEN GOTO 528
END

IF ~~ THEN BEGIN 528 // from: 527.0
  SAY #36352 /* ~"...your father was reacting to recent evidence uncovered proving that Saerk Farrahd was indeed responsible for the hiring of the men that killed your sister, Moira..."~ */
  IF ~~ THEN GOTO 529
END

IF ~~ THEN BEGIN 529 // from: 528.0
  SAY #36353 /* ~"...As a member of the Most Noble Order of the Radiant Heart, I trust that you will not take vengeance into your own hands. The law will deal with Saerk Farrahd..."~ */
  IF ~~ THEN GOTO 530
END

IF ~~ THEN BEGIN 530 // from: 529.0
  SAY #36354 /* ~"...I grieve for the loss of your family and will do everything in my power to see that justice is done. I hope this letter finds you before rumor does. Sincerely, Bylanna Ianulin."~ */
  IF ~~ THEN GOTO 531
END

IF ~~ THEN BEGIN 531 // from: 530.0
  SAY #36355 /* ~That... that merchant was responsible for Moira's death after all... and Father... he took it upon himself to take vengeance. And... he is dead... all because of Saerk...~ */
  IF ~~ THEN REPLY #36356 /* ~That's terrible, Anomen. I feel sorry for you.~ */ GOTO 532
  IF ~~ THEN REPLY #36357 /* ~You should forget about Saerk, Anomen. Let the law deal with him.~ */ GOTO 533
  IF ~~ THEN REPLY #36358 /* ~You must go and take vengeance on Saerk, Anomen! Justice must be done!~ */ GOTO 534
END

IF ~~ THEN BEGIN 532 // from: 531.0
  SAY #36359 /* ~...you... you feel sorry...~ */
  IF ~~ THEN GOTO 535
END

IF ~~ THEN BEGIN 533 // from: 531.1
  SAY #36360 /* ~...forget... about Saerk...~ */
  IF ~~ THEN GOTO 535
END

IF ~~ THEN BEGIN 534 // from: 531.2
  SAY #36361 /* ~...justice... be done...~ */
  IF ~~ THEN GOTO 535
END

IF ~~ THEN BEGIN 535 // from: 532.0 533.0 534.0
  SAY #36362 /* ~...nay! I speak of Saerk's involvement in this disaster, and yet I forget about yours! It was you who pushed me not to avenge my sister when I had the chance!~ */
  IF ~~ THEN GOTO 536
END

IF ~~ THEN BEGIN 536 // from: 535.0
  SAY #36363 /* ~I abandoned my family when they needed me, and now they are destroyed! Destroyed completely! At the hands of an evil man who wished nothing other than to ruin my father!~ */
  IF ~~ THEN GOTO 537
END

IF ~~ THEN BEGIN 537 // from: 536.0
  SAY #36364 /* ~I TOLD you that Saerk was responsible, <CHARNAME>! And... and you had me turn it over to the law! The law! Saerk has so much gold that the law will never touch him!~ */
  IF ~~ THEN GOTO 538
END

IF ~~ THEN BEGIN 538 // from: 537.0
  SAY #36365 /* ~Aaaah, I cannot believe I have done this! For the Order, for you! I turned my back on my family, on my duty... and look what has happened!~ */
  IF ~~ THEN REPLY #36366 /* ~You're blaming me? Why are you doing this?!~ */ GOTO 539
  IF ~~ THEN REPLY #36367 /* ~I never meant for this to happen, Anomen!~ */ GOTO 543
  IF ~~ THEN REPLY #36368 /* ~Do not try to blame me, Anomen. You are responsible for your own actions!~ */ GOTO 544
  IF ~~ THEN REPLY #36369 /* ~Do not attempt to blame me, or you'll regret it!~ */ GOTO 545
END

IF ~~ THEN BEGIN 539 // from: 538.0
  SAY #36370 /* ~I... I am doing what I must. Of all the vows I spoke, none of them can compare to the twisting in my heart now. My father... dead... doing what I should have done...~ */
  IF ~~ THEN GOTO 540
END

IF ~~ THEN BEGIN 540 // from: 539.0 543.0 544.0 545.0
  SAY #36371 /* ~You... you I can forgive, at least, my love. What you did... you meant well by me. But Saerk... Saerk I cannot forgive. The law will not provide justice on one as rich as he.~ */
  IF ~~ THEN GOTO 541
END

IF ~~ THEN BEGIN 541 // from: 540.0
  SAY #36372 /* ~We have a confrontation that is inevitable, he and I. I shirked my duty once, and I will not do it again. I... I must leave you, <CHARNAME>, and do what I should have long ago.~ */
  IF ~~ THEN GOTO 542
END

IF ~~ THEN BEGIN 542 // from: 541.0
  SAY #36373 /* ~The Order and everything else be damned, Saerk will die when I find him. Fare... fare you well then, my love. I... I am sorry to do this to you...~ */
  IF ~~ THEN DO ~SetGlobalTimer("AnomenSaerkTimer","GLOBAL",FOUR_DAYS)
SetGlobal("AnomenSaerk","GLOBAL",1)
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
LeaveParty()
EscapeAreaMove("AR0505",1123,866,SWW)
~ EXIT
END

IF ~~ THEN BEGIN 543 // from: 538.1
  SAY #36374 /* ~Aye, but it is happening anyway. I spoke vows to the Order, but they mean nothing now to the twisting of my heart. My drunken father... dead for doing what was my duty...~ */
  IF ~~ THEN GOTO 540
END

IF ~~ THEN BEGIN 544 // from: 538.2
  SAY #36375 /* ~Aye. Aye, you speak the right of it. 'Twas my own decision, and it was wrong. Now I must seek to make it right. My father is dead because I failed my duty.~ */
  IF ~~ THEN GOTO 540
END

IF ~~ THEN BEGIN 545 // from: 538.3
  SAY #36376 /* ~I regret much, and now I must act on it no matter my vows. My father is dead because I did not do my duty... dead because of an evil man's desire for wealth.~ */
  IF ~~ THEN GOTO 540
END

IF WEIGHT #29 ~  Global("AnomenMatch","GLOBAL",1)
Global("AnomenIsKnight","GLOBAL",1)
Global("AnomenSaerk","GLOBAL",2)
Global("RomancePartFour","GLOBAL",1)
Global("ShesHere","LOCALS",0)
~ THEN BEGIN 546 // from:
  SAY #36378 /* ~Saerk! It is I, Anomen Delryn, son of Lord Cor and brother of Moira! You will pay for your crimes against my family!~ [ANOMEN96] */
  IF ~~ THEN DO ~SetGlobal("ShesHere","LOCALS",1)
~ EXTERN ~SAERK~ 8
END

IF ~~ THEN BEGIN 547 // from:
  SAY #36387 /* ~I am no miserable drunk, fool. Nor am I an innocent girl. By all that is holy, you shall pay for what you have done with your life!~ */
  IF ~~ THEN EXTERN ~SAERK~ 10
END

IF ~~ THEN BEGIN 548 // from:
  SAY #36394 /* ~Speak not of my father! And I will not sit idly by and watch as you bribe and cajole your way into... into... what? <CHARNAME>?! What are you doing here?!~ */
  IF ~~ THEN REPLY #36397 /* ~I came to stop you from doing this.~ */ GOTO 549
  IF ~~ THEN REPLY #36398 /* ~I came to see what you intended to do.~ */ GOTO 550
  IF ~~ THEN REPLY #36399 /* ~I came to help you.~ */ GOTO 551
END

IF ~~ THEN BEGIN 549 // from: 548.0 550.0
  SAY #36400 /* ~Why, my love?! Tell me why this man should not die for what he has done?!~ */
  IF ~~ THEN REPLY #36401 /* ~Because this is not about what he has done, Anomen, nor about whether or not the law will touch him, and you know it!~ */ GOTO 553
  IF ~~ THEN REPLY #36402 /* ~Because this is evil... this will take you down a path that will destroy you forever!~ */ GOTO 557
  IF ~~ THEN REPLY #36403 /* ~Because it is time for all this hate to end. You will end up like your father otherwise, unless you are the one to stop it!~ */ GOTO 558
  IF ~~ THEN REPLY #36404 /* ~Because I love you, and I don't want you to do this to yourself!~ */ GOTO 559
END

IF ~~ THEN BEGIN 550 // from: 548.1
  SAY #36405 /* ~You have seen then, and now you know. Do you intend to stop me, then?~ */
  IF ~~ THEN REPLY #36406 /* ~Yes, I do. You cannot do this.~ */ GOTO 549
  IF ~~ THEN REPLY #36407 /* ~No, do as you will.~ */ GOTO 552
  IF ~~ THEN REPLY #36408 /* ~Actually, I intend to help you.~ */ GOTO 551
END

IF ~~ THEN BEGIN 551 // from: 548.2 550.2
  SAY #36409 /* ~I... I had intended to do this myself. There is no need for both of us to perform a necessary evil, my love. But I... I will not stop whatever you intend.~ */
  IF ~~ THEN GOTO 552
END

IF ~~ THEN BEGIN 552 // from: 550.1 551.0 567.0
  SAY #36410 /* ~Put up your sword then, Saerk! It grieves me that it has come to this, but it is my own fault that this did not occur sooner! For Moira... and my father!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF ~~ THEN BEGIN 553 // from: 549.0
  SAY #36411 /* ~Aye... aye, you speak the right of it, my love. It... it is the guilt that crushes me beneath its weight. That I walked away from my duty and my abominable father took it up!~ */
  IF ~~ THEN GOTO 554
END

IF ~~ THEN BEGIN 554 // from: 553.0 558.0
  SAY #36412 /* ~There is an evil in my heart. I have always known this, and I spoke of it to you. Hate and anger, twisted and black... and I... I cannot control it.~ */
  IF ~~ THEN GOTO 555
END

IF ~~ THEN BEGIN 555 // from: 554.0
  SAY #36413 /* ~My heart tells me to kill this demon... and my guilt will be assuaged. I... I cannot live like this, <CHARNAME>... At any moment, all I believe in I could betray...~ */
  IF ~~ THEN GOTO 556
END

IF ~~ THEN BEGIN 556 // from: 555.0
  SAY #36414 /* ~What can I do, <CHARNAME>? How am I supposed to go on with this in my heart? How will I know it will not overcome me one day?!~ */
  IF ~~ THEN REPLY #36415 /* ~Because I love you, Anomen, and I will be there with you.~ */ GOTO 560
  IF ~~ THEN REPLY #36416 /* ~Because we will be together, Anomen, and you will be stronger.~ */ GOTO 566
  IF ~~ THEN REPLY #36417 /* ~I cannot answer that, Anomen. I do not know.~ */ GOTO 567
END

IF ~~ THEN BEGIN 557 // from: 549.1
  SAY #36418 /* ~Aye... 'tis an evil thing. I am sorry, but my heart calls out for nothing less. My family is destroyed, and I have lost everything. I will not be avenged until this demon is dead.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF ~~ THEN BEGIN 558 // from: 549.2
  SAY #36419 /* ~I... I would put an end to this hate, my love. If I could. It destroyed my father, and now it threatens to destroy me. But yet I do not know if I can...~ */
  IF ~~ THEN GOTO 554
END

IF ~~ THEN BEGIN 559 // from: 549.3
  SAY #36420 /* ~I love you too... but 'tis already done. My family is dead, and I am destroyed. I am sorry... but my black heart demands nothing less than this demon's death!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenFinalFight","GLOBAL",1)
SetDialogue("")
~ EXIT
END

IF ~~ THEN BEGIN 560 // from: 556.0 566.0
  SAY #36421 /* ~Then... then that is enough for me. I will live on the hope that your love... will one day quench my hate. I thank you, <CHARNAME>, for... for stopping me.~ */
  IF ~~ THEN EXTERN ~SAERK~ 11
END

IF ~~ THEN BEGIN 561 // from:
  SAY #36423 /* ~And I hope you derived some measure of satisfaction from my father's death, for I shall see to it personally that the law has its full measure with you, merchant.~ */
  IF ~~ THEN GOTO 562
END

IF ~~ THEN BEGIN 562 // from: 561.0
  SAY #36424 /* ~In the pursuit of coin, you not only ruined my father... but you killed an innocent girl. You have a daughter, do you not, Saerk?~ */
  IF ~~ THEN EXTERN ~SAERK~ 12
END

IF ~~ THEN BEGIN 563 // from:
  SAY #36426 /* ~I hope you will be able to look your daughter in the eye when you are in prison... and I hope you will think on what you have done ere you go to the gods for judgment.~ */
  IF ~~ THEN EXTERN ~SAERK~ 13
END

IF ~~ THEN BEGIN 564 // from:
  SAY #36428 /* ~There is nothing more that needs to be said. Go now, and count your precious coins until the garrison comes for you.~ */
  IF ~~ THEN DO ~ActionOverride("Saerk",EscapeArea())
~ GOTO 565
END

IF ~~ THEN BEGIN 565 // from: 564.0
  SAY #36429 /* ~I am sorry, my love, for all of this disturbance. You have a quest to attend to... and I intend to be there to assist you. Now... and forevermore...~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 566 // from: 556.1
  SAY #36430 /* ~Together. Together, yes... but do you love me, <CHARNAME>? Am I only your companion, or will I have your strength to draw on?~ */
  IF ~~ THEN REPLY #36431 /* ~I do love you, Anomen.~ */ GOTO 560
  IF ~~ THEN REPLY #36432 /* ~I'm sorry, Anomen, but I cannot say what isn't true.~ */ GOTO 567
END

IF ~~ THEN BEGIN 567 // from: 556.2 566.1
  SAY #36433 /* ~Then there is nothing more that needs to be said. I will follow the dictates of my heart, though it leads me into darkness. I... I am sorry, my love.~ */
  IF ~~ THEN GOTO 552
END

IF WEIGHT #30 ~  Global("AnomenMatch","GLOBAL",1)
Global("AnomenIsKnight","GLOBAL",1)
Dead("Saerk")
Global("AnomenSaerk","GLOBAL",3)
~ THEN BEGIN 568 // from:
  SAY #36434 /* ~It is done. The murderer of my father and my sister is dead.~ [ANOMEN97] */
  IF ~~ THEN GOTO 569
END

IF ~~ THEN BEGIN 569 // from: 568.0
  SAY #36437 /* ~<CHARNAME>... I do truly love you, as I have said so many times before. But it is not enough to assuage my dark heart.~ */
  IF ~~ THEN GOTO 570
END

IF ~~ THEN BEGIN 570 // from: 569.0
  SAY #36438 /* ~I... I have ruined myself in the Order. There is no place for me there anymore. I... I am too much my father's son.~ */
  IF ~~ THEN GOTO 571
END

IF ~~ THEN BEGIN 571 // from: 570.0
  SAY #36439 /* ~I must go away, <CHARNAME>. I must go somewhere into seclusion and see if I can live with this hate... try to... to quench it. But I cannot stay with you.~ */
  IF ~~ THEN GOTO 572
END

IF ~~ THEN BEGIN 572 // from: 571.0
  SAY #36440 /* ~I am sorry, my love. But there is no other way. Farewell...~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
SetGlobal("AnomenRomanceActive","GLOBAL",3)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 573 // from: 12.1
  SAY #37386 /* ~The life of a squire, though far better than the life I lived 'neath my father, is not a place where one garners respect, no matter how deserved they are of such.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 574 // from: 13.1
  SAY #37387 /* ~Take it to mean what you will. I merely say that the life of a squire, though far better than my life at home, is not a place where one gains respect, no matter how deserved.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 575 // from: 13.0 14.0 16.0
  SAY #37388 /* ~Aye, it is. I've worked all my life to become a knight. I've studied the holy books, and I've taken the foot-soldier training and combat courses offered by the paladins.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 576 // from: 17.0
  SAY #37389 /* ~In the position that I fill now, even with my training among the clergy, I am little more than a glorified squire. At best, they would make me a field commander during a war.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 577 // from: 17.1 19.0
  SAY #37390 /* ~It is not any one thing that pushed me into knighthood. My father's cruelty and the death of my mother gave me more than enough reason to leave home.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 578 // from: 27.0
  SAY #37391 /* ~You would have to meet my father to truly understand.~ */
  IF ~~ THEN GOTO 579
END

IF ~~ THEN BEGIN 579 // from: 578.0 580.0
  SAY #37392 /* ~Suffice it to say, he is a cruel and overbearing man. He is also a heavy drinker, and as a child, I'd lie awake, listening to him destroy his chambers in a drunken rage.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 580 // from: 27.1
  SAY #37394 /* ~You have met my father, <CHARNAME>... surely you have some inkling, from his manner alone if nothing else.~ */
  IF ~~ THEN GOTO 579
END

IF ~~ THEN BEGIN 581 // from:
  SAY #37395 /* ~En route, we were attacked by a wyvern. Overcome with fear, the battle plans that had been drilled into my compatriots fell apart as the first man was killed by the beast's claws.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 582 // from:
  SAY #37396 /* ~Shut up, dog! I've listened to your pompous lessons all my life, and it's gotten me nowhere. Self-righteous preacher!~ [ANOMEN58] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 583 // from:
  SAY #37397 /* ~Handsome? Viconia, I'm flattered. What drew me? What I do is not for whim, prank, or jape. It is not because of duty or allegiance.~ [ANOMEN45] */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 584 // from: 47.2
  SAY #37398 /* ~I disagree, <CHARNAME>. You're over there, I'm over here, and Viconia is most certainly interested in what I may have to offer her.~ */
  IF ~~ THEN GOTO 585
END

IF ~~ THEN BEGIN 585 // from: 584.0
  SAY #37399 /* ~And who would be foolish enough to cast blame? After all, we are all fully cognizant of this group dynamic, and are equally informed of who the true leader is here, <CHARNAME>.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 586 // from: 47.1 50.0
  SAY #37400 /* ~You needn't be so impudent, child. The woman is pleasing to the eye and doth stir the loins, and I was merely complimenting upon her comeliness.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 587 // from:
  SAY #98714 /* ~A compelling tale of sibling love, rivalry, and betrayal. You are a great warrior, Rasaad. A great man.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 13
END

IF ~~ THEN BEGIN 588 // from:
  SAY #98716 /* ~You are too modest! Your feats rival my own! Our stories are the stuff of legend! Bards will sing of our victories for years, decades, centuries to come!~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 14
END

IF ~~ THEN BEGIN 589 // from:
  SAY #98718 /* ~You're joking. Tell me you're joking. Your tale has all the elements of a classic epic. When word gets out, there's not a wench from here to Waterdeep that won't swoon at the mention of your name.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 15
END

IF ~~ THEN BEGIN 590 // from:
  SAY #98720 /* ~Failure? Where is the failure in your tale? Tell me that. Where?~ */
  IF ~~ THEN REPLY #98721 /* ~Leave Rasaad be, Anomen.~ */ GOTO 591
  IF ~~ THEN REPLY #98722 /* ~I think our monk friend has little interest in sharing his pain, Anomen.~ */ GOTO 593
  IF ~~ THEN REPLY #98723 /* ~Are you deaf, Anomen? Did you listen to a word the man just said to you?~ */ GOTO 594
END

IF ~~ THEN BEGIN 591 // from: 590.0
  SAY #98724 /* ~Leave him be? It's not as though I'm bothering him—I'm not bothering you, am I, Rasaad?~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 16
END

IF ~~ THEN BEGIN 592 // from:
  SAY #98726 /* ~Nonsense!~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 17
END

IF ~~ THEN BEGIN 593 // from: 590.1
  SAY #98728 /* ~Let him speak for himself, <CHARNAME>. What say you, Rasaad?~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 17
END

IF ~~ THEN BEGIN 594 // from: 590.2
  SAY #98729 /* ~I did, <CHARNAME>—'twas a truly impressive tale.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 17
END

IF ~~ THEN BEGIN 595 // from:
  SAY #99569 /* ~Righteousness would offend a villain like you, half-orc.~ */
  IF ~~ THEN EXTERN ~BDORN~ 14
END

IF ~~ THEN BEGIN 596 // from:
  SAY #99571 /* ~You call me hypocrite?~ */
  IF ~~ THEN EXTERN ~BDORN~ 15
END

IF ~~ THEN BEGIN 597 // from:
  SAY #99573 /* ~I walk with <CHARNAME>, not with you.~ */
  IF ~~ THEN EXTERN ~BDORN~ 16
END

IF ~~ THEN BEGIN 598 // from:
  SAY #99578 /* ~And so you will!~ */
  IF ~~ THEN EXTERN ~BDORN~ 17
END

IF ~~ THEN BEGIN 599 // from:
  SAY #99584 /* ~<CHARNAME>? You turn against me?~ */
  IF ~~ THEN EXTERN ~BDORN~ 19
END

IF ~~ THEN BEGIN 600 // from:
  SAY #99586 /* ~Thank you, <CHARNAME>. Your appreciation is, uh, appreciated.~ */
  IF ~~ THEN REPLY #99587 /* ~I speak only the truth, Anomen.~ */ EXTERN ~BDORN~ 20
  IF ~~ THEN REPLY #99588 /* ~Listen, you two—this is a team. We need to work together. Is that going to be a problem?~ */ EXTERN ~BDORN~ 21
  IF ~~ THEN REPLY #99589 /* ~Shut up, Anomen. The half-orc is right. You are nothing but a yoke around my neck, holding me back.~ */ GOTO 601
END

IF ~~ THEN BEGIN 601 // from: 600.2
  SAY #99593 /* ~What are you saying?~ */
  IF ~~ THEN REPLY #99594 /* ~Isn't it obvious? Begone. You've nothing to offer me.~ */ GOTO 602
  IF ~~ THEN REPLY #99595 /* ~I'm saying it's time you left... all your valuables behind you as you exit my life.~ */ GOTO 603
  IF ~~ THEN REPLY #99596 /* ~I'm saying your time with me is at an end—and so is your life.~ */ EXTERN ~BDORN~ 25
END

IF ~~ THEN BEGIN 602 // from: 601.0
  SAY #99597 /* ~As—as you wish.~ */
  IF ~~ THEN DO ~LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXTERN ~BDORN~ 23
END

IF ~~ THEN BEGIN 603 // from: 601.1
  SAY #99603 /* ~I'll leave if that's your wish, but I'll not be robbed in the process.~ */
  IF ~~ THEN REPLY #99604 /* ~So be it. Go.~ */ DO ~ActionOverride("anomen",LeaveParty())
ActionOverride("ANOMEN",SetLeavePartyDialogueFile())
ActionOverride("ANOMEN",ChangeAIScript("",DEFAULT))
ActionOverride("anomen",EscapeArea())
~ EXIT
  IF ~~ THEN REPLY #99605 /* ~Ohhh. Bad move, Anomen.~ */ EXTERN ~BDORN~ 25
  IF ~~ THEN REPLY #99606 /* ~Robbed or killed, the choice is yours.~ */ EXTERN ~BDORN~ 19
END

IF ~~ THEN BEGIN 604 // from:
  SAY #99609 /* ~I am neither fool nor weakling, as you'll find out—now!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_anomenfight","GLOBAL",1)
~ EXIT
END

IF WEIGHT #34 /* Triggers after states #: 614 even though they appear after this state */
~  IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_anomen","GLOBAL",0)
~ THEN BEGIN 605 // from:
  SAY #99098 /* ~Your dusky beauty is compelling, Hexxat.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_anomen","GLOBAL",1)
~ EXTERN ~BHEXXAT~ 40
END

IF ~~ THEN BEGIN 606 // from:
  SAY #99100 /* ~But it cannot hide the darkness within you.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 41
END

IF ~~ THEN BEGIN 607 // from:
  SAY #99102 /* ~You are a devil in disguise. I should slay you where you stand.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 42
END

IF ~~ THEN BEGIN 608 // from: 610.0 610.1 610.2
  SAY #99107 /* ~This cannot be allowed to continue, <CHARNAME>. The vixen must go, now—or I shall.~ */
  IF ~~ THEN REPLY #99108 /* ~Nice knowing you, Anomen.~ */ GOTO 611
  IF ~~ THEN REPLY #99109 /* ~I'm sorry, Hexxat. A team like this needs unity, and your very presence is at odds with it.~ */ EXTERN ~BHEXXAT~ 44
  IF ~~ THEN REPLY #99110 /* ~There's but one way to settle this: trial by combat.~ */ EXTERN ~BHEXXAT~ 43
END

IF ~~ THEN BEGIN 609 // from:
  SAY #99115 /* ~This monster is no friend of mine.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 45
END

IF ~~ THEN BEGIN 610 // from:
  SAY #99117 /* ~Perhaps— No! You'll not tempt me, witch!~ */
  IF ~~ THEN REPLY #99118 /* ~I'm pretty sure she just did.~ */ GOTO 608
  IF ~~ THEN REPLY #99119 /* ~Really? THIS is the temptation you choose not to succumb to? I don't get you, Anomen.~ */ GOTO 608
  IF ~~ THEN REPLY #99120 /* ~Your loss.~ */ GOTO 608
END

IF ~~ THEN BEGIN 611 // from: 608.0
  SAY #99124 /* ~You're making a mistake, <CHARNAME>.~ */
  IF ~~ THEN REPLY #99125 /* ~It won't be the first.~ */ GOTO 612
  IF ~~ THEN REPLY #99126 /* ~Time will tell.~ */ GOTO 612
  IF ~~ THEN REPLY #99127 /* ~The only mistake I've made is not sending you packing days ago. Begone.~ */ GOTO 612
END

IF ~~ THEN BEGIN 612 // from: 611.0 611.1 611.2
  SAY #99128 /* ~When you realize the error you've made, you know where to find me.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR0406",1522,1662,S)
~ EXIT
END

IF ~~ THEN BEGIN 613 // from:
  SAY #88706 /* ~I am curious about this myself. I believe honor demands you answer the question, my dear lady.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 101
END

IF WEIGHT #31 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("ANOMEN")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_anomen","GLOBAL",0)
~ THEN BEGIN 614 // from:
  SAY #88720 /* ~May I venture to guess, Neera, that you have never been courted by a proper knight?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_anomen","GLOBAL",1)
~ EXTERN ~BNEERA~ 106
END

IF ~~ THEN BEGIN 615 // from:
  SAY #88722 /* ~Feeling and tasting come later, dear lady.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 107
END

IF WEIGHT #36 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("ANOMEN")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_anomen","GLOBAL",1)
~ THEN BEGIN 616 // from:
  SAY #88724 /* ~Your eyes are as wild as your magic, my dear lady. I dare not gaze into their depths.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_anomen","GLOBAL",2)
~ EXTERN ~BNEERA~ 108
END

IF WEIGHT #40 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("ANOMEN")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_anomen","GLOBAL",2)
~ THEN BEGIN 617 // from:
  SAY #88726 /* ~A moment of your time, my dear lady. Excuse my dull and graceless talk, but—~ */
  IF ~~ THEN DO ~SetGlobal("OHN_anomen","GLOBAL",3)
~ EXTERN ~BNEERA~ 109
END

IF ~~ THEN BEGIN 618 // from:
  SAY #88728 /* ~I would ask a boon of you.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 110
END

IF ~~ THEN BEGIN 619 // from:
  SAY #88730 /* ~There! You have granted my boon without even knowing it. To hear my name upon your lips was all I desired.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 111
END

IF WEIGHT #43 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("ANOMEN")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_anomen","GLOBAL",3)
~ THEN BEGIN 620 // from:
  SAY #88732 /* ~My dear lady—~ */
  IF ~~ THEN DO ~SetGlobal("OHN_anomen","GLOBAL",4)
~ EXTERN ~BNEERA~ 112
END

IF ~~ THEN BEGIN 621 // from:
  SAY #88734 /* ~Then as your roebuck, I will chase you, Deer Lady, and make you pant in the soft grass.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 113
END

IF WEIGHT #45 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("ANOMEN")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
!Global("AnomenRomanceActive","GLOBAL",1)
!Global("AnomenRomanceActive","GLOBAL",2)
!Global("NeeraRomanceActive","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
Global("OHN_anomen","GLOBAL",4)
~ THEN BEGIN 622 // from:
  SAY #88736 /* ~My dear lady—~ */
  IF ~~ THEN DO ~SetGlobal("OHN_anomen","GLOBAL",5)
~ EXTERN ~BNEERA~ 114
END

IF ~~ THEN BEGIN 623 // from:
  SAY #88738 /* ~I have courted you a long while, and you have resisted my best efforts. Now I invoke the privilege of an earnest lover, the naturally yielding nature of woman, and the equally natural dauntlessness of man. How can I fail with such powers behind me? The time has come. Let me enjoy the sugar upon your lips.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 115
END

IF ~~ THEN BEGIN 624 // from:
  SAY #88740 /* ~Truly?~ */
  IF ~~ THEN EXTERN ~BNEERA~ 116
END

IF ~~ THEN BEGIN 625 // from:
  SAY #88743 /* ~What's this?!~ */
  IF ~~ THEN EXTERN ~BNEERA~ 118
END

IF ~~ THEN BEGIN 626 // from:
  SAY #88745 /* ~You—! But I—~ */
  IF ~~ THEN EXTERN ~BNEERA~ 119
END

IF ~~ THEN BEGIN 627 // from:
  SAY #88747 /* ~But this sack! It's—~ */
  IF ~~ THEN EXTERN ~BNEERA~ 120
END
