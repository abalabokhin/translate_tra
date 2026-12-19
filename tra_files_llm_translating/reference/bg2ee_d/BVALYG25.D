// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BVALYG25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BVALYG25~

IF ~~ THEN BEGIN 0 // from:
  SAY #68130 /* ~I doubt we have much in common to talk about, dwarf.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 6
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68134 /* ~You... were also forced by circumstance to spill the blood of your kin?~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68137 /* ~We have nothing in common, you vile murderer! When I spilled the blood of my mother, it was to cleanse the world of her evil necromancy, not for selfish personal gain!~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 8
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68141 /* ~I did what I had to do, Korgan. No more, no less. But you... you are an animal! You kill for pleasure. It is a sickness on your soul, and I want no part of it. Speak to me no more.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 9
END

IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("ExpBvalygar1","LOCALS",0)~ THEN BEGIN 4 // from:
  SAY #68155 /* ~Hm. You look as if you have something to say to me, Jan. *sigh* You might as well say it... the sooner we get this over with, the better.~ [VALY2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBvalygar1","LOCALS",1)~ EXTERN ~BJAN25~ 13
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68161 /* ~Back off, druid. I'm not in the mood for your insinuations today.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 16
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68182 /* ~There is nothing wrong with my tongue, gnome. I just choose not to tire it out with a constant stream of pointless stories.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68197 /* ~I have no idea what you expect me to say after such a ridiculous story.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 16
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68200 /* ~*groan* Excuse me, Jan I have to... uh, I need to... I just have to go far away from you now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68223 /* ~My thoughts are indeed dark ones, Anomen. And they are also mine alone.~ [VALY2508] */
  IF ~~ THEN EXTERN ~BANOME25~ 12
END

IF ~InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("ExpBvalygar2","LOCALS",0)~ THEN BEGIN 10 // from:
  SAY #68237 /* ~You know, Aerie... I should confess something to you. You didn't turn out at all like I expected you might.~ [VALY2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBvalygar2","LOCALS",1)~ EXTERN ~BAERIE25~ 31
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68242 /* ~I suppose it didn't come out quite like I meant it, did it? I'm sorry, Aerie... I only meant that all my warnings of your impending corruption by magic have been proven false. Fortunately.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 32
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68245 /* ~You shouldn't joke about such things, Aerie. Your heart is purer than I gave it credit for, and that gladdens me. But I've seen good, honest people turned to greed and hate by magic... it's a fate I wouldn't wish on anyone.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 33
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68247 /* ~That's good to hear. Let's hope it remains that way.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68267 /* ~How so, sir knight? Words cannot undo the past, and they cannot change the future. I prefer to let my actions speak for me.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 14
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68274 /* ~A noble cause, but I suggest you perform your duties elsewhere. I have learned to handle my suffering well enough on my own.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 17
END

IF ~Global("ExpBvalygar3","LOCALS",0)~ THEN BEGIN 16 // from:
  SAY #68307 /* ~Somethin's been troubling me... may I talk to you?~ [VALY2504] */
  IF ~~ THEN REPLY #68308 /* ~Certainly, Valygar. What's on your mind?~ */ DO ~SetGlobal("ExpBvalygar3","LOCALS",1)~ GOTO 18
  IF ~~ THEN REPLY #68309 /* ~If you must. Try to make it quick, though.~ */ DO ~SetGlobal("ExpBvalygar3","LOCALS",1)~ GOTO 18
  IF ~~ THEN REPLY #68311 /* ~I'm not really in the mood to talk right now.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.2
  SAY #68315 /* ~I understand completely. I will give you your privacy... Perhaps another time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.0 16.1
  SAY #68318 /* ~We tread a dangerous path together. You already have more power than most mortals ever dare dream of. I wonder if you are ready for it?~ */
  IF ~~ THEN REPLY #68322 /* ~I am well aware of the responsibilities that come with such power, Valygar.~ */ GOTO 20
  IF ~~ THEN REPLY #68326 /* ~My power now is but a fraction of what awaits once I achieve my ultimate destiny!~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #68329 /* ~It is as I feared. Power is already corrupting you. Beware, <CHARNAME>, lest it devour you whole.~ */
  IF ~~ THEN REPLY #68332 /* ~Save your warnings, Valygar. Soon, the very earth we walk on will shake beneath my might!~ */ GOTO 20
  IF ~~ THEN REPLY #68333 /* ~This power is my destiny, Valygar. If I do not embrace it, someone else will.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 18.0 19.0 19.1
  SAY #68334 /* ~Perhaps. I do not know what destiny awaits you, I have seen how power can destroy those who lust after it. ~ */
  IF ~~ THEN REPLY #68338 /* ~I do not lust after power, Valygar. It is thrust upon me.~ */ GOTO 21
  IF ~~ THEN REPLY #68339 /* ~The only thing my power will destroy is anyone foolish enough to get in my way!~ */ GOTO 21
  IF ~~ THEN REPLY #68341 /* ~Your warning has not fallen on deaf ears, Valygar. I will be careful.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1 20.2
  SAY #68337 /* ~Your words reveal much about your character, <CHARNAME>. I suspect that when the time comes, you will do what you must... as will I. I will trouble you no more about this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #68363 /* ~Why should that offend me, Keldorn?~ [VALY2512] */
  IF ~~ THEN EXTERN ~BKELDO25~ 23
END

IF ~~ THEN BEGIN 23 // from:
  SAY #68366 /* ~Keldorn, do not waste your breath trying to convert this heathen. I respect what you stand for, but I have no need of a god to serve... even one as worthy as Helm.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 24
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68368 /* ~I will take your words as a compliment, Keldorn... and not as a high-handed condemnation of my own beliefs. If you find comfort believing I unwittingly serve Helm, I shall not object.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 25
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68384 /* ~As am I, Keldorn. As am I.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68450 /* ~I suppose. I don't give it much thought.~ [VALY2509] */
  IF ~~ THEN EXTERN ~BCERND25~ 24
END

IF ~~ THEN BEGIN 27 // from:
  SAY #68454 /* ~Hmm.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 25
END

IF ~~ THEN BEGIN 28 // from:
  SAY #68457 /* ~Not especially. This was your chat.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 26
END

IF ~~ THEN BEGIN 29 // from:
  SAY #68461 /* ~Perhaps it requires more quiet contemplation.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 27
END

IF ~~ THEN BEGIN 30 // from:
  SAY #68678 /* ~You consider *this* acceptable casual conversation? Just walk up and ask someone if they killed their parents?~ [VALY2510] */
  IF ~~ THEN EXTERN ~BIMOEN25~ 56
END

IF ~~ THEN BEGIN 31 // from:
  SAY #68680 /* ~I couldn't care less what people have to say about me. People have talked about my family all my life.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 57
END

IF ~~ THEN BEGIN 32 // from:
  SAY #68683 /* ~For someone who supposedly has her soul tainted by the evil of a dead god, you remind me considerably of a chipmunk with a sugar high and a death wish.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 58
END

IF ~~ THEN BEGIN 33 // from:
  SAY #68688 /* ~I try my best.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
Global("ExpBvalygar4","LOCALS",0)~ THEN BEGIN 34 // from:
  SAY #68981 /* ~What's that in your gaze, Edwin? You have something to say?~ [VALY2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBvalygar4","LOCALS",1)~ EXTERN ~BEDWIN25~ 32
END

IF ~~ THEN BEGIN 35 // from:
  SAY #68985 /* ~I see. It is your assumption that since my family tree has had many mages, I should have been one as well. Well, I defy that logic each and every day.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 33
END

IF ~~ THEN BEGIN 36 // from:
  SAY #68993 /* ~I am no mage! You... you are mistaken in your observations.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 34
END

IF ~InParty("HaerDalis")
See("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
Global("ExpBvalygar6","LOCALS",0)~ THEN BEGIN 37 // from:
  SAY #69011 /* ~Haer'Dalis! Must you insist on plucking away at that blasted instrument?~ [VALY2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBvalygar6","LOCALS",1)~ EXTERN ~BHAERD25~ 56
END

IF ~~ THEN BEGIN 38 // from:
  SAY #69014 /* ~Every time you open your mouth, you strike a sour note with me, bard.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 57
END

IF ~~ THEN BEGIN 39 // from:
  SAY #69016 /* ~Cease your barking, bard, and leave me alone.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 58
END

IF ~~ THEN BEGIN 40 // from:
  SAY #69019 /* ~It took you long enough to grasp the root of my remarks.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 59
END

IF ~~ THEN BEGIN 41 // from:
  SAY #69021 /* ~I gotta admit, Mazzy, that being your squire has been far more pleasant than I thought it'd be. I assumed I was well versed in the fighting arts... but you've taught me a thing or two.~ [VALY2513] */
  IF ~~ THEN EXTERN ~BMAZZY25~ 28
END

IF ~~ THEN BEGIN 42 // from:
  SAY #69023 /* ~Certainly not. Vanity, more like. And you needn't be defensive with me. I've often wished I were shorter, after all.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 29
END

IF ~~ THEN BEGIN 43 // from:
  SAY #69025 /* ~It's true. Part of my profession involves the use of stealth in the wilderness, and I've felt like nothing more than a giant, clumsy lummox compared to some of the graceful halflings in my old unit.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 30
END

IF ~~ THEN BEGIN 44 // from:
  SAY #69029 /* ~Now you flatter me. I, ah... I hope you do know that I have developed an... attachment to <CHARNAME>, Mazzy. I... wouldn't want to hurt you, after all...~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 32
END

IF ~~ THEN BEGIN 45 // from:
  SAY #69030 /* ~Now you flatter me. Careful, or we'll make the others gag.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 31
END

IF ~~ THEN BEGIN 46 // from:
  SAY #69033 /* ~That means a lot to me, Mazzy. Let's get back to the others before they miss us, shall we?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from:
  SAY #69034 /* ~Thank you, Haer'Dalis. That is all I asked in the first place.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("ExpBvalygar5","LOCALS",0)~ THEN BEGIN 48 // from:
  SAY #69035 /* ~Mazzy? You and I are close friends, right? So, I, um... I hope you won't take this question the wrong way...~ [VALY2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBvalygar5","LOCALS",1)~ EXTERN ~BMAZZY25~ 33
END

IF ~~ THEN BEGIN 49 // from:
  SAY #69037 /* ~I've seen how you launch yourself into battle. Headlong, heedless of the danger to yourself, and putting all others before your own safety. It's commendable, Mazzy, of course, but...~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 34
END

IF ~~ THEN BEGIN 50 // from:
  SAY #69039 /* ~They are, they are. Heroic, even. But it strikes me sometimes that you are... overcompensating a little? That you are a little embarrassed, even... to be a halfling.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 35
END

IF ~~ THEN BEGIN 51 // from:
  SAY #69041 /* ~You know me, Mazzy. I don't say things idly. But if you say it is none of my business, I'll mention it no more.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 36
END

IF ~~ THEN BEGIN 52 // from:
  SAY #69044 /* ~And I just wanted to say that you are the most valiant knight I have ever known, human or otherwise. I think it's important that you know that.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 37
END

IF ~~ THEN BEGIN 53 // from:
  SAY #69046 /* ~I would be lying if I said I was not wary around you, Nalia. You have become far greater in the arcane arts than all but a handful of mages who have walked the realms.~ [VALY2514] */
  IF ~~ THEN EXTERN ~BNALIA25~ 29
END

IF ~~ THEN BEGIN 54 // from:
  SAY #69050 /* ~I have learned to accept that magic may be used for both good and evil, Nalia. But I have not forsaken my belief that such power can corrupt if a mage is not constantly on guard.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 30
END

IF ~~ THEN BEGIN 55 // from:
  SAY #69054 /* ~That is why I am wary. I must maintain a vigil against the corruption that you refuse to acknowledge as even possible.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 31
END

IF ~~ THEN BEGIN 56 // from:
  SAY #69056 /* ~We must both pray it never comes to that. I will leave you be, Nalia. But my eyes are ever watching.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from:
  SAY #69061 /* ~Nay, Sarevok... I'm not troubled by your presence. Should I be?~ [VALY2515] */
  IF ~~ THEN EXTERN ~BSAREV25~ 56
END

IF ~~ THEN BEGIN 58 // from:
  SAY #69082 /* ~I see you as a warrior, Sarevok. You may have a cruel and violent streak, but you are not alone in that fault. You do not use foul magic; you wield true steel as do I. We are brothers in arms, Sarevok.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 57
END

IF ~~ THEN BEGIN 59 // from:
  SAY #69216 /* ~I have little to say to anyone, usually, and that is by my design.~ [VALY2511] */
  IF ~~ THEN EXTERN ~BJAHEI25~ 24
END

IF ~~ THEN BEGIN 60 // from:
  SAY #69218 /* ~Yes, we share misconceptions and stereotypes. You know as well as I that our outlooks differ fundamentally.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 25
END

IF ~~ THEN BEGIN 61 // from:
  SAY #69220 /* ~I have seen communities destroyed because they did not fit the "balance" of a marsh or woodland.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 26
END

IF ~~ THEN BEGIN 62 // from:
  SAY #69222 /* ~"Encouraged" to relocate, but these are just different words for the same thing.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 27
END

IF ~~ THEN BEGIN 63 // from:
  SAY #69224 /* ~Someone thought it was. Responsible use was apparently not an option. I bear you no ill will, Jaheira, but druidic "big-picture balance" can spawn very intimate hardships.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 28
END

IF ~~ THEN BEGIN 64 // from:
  SAY #69226 /* ~As you see fit.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #69919 /* ~<CHARNAME>, you must be very proud. I was against having children of my own, given my family's cursed bloodline... but if you're willing to give it a try, maybe I should reconsider.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 161
END

IF ~~ THEN BEGIN 66 // from:
  SAY #88628 /* ~I have never liked the incantations of mages; their idle chatter is no better.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDORN25~ 70
END

IF ~~ THEN BEGIN 67 // from:
  SAY #101892 /* ~Practice.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 90
END

IF ~~ THEN BEGIN 68 // from:
  SAY #101894 /* ~No.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 91
END
