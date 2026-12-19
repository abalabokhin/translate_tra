// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SCDUR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SCDUR~

IF ~Global("ToldAboutDuergar","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #29144 /* ~Don't be bothering me, little one. I'm not in a pleasant mood this morn.~ */
  IF ~~ THEN EXIT
END

IF ~Global("ToldAboutDuergar","GLOBAL",1)
!Race(LastTalkedToBy,DWARF)
Global("TalkedToScdur","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #29145 /* ~What are you staring at? Ain't illegal to be a dwarf, last I heard. Take your eyes off of me and put them someplace safe.~ */
  IF ~Global("TalkedToScdur","GLOBAL",0)~ THEN REPLY #29151 /* ~Ahh, but you're not an ordinary dwarf, are you? Not by a long shot.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)
~ GOTO 2
  IF ~Global("TalkedToScdur","GLOBAL",0)~ THEN REPLY #29152 /* ~No need for hostilities. Jerlia sent me. I wish to discuss illithium.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #29153 /* ~Sorry to have disturbed you, though it seems you were disturbed already.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 20.2
  SAY #29154 /* ~I don't like your tone. If you've got something to say, best you say it now before you lose the ability!~ */
  IF ~~ THEN REPLY #29155 /* ~You heard me, duergar. You should listen to what I say. I need illithium.~ */ GOTO 10
  IF ~~ THEN REPLY #29156 /* ~No need to get angry, I meant no offense. Jerlia sent me. I need illithium.~ */ GOTO 5
  IF ~~ THEN REPLY #29157 /* ~I apologize completely. I'll be going now.~ */ GOTO 4
END

IF ~Global("ToldAboutDuergar","GLOBAL",1)
Race(LastTalkedToBy,DWARF)
Global("TalkedToScdur","GLOBAL",0)~ THEN BEGIN 3 // from:
  SAY #29160 /* ~Move along, "kin." I don't have anything to say to you, despite your height.~ */
  IF ~Global("TalkedToScdur","GLOBAL",0)~ THEN REPLY #29161 /* ~And I know why. You are no more my kin than the drow are.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)
~ GOTO 2
  IF ~Global("TalkedToScdur","GLOBAL",0)~ THEN REPLY #29162 /* ~No need for hostilities. Jerlia sent me. I wish to discuss illithium.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #29163 /* ~Sorry to have bothered you. I'll leave you well and truly alone.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.2 3.2
  SAY #29164 /* ~Your words are nothing. Keep them to yourself; they are all you will receive from me.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToScdur","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.1 3.1
  SAY #29165 /* ~She did, did she? I'll have to have a chat with the lass. I trust you paid her enough that there will be some for her to split with me. She will see that it is wise to do so.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29166 /* ~So you seek illithium, do you? I have none, and I won't be getting any anytime soon. Now that that is out of the way, goodbye.~ */
  IF ~Global("SculptorPlot","GLOBAL",1)
~ THEN REPLY #29167 /* ~Please. It is for the glory of Lathander that I speak with you.~ */ GOTO 8
  IF ~Global("SculptorPlot","GLOBAL",2)
~ THEN REPLY #29168 /* ~It is the glory of Helm that I serve. Please reconsider.~ */ GOTO 8
  IF ~Global("SculptorPlot","GLOBAL",3)
~ THEN REPLY #29169 /* ~I serve the fury of Talos. Reconsider, lest he punish us both in the end.~ */ GOTO 9
  IF ~~ THEN REPLY #29170 /* ~Wait. This could be very profitable for you. Won't you reconsider?~ */ GOTO 7
  IF ~~ THEN REPLY #29171 /* ~I think you'll stay and talk, duergar! You wouldn't want me shouting about you.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.3 8.0 9.0 10.0
  SAY #29176 /* ~It doesn't matter, fool. I don't HAVE any illithium. It's that simple. My source is inaccessible, and you aren't getting any. Get angry if you wish, but it won't help.~ */
  IF ~~ THEN REPLY #29180 /* ~You sound like this was not a planned shortage. What is the problem?~ */ GOTO 11
  IF ~~ THEN REPLY #29181 /* ~Can't handle your own supply, huh? I guess you're just unreliable.~ */ GOTO 13
  IF ~~ THEN REPLY #29182 /* ~Then what WILL help? This is very important.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1
  SAY #29177 /* ~Your gods mean little to me. May as well be for the glory of the chair I'm sitting on. I could go on and on about how little I care for the fate of you or what you worship, but it's pointless.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #29178 /* ~I know of Talos. Many interesting ideas. Doesn't concern me in the least, but it's still interesting.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 2.0 6.4
  SAY #29179 /* ~You plan on announcing that I am duergar in the hopes that I will change my tone? None in here would move against me, and you'll never get me out in the light. Besides, it's pointless.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 11 // from: 7.0
  SAY #29183 /* ~Oh, so now you wish to be my friend? Why should I bother with you at all?~ */
  IF ~~ THEN REPLY #29184 /* ~I'm not interested in harming a simple merchant. Where else will you get help?~ */ GOTO 15
  IF ~~ THEN REPLY #29185 /* ~You can't fix your problem, or you would have illithium. What else can you do?~ */ GOTO 16
END

IF ~~ THEN BEGIN 12 // from: 7.2
  SAY #29186 /* ~I bet that it is, but I cannot do anything about it. I cannot provide what you need, and I have no means to change that. I also have no reason to believe you will help me.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 7.1
  SAY #29189 /* ~You will do no good with your petty insults. You have no illithium, and I have no illithium. You would do better to help me, but I have no reason to believe you will.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.0 13.0
  SAY #29187 /* ~Tell me, if you will, why I should bother to trust you with my problems?~ */
  IF ~~ THEN REPLY #29188 /* ~I'm not interested in harming a simple merchant. Where else will you get help?~ */ GOTO 15
  IF ~~ THEN REPLY #29190 /* ~You can't fix your problem, or you would have illithium. What else can you do?~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 11.0 14.0
  SAY #29191 /* ~Nowhere. This place is unfriendly to even the pathetic dwarves of hill and mountain. All right, fool, if you wish to share my problem, I'll give it to you.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 11.1 14.1
  SAY #29192 /* ~Nothing. Very few opportunities for mercantile trade in this place when you are even a hill or mountain dwarf. All right, fool, you wish to share my problem, I'll give it to you. ~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 15.0 16.0
  SAY #29193 /* ~You want illithium, you can wait for it. We mine it deep in the earth, and it's dangerous going. It's rare enough when production is normal. ~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #29194 /* ~This is all useless information though, because my latest shipment was stolen from under me! So there's no illithium for anyone for another season or more!~ */
  IF ~~ THEN REPLY #29195 /* ~I'll exact justice for you. I'll take the illithium I need and leave the bandit dead.~ */ GOTO 19
  IF ~~ THEN REPLY #29196 /* ~I'll get the illithium myself then. Bandits? Bah! No trouble for me.~ */ GOTO 19
  IF ~~ THEN REPLY #29197 /* ~Maybe I should try and have a talk with the person that robbed you.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1 18.2
  SAY #29198 /* ~You want to go chasing after him, that's your business. It's lost to me anyway. I show my face, and he'll have the guards on me just for being duergar.~ */
  IF ~~ THEN GOTO 21
END

IF ~True()
~ THEN BEGIN 20 // from:
  SAY #29205 /* ~Hello, fool. Stay out of my way, will you? Healthiest thing for both of us.~ */
  IF ~Global("NebIsASmellyBastard","GLOBAL",2)
!Dead("Neb")~ THEN GOTO 26
  IF ~OR(2)
!Global("NebIsASmellyBastard","GLOBAL",2)
Dead("Neb")
Global("TalkedToScdur","GLOBAL",1)~ THEN EXIT
  IF ~Global("ToldAboutDuergar","GLOBAL",1)
Global("TalkedToScdur","GLOBAL",0)
~ THEN REPLY #61457 /* ~I was told to talk to you, duergar.~ */ DO ~SetGlobal("TalkedToScdur","GLOBAL",1)~ GOTO 2
END

IF ~~ THEN BEGIN 21 // from: 19.0
  SAY #48184 /* ~Typical of this city. I'm just a poor businessman, but I'll be jailed just for my shadowed face. This bastard that robbed me looks like a rock gnome, so he's welcomed with open arms.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #48185 /* ~They wouldn't guess at what a fiend he is. After I hired him, I found out what he had done. I suppose that's why he cheated me and took off.~ */
  IF ~~ THEN REPLY #48187 /* ~Don't you worry. Just point me in the right direction.~ */ GOTO 23
  IF ~~ THEN REPLY #48188 /* ~I'm sure he's just terrible. Now where is he?~ */ GOTO 23
  IF ~~ THEN REPLY #48189 /* ~Yes, yes, life is unfair. I'll take care of him.~ */ GOTO 23
  IF ~~ THEN REPLY #48191 /* ~I judge by actions. You seem harmless enough, really. ~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0 22.1 22.2 22.3
  SAY #48192 /* ~Yes, well, you can go after him if you like. Last I heard, he was holed up in the Bridge District. A derelict little place bought with my gold... here, I'll even mark it on your map there.~ */
  IF ~~ THEN DO ~SetGlobal("UngerShowNeb","GLOBAL",1)~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #48195 /* ~He won't be moving much. He was on the run from Baldur's Gate when I met him. Oh, I suppose you'll want his name as well.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #48196 /* ~The name was Neb. He left a few families crying, or so I hear. Tell his corpse that Unger Hilldark sent you.~ */
  IF ~~ THEN DO ~SetGlobal("UngerInfo","GLOBAL",1)
SetGlobal("NebIsASmellyBastard","GLOBAL",1)
~ UNSOLVED_JOURNAL #2088 /* ~Gain the services of Sir Sarles for the temple

Unger Hilldark told me that his latest shipment of illithium was stolen by a gnome named Neb. Unger cannot get the illithium back himself because the word of a duergar is not trusted in Amn. If I am to get real illithium, I will have to exact justice on this bandit myself. Unger tells me that Neb bought a house in the Bridge District, marked as "Derelict House" on the map. The name "Neb" sounds oddly familiar.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 20.0
  SAY #51886 /* ~Wait, you're the one that was askin' about Neb, weren't ya? Nice job, taking my illithium and lettin' him go.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #51887 /* ~I supposed you haven't heard that he's gone and killed a bunch of kids over in Esmeltaran. Moves quick, he does. Nice going, hero.~ */
  IF ~~ THEN EXIT
END
