// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALIA~

IF ~~ THEN BEGIN 0 // from: 45.0
  SAY #24001 /* ~You! Are you for hire? As a mercenary, I mean? You look capable and hearty, like you've had formal training.~ */
  IF ~~ THEN REPLY #24134 /* ~I might be able to help you. Calm down and tell me what's wrong.~ */ GOTO 2
  IF ~~ THEN REPLY #24136 /* ~Quit your babbling and tell me what your problem is.~ */ GOTO 3
  IF ~~ THEN REPLY #24143 /* ~Yes, yes, I can probably help you, but I require ample reward for my efforts.~ */ GOTO 5
  IF ~Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)~ THEN REPLY #46099 /* ~I may be able to help you. But I need to gather a large amount of gold to rescue a friend, so I'd be interested in knowing what you offer as payment.~ */ GOTO 5
  IF ~~ THEN REPLY #24145 /* ~Sorry, but I don't have time to speak to you right now.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 46.0
  SAY #24138 /* ~You there! You look like you've... killed... before. Are you mercenaries? Capable mercenaries? No offense, but I need some help, and it requires a harsh touch.~ */
  IF ~~ THEN REPLY #24139 /* ~I can handle myself pretty well. Calm down and tell me what's wrong.~ */ GOTO 2
  IF ~~ THEN REPLY #24141 /* ~So tell me what you need, and make it quick!~ */ GOTO 3
  IF ~~ THEN REPLY #24147 /* ~Perhaps I can be of assistance, but my time is a valuable commodity. ~ */ GOTO 4
  IF ~Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)~ THEN REPLY #46100 /* ~I need to gather a large amount of gold to rescue a friend... so your payment had best be worth my time.~ */ GOTO 4
  IF ~~ THEN REPLY #24149 /* ~I haven't got time to speak with you now. Perhaps later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #24165 /* ~I need a strong hand to help me. My land is under siege, and none of this rabble will aid me! And after all I've done for their kind, too! Please, can you assist me?~ */
  IF ~~ THEN REPLY #24135 /* ~Who are we to be fighting, and why are they attacking your land?~ */ GOTO 50
  IF ~~ THEN REPLY #24137 /* ~This rabble? Their kind? What do you mean by this?~ */ GOTO 7
  IF ~~ THEN REPLY #24140 /* ~No, I don't think I can help you in this. You will have to find someone else.~ */ GOTO 8
  IF ~~ THEN REPLY #24179 /* ~Ahh, get someone else to be your stooge. I have no interest in you.~ */ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #24167 /* ~Please, save your wrath for the task ahead. My family's land is under siege, and none of the local peasantry will help. And after all I have given them too! Can you help?~ */
  IF ~~ THEN REPLY #24142 /* ~What will we be facing? I will need to know their numbers and their strength.~ */ GOTO 50
  IF ~~ THEN REPLY #24144 /* ~The local peasantry? All you have given them? What do you mean?~ */ GOTO 7
  IF ~~ THEN REPLY #24148 /* ~Sorry, I don't have the time to help you.~ */ GOTO 8
  IF ~~ THEN REPLY #24180 /* ~I have no interest in this. Take your problems to someone who cares.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 1.2 1.3
  SAY #24168 /* ~Don't worry; my family is wealthy enough. Too much so, in my opinion. But talk like this is premature, as there will be nothing left if we do not hurry!~ */
  IF ~~ THEN REPLY #24158 /* ~Very well. What will we be facing? I need to know some hard facts about the enemy.~ */ GOTO 50
  IF ~~ THEN REPLY #24160 /* ~Earlier, what exactly did you mean by "your kind"?~ */ GOTO 7
  IF ~~ THEN REPLY #24163 /* ~I apologize, but I cannot help you. You will have to get someone else.~ */ GOTO 8
  IF ~~ THEN REPLY #24181 /* ~Ahh, take your whining and get out of here. I care not a whit for you or your family's land.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 0.2 0.3
  SAY #24169 /* ~You don't even know what I ask, but you wish to know the payment? I will reward you, but we must hurry. I cannot guarantee it if my land is looted. Will you help?~ */
  IF ~~ THEN REPLY #24166 /* ~I will help, but I will need to know exactly what is going on. Who are we fighting and why?~ */ GOTO 50
  IF ~~ THEN REPLY #24177 /* ~Earlier, what exactly did you mean by "your kind"?~ */ GOTO 7
  IF ~~ THEN REPLY #24178 /* ~No, I have no interest in this. I am sorry, but you must get someone else.~ */ GOTO 8
  IF ~~ THEN REPLY #24182 /* ~I will not bother with this; it is not worth my time. Get out of my sight.~ */ GOTO 9
  IF ~CheckStatLT(LastTalkedToBy,8,CHR)~ THEN REPLY #49216 /* ~I don't care what you're asking. Pay me 500 gold upfront or get out of my sight.~ */ GOTO 9
  IF ~  !Global("NaliaCash","GLOBAL",1)
CheckStatGT(LastTalkedToBy,7,CHR)~ THEN REPLY #49217 /* ~I don't care what you're asking. Pay me 500 gold upfront or get out of my sight.~ */ GOTO 109
END

IF ~~ THEN BEGIN 6 // from: 0.4 1.4
  SAY #24170 /* ~Very well. It shall be as if I never met you.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1 3.1 4.1 5.1
  SAY #24183 /* ~Well, nothing really. Some people are just more privileged than others. It is not my fault, but I do my part to help those beneath me. You'd think they would be grateful.~ */
  IF ~~ THEN REPLY #24186 /* ~It sounds like you think your wealth makes you a better person than others.~ */ GOTO 48
  IF ~~ THEN REPLY #24187 /* ~You'd think they would jump to help their betters. Such disloyalty is a trademark of the lesser peoples.~ */ GOTO 49
  IF ~~ THEN REPLY #24188 /* ~I will try and help, but I need to know the enemy. What are their strengths and numbers?~ */ GOTO 50
  IF ~~ THEN REPLY #24189 /* ~Sorry, but I cannot help at this time. My apologies.~ */ GOTO 8
  IF ~~ THEN REPLY #24190 /* ~I have no interest in helping you or your family. Get someone else.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 2.2 3.2 4.2 5.2 7.3 10.1 11.1 12.2 15.1 15.3 109.1
  SAY #24184 /* ~But... no, there is no point in arguing. Very well, but I hope you reconsider. Who knows what horrors are being visited upon my poor family even as we speak?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToNalia","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.3 3.3 4.3 5.3 5.4 7.4 10.2 11.2 15.2
  SAY #24185 /* ~You are very cruel. My family will be paupers... think of the servants we employ. We are kind, and I have given more than my share to those less fortunate.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 10 // from: 48.0
  SAY #24191 /* ~They have no respect for the hard life that poor classes endure. I help when I can, but I won't be able to in the future if my lands are sacked. Please, will you help?~ */
  IF ~~ THEN REPLY #24227 /* ~Perhaps I can. I will need to know my enemy, however.~ */ GOTO 50
  IF ~~ THEN REPLY #24228 /* ~No, I do not have the time right now. I am sorry.~ */ GOTO 8
  IF ~~ THEN REPLY #24229 /* ~Bah! I will not waste my time on you. Get out of my sight.~ */ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 49.0
  SAY #24192 /* ~I would not have thought you so snobbish, but you certainly act it. I... I guess I cannot be choosy. I need help wherever I can get it. Will you help me?~ */
  IF ~~ THEN REPLY #24230 /* ~I will see if I can. I will need to know more about what is happening.~ */ GOTO 50
  IF ~~ THEN REPLY #24231 /* ~I fear I cannot. You will have to get someone else. ~ */ GOTO 8
  IF ~~ THEN REPLY #24232 /* ~Get lost. I have far more important things to do than worry about you.~ */ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 52.0
  SAY #24233 /* ~Aunty doesn't like me leaving at night, but how else can I donate to the poor and not be noticed? They have pride too, and... I really shouldn't be seen with them.~ */
  IF ~~ THEN REPLY #24235 /* ~You can travel in the party with me. I'm sure you will be a useful addition.~ */ GOTO 13
  IF ~~ THEN REPLY #24236 /* ~I don't think I need an extra hand right now. I will meet you there if you point the way.~ */ GOTO 14
  IF ~~ THEN REPLY #24237 /* ~No, I think I've changed my mind. You'll have to get someone else.~ */ GOTO 8
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #24240 /* ~Wonderful! Do you help people often? I have often wanted to get away from the keep and Aunty's rules. She doesn't understand that I just want to help people.~ */
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Jaheira")~ THEN GOTO 66
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 287
  IF ~!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 167
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 194
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 502
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #24243 /* ~Very well, but if you reconsider, I've always wanted to travel. Do you help other people often? I really like helping the less fortunate. I am told they work so hard.~ */
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Jaheira")~ THEN GOTO 53
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 288
  IF ~!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 168
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 195
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 503
END

IF ~~ THEN BEGIN 15 // from: 54.0
  SAY #24244 /* ~Please, think of the servants that will be displaced without us, or the commoners that reside on our lands. Will you help me?~ */
  IF ~~ THEN REPLY #24249 /* ~I will do what I can to aid you, but I must know more of the enemy.~ */ GOTO 50
  IF ~~ THEN REPLY #24250 /* ~Not yet—I cannot help you yet. I apologize, but you will have to wait.~ */ DO ~SetNumTimesTalkedTo(0)~ GOTO 8
  IF ~~ THEN REPLY #24251 /* ~I had no interest in you before, and I have no interest in you now. ~ */ GOTO 9
  IF ~~ THEN REPLY #49221 /* ~I will help, but you must pay. I want 500 gold up front.~ */ GOTO 8
END

IF ~Global("NaliaMove","GLOBAL",1)
Global("EnteredAR1300","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #24245 /* ~There you are! I've been waiting positively AGES for you. I did a little scouting around, and the outer walls have been breached. That means they are inside, and we'll have a tough time getting them out.~ [NALIA60] */
  IF ~~ THEN REPLY #24255 /* ~I think it's about time you told me just who we are to fight.~ */ DO ~SetGlobal("NaliaMove","GLOBAL",2)
SetGlobal("EnteredAR1300","GLOBAL",2)
~ GOTO 55
  IF ~~ THEN REPLY #24256 /* ~Enough stalling. I need to know who we are fighting, and I need to know now!~ */ DO ~SetGlobal("NaliaMove","GLOBAL",2)
SetGlobal("EnteredAR1300","GLOBAL",2)
~ GOTO 55
  IF ~~ THEN REPLY #24257 /* ~I can stumble no further blind as I am. I must know who we are up against.~ */ DO ~SetGlobal("NaliaMove","GLOBAL",2)
SetGlobal("EnteredAR1300","GLOBAL",2)
~ GOTO 55
END

IF ~~ THEN BEGIN 17 // from: 108.0
  SAY #24247 /* ~Whatever the reason, they are here. I am sorry, but I don't know numbers or tactics; I only know that we must get rid of them... we must rescue my family, that is all.~ */
  IF ~~ THEN REPLY #24258 /* ~We need more information. If we march through the front door, it will be a slaughter. ~ */ GOTO 67
  IF ~~ THEN REPLY #24259 /* ~We don't know how many they have, how smart they are, or even if there is anyone left alive to rescue. ~ */ GOTO 59
  IF ~~ THEN REPLY #24260 /* ~I don't think this is what I signed on for. You'll have to get someone else to help.~ */ GOTO 57
END

IF ~~ THEN BEGIN 18 // from: 58.0
  SAY #24248 /* ~You'll have to sneak in and rescue someone. Perhaps... oh, what's his name... Daleson, the servant that tended the stables. He might be in there. Will you find him?~ */
  IF ~~ THEN REPLY #24262 /* ~Very well, but I ain't going to risk my neck. I need a safe way in.~ */ GOTO 20
  IF ~~ THEN REPLY #24263 /* ~I prefer a direct assault to sneaking around. Only cowards avoid a fight!~ */ GOTO 22
  IF ~~ THEN REPLY #24267 /* ~No, I think I've changed my mind. I'm not staying for your little war.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 59.0
  SAY #24261 /* ~Perhaps... oh, what's his name... Daleson! He worked in the stables. They may have left him to tend the animals for food. He would know! He might be inside.~ */
  IF ~~ THEN REPLY #24264 /* ~Is there a safe way inside? I don't want to have to knock on the front door.~ */ GOTO 20
  IF ~~ THEN REPLY #24265 /* ~I would prefer a direct assault. Hiding in the shadows seems a bit cowardly.~ */ GOTO 22
  IF ~~ THEN REPLY #24266 /* ~That sounds reasonable. I shall look for him while I scout the layout of the place.~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 18.0 19.0 67.0
  SAY #24268 /* ~You don't have to go through the front lines. Approach north of the palisade. There is a secret door that allows entry along the base of the keep wall.~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 21 // from: 18.2
  SAY #24269 /* ~But you have come all this way... No, if you do not wish to help, then I will not ingratiate myself further. I see quite enough of that from the nobles around here. ~ */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 22 // from: 18.1 19.1
  SAY #24270 /* ~Is it cowardly to live through the day? You can certainly storm the front gates if you like, but what happens to my family when the trolls realize you are there? ~ */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 23 // from: 19.2
  SAY #24271 /* ~It is best that you not assault the front lines. If you approach from the west, you can sneak through a secret door that will allow entry.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 24 // from: 64.0
  SAY #24246 /* ~I've practiced! I'm going to be someone that gives to the poor and takes from the rich, I am. We've got lots to spare... and it's fun, too. ~ */
  IF ~~ THEN REPLY #24253 /* ~Then I welcome you into the group. Let's go.~ */ UNSOLVED_JOURNAL #10074 /* ~The de'Arnise keep has been invaded

Nalia has told me of the danger facing her keep. Trolls have taken over, aided by some kind of "snake creature." A few surviving guards have set up a palisade outside of the castle. Her family may still be trapped inside. A servant named Daleson may provide useful information if he is still alive. Nalia suggests we track him down first once inside.

The best way to enter the castle is not through the front gate, which is likely closed. A secret entrance in the castle wall is hidden behind a bush, directly north of the palisade.~ */ GOTO 25
  IF ~~ THEN REPLY #24254 /* ~No, I prefer to keep you out of harm's way. I will return shortly. Wait here.~ */ UNSOLVED_JOURNAL #10074 /* ~The de'Arnise keep has been invaded

Nalia has told me of the danger facing her keep. Trolls have taken over, aided by some kind of "snake creature." A few surviving guards have set up a palisade outside of the castle. Her family may still be trapped inside. A servant named Daleson may provide useful information if he is still alive. Nalia suggests we track him down first once inside.

The best way to enter the castle is not through the front gate, which is likely closed. A secret entrance in the castle wall is hidden behind a bush, directly north of the palisade.~ */ GOTO 26
  IF ~~ THEN REPLY #24302 /* ~Not a chance in all the Hells. I am more than capable of doing this without you.~ */ UNSOLVED_JOURNAL #10074 /* ~The de'Arnise keep has been invaded

Nalia has told me of the danger facing her keep. Trolls have taken over, aided by some kind of "snake creature." A few surviving guards have set up a palisade outside of the castle. Her family may still be trapped inside. A servant named Daleson may provide useful information if he is still alive. Nalia suggests we track him down first once inside.

The best way to enter the castle is not through the front gate, which is likely closed. A secret entrance in the castle wall is hidden behind a bush, directly north of the palisade.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0 28.0
  SAY #24318 /* ~Great! Do you help people like this often? I have been looking for some like-minded fellows to travel with. Home has been getting too stuffy for me.~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 26 // from: 24.1 28.1
  SAY #24319 /* ~Very well, I shall wait here. Tell Daleson I sent you, or he may not trust you, and who could blame him? Nobody goes out of their way to help his kind, but I will.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.2 28.2
  SAY #24320 /* ~Well fine! I'll just sit here and twiddle my toes while you go and get yourself killed. Tell Daleson that I sent you or he won't trust you. Not sure I do either.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 68.0
  SAY #24355 /* ~Do you need me? I can sneak around pretty well, and I know the layout of the keep. It is my home, after all.~ */
  IF ~~ THEN REPLY #24356 /* ~Then I welcome you into the group. Let's go.~ */ GOTO 25
  IF ~~ THEN REPLY #24357 /* ~No, I prefer to keep you out of harm's way. I will return shortly. Wait here.~ */ GOTO 26
  IF ~~ THEN REPLY #24358 /* ~You? Not a chance in all the Hells. I am more than capable of doing this without you.~ */ GOTO 27
END

IF ~Global("EnteredAR1300","GLOBAL",3)
!Dead("Torgal")
~ THEN BEGIN 29 // from:
  SAY #24430 /* ~Well, did you find Daleson inside, like I said? What did he say? Is he well?~ [NALIA61] */
  IF ~~ THEN REPLY #24708 /* ~He is well. He told me their strengths, and that a Lord de'Arnise was still alive.~ */ GOTO 32
  IF ~~ THEN REPLY #24710 /* ~He told me what we are up against, and I think I would rather leave this fight for someone else.~ */ GOTO 30
  IF ~Dead("Daleson")
~ THEN REPLY #189 /* ~Oh, I did indeed meet him. The whelp was not much help at all, so I relieved him of his life.~ */ GOTO 33
  IF ~Dead("Daleson")
~ THEN REPLY #192 /* ~He was there but... but he is no longer. It was most unfortunate what happened... very sad indeed.~ */ GOTO 38
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #24436 /* ~No, please, I need you here. Please just tell me what Daleson said, and then we can get to the business of rescuing my home.~ */
  IF ~~ THEN REPLY #336 /* ~No, I have made up my mind. Goodbye Nalia, I am sorry I could not help you.~ */ GOTO 31
  IF ~~ THEN REPLY #337 /* ~I have stated my wishes. Now get lost! ~ */ GOTO 31
  IF ~~ THEN REPLY #338 /* ~Very well. He said roughly thirty trolls and snake creatures, and that Lord de'Arnise was alive.~ */ GOTO 32
  IF ~Dead("Daleson")
~ THEN REPLY #342 /* ~Daleson said very little. I killed the dog.~ */ GOTO 33
  IF ~Dead("Daleson")
~ THEN REPLY #343 /* ~I fear he said very little. Daleson is... dead. A tragic, tragic casualty. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 31 // from: 30.0 30.1
  SAY #185 /* ~Very well then, but remember what you have done here today! You have condemned this place, and me along with it!~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMove","GLOBAL",3)
SetGlobal("SPRITE_IS_DEADNalia","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.0 30.2
  SAY #341 /* ~He is alive? Wonderful! Lord de'Arnise is my father, and much preferable to Aunty. Quickly, we must rout these creatures while father is still there to save!~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 33 // from: 29.2 30.3 38.1
  SAY #348 /* ~You did what?! He was but a poor peasant! What right did you have to kill him?! Have you reason for this?!~ */
  IF ~~ THEN REPLY #350 /* ~None at all. I killed him for the fun of it.~ */ GOTO 34
  IF ~~ THEN REPLY #352 /* ~He almost touched me, and I couldn't have that. He was probably grateful that I ended his meaningless life.~ */ GOTO 35
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #353 /* ~He was... a traitor. Yeah, that's it. He conspired... with the trolls and caused all this carnage. Yeah.~ */ GOTO 36
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #354 /* ~It was... dreadful. He was a traitor. He did say Lord de'Arnise was alive, but can we trust his word? He was but a poor peasant. Pity him.~ */ GOTO 37
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #355 /* ~You are worse than the monsters we face! He was just a peasant, but he had the same right to exist we do! Get out! I will not have you taint my home. Get out!~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMove","GLOBAL",3)
ReputationInc(-1)
SetGlobal("SPRITE_IS_DEADNalia","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 33.1
  SAY #356 /* ~You... are worse than any noble! He was not worthless! He was pitiable, but he had every right to exist! Get out! I will not have you in my home! Get out!~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMove","GLOBAL",3)
ReputationInc(-1)
SetGlobal("SPRITE_IS_DEADNalia","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 33.2 38.2
  SAY #357 /* ~I don't believe you! He would not do that! Get out and never come here again! I would rather die fighting alone than let you set foot in my home again!~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMove","GLOBAL",3)
SetGlobal("SPRITE_IS_DEADNalia","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 33.3 38.3
  SAY #358 /* ~I see. I suppose... he could not refuse. I... pity his weakness. There... is much left to do. You must still find my father. He will have defended this place to the last.~ */
  IF ~~ THEN DO ~SetGlobal("PlayerIsLiar","GLOBAL",1)
~ GOTO 41
END

IF ~~ THEN BEGIN 38 // from: 29.3 30.4
  SAY #190 /* ~What do you mean? He's dead? How? What happened to him?~ */
  IF ~CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #344 /* ~The trolls, they killed him. There was nothing I could do to stop them. It was most unfortunate. ~ */ GOTO 40
  IF ~~ THEN REPLY #375 /* ~I killed him, plain and simple.~ */ GOTO 33
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #376 /* ~He was... a traitor. Yeah, he had conspired with... the trolls. He did say Lord de'Arnise was still alive, but maybe he was lying. Yeah.~ */ GOTO 36
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #377 /* ~He conspired to help the trolls. He did say Lord de'Arnise was still alive, but I don't know if I trust his word. He was but a poor peasant. Pity him.~ */ GOTO 37
  IF ~CheckStatLT(LastTalkedToBy,13,CHR)
~ THEN REPLY #383 /* ~It was the trolls. I could not stop them in time. It was horrific.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.4
  SAY #385 /* ~I... I don't know what to say. I think you are lying. You do not have the presence to lie well. Get away from me. I will die on my own rather than have you in my home.~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMove","GLOBAL",3)
ReputationInc(-1)
SetGlobal("SPRITE_IS_DEADNalia","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.0
  SAY #386 /* ~I will honor him, I swear! Help me avenge him and rescue my father, Lord de'Arnise. He will give you the reward you deserve for your actions.~ */
  IF ~~ THEN DO ~SetGlobal("PlayerIsLiar","GLOBAL",1)
~ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 37.0 40.0
  SAY #380 /* ~Trolls are large, so bigger rooms may be full. Be careful. Strange... trolls are destructive, but much has been left intact. Maybe I'm wrong. I've been wrong before.~ */
  IF ~~ THEN REPLY #399 /* ~I will be careful. Wait here while I go back in.~ */ GOTO 42
  IF ~~ THEN REPLY #400 /* ~Whatever their intent, we will stop them. You should come with me as well. We will work together.~ */ GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 41.0 44.0
  SAY #403 /* ~Very well, but look out for other servants. We must save all we can.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.1 44.1
  SAY #406 /* ~Good. We will make short work of them, I am sure.~ */
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42138 /* ~Just one thing, Nalia... you have to know that my goal is to rescue an old friend of mine, first and foremost. Everything else is secondary.~ */ GOTO 102
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58707 /* ~You should probably know, Nalia, that I eventually intend to hunt down a powerful wizard by the name of Irenicus. It might be quite dangerous.~ */ GOTO 110
  IF ~~ THEN REPLY #42140 /* ~All right, let's go.~ */ DO ~JoinParty()~ EXIT
END

IF ~Global("DalesonDone","GLOBAL",1)
!Dead("Torgal")
~ THEN BEGIN 44 // from: 32.0
  SAY #411 /* ~Do you wish me to come and help in there? I would like to.~ [NALIA62] */
  IF ~~ THEN REPLY #412 /* ~No, you should remain here.~ */ DO ~SetGlobal("DalesonDone","GLOBAL",1)~ GOTO 42
  IF ~~ THEN REPLY #413 /* ~Yes, I could use the help.~ */ DO ~SetGlobal("DalesonDone","GLOBAL",1)~ GOTO 43
END

IF ~NumTimesTalkedTo(0)
CheckStatGT(LastTalkedToBy,7,CHR)
~ THEN BEGIN 45 // from:
  SAY #25176 /* ~Is anyone willing to hear my plea? Anyone? You all know me—I've helped some of you! Is this the thanks I get? I've helped lots of your kind!~ [NALIA01] */
  IF ~~ THEN DO ~SetGlobal("NaliaTalkedTo","LOCALS",1)
~ GOTO 0
END

IF ~NumTimesTalkedTo(0)
CheckStatLT(LastTalkedToBy,8,CHR)
~ THEN BEGIN 46 // from:
  SAY #25202 /* ~Will none of you people listen? Anyone?! I've helped your kind... now why won't you help me?~ [NALIA63] */
  IF ~~ THEN DO ~SetGlobal("NaliaTalkedTo","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 47 // from: 9.0
  SAY #25416 /* ~If you have a change of heart, I will be here for a day or two more. The keep will not hold out for long, and I have to join the fight. Until then, please think about it.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToNalia","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 7.0
  SAY #25426 /* ~No! It's not like that at all! I just... I do what I can, and try to be a good person. Those foppish snobs that hold themselves above everyone make me ill. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 49 // from: 7.1
  SAY #25431 /* ~What? You are no better than Mumsy's friends! They sneer at their servants and order them about like chattel. They have no idea of the hardships they endure.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 50 // from: 2.0 3.0 4.0 5.0 7.2 10.0 11.0 15.0 109.0
  SAY #25440 /* ~There is no time! I only hope that the attackers have not made it inside. If they have... if they have breached the inner courtyard, they will be hard to rout.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #25441 /* ~I will tell you what secrets I can. Perhaps you will be able to sneak in and attack from a more vulnerable spot. I hope Father is all right. He... would not leave.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #25443 /* ~Should I travel with you? I've spent a few weeks slumming, and I am quite capable of opening the odd lock. I had to pick three just to get out of the main keep.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 53 // from: 14.0
  SAY #25445 /* ~I will meet you at my land. I will mark it on your map. We had best gather south of the keep so we are not spotted. Please be quick.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1300")
SetGlobal("NaliaMove","GLOBAL",1)
EscapeAreaMove("AR1300",748,3227,14)~ UNSOLVED_JOURNAL #42371 /* ~The de'Arnise keep has been invaded

I have met a young woman by the name of Nalia, who is desperate to find help for her family's keep, which is under siege by a force that she has not yet explained. She has agreed to tell us all if we meet her by the keep, which she has marked on our map... but we must travel there quickly if we are to be any help at all.~ */ EXIT
END

IF ~Global("TalkedToNalia","GLOBAL",1)
Global("NaliaMove","GLOBAL",0)
~ THEN BEGIN 54 // from:
  SAY #25446 /* ~You're back! Have you reconsidered? The offer still stands. If we do not go soon, my family's keep will be overrun, and not all the swordsmen in Calimshan will make a bit of difference then. ~ [NALIA64] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 55 // from: 16.0 16.1 16.2
  SAY #25447 /* ~Yes, I... I should have told you previously, but others refused to help when they found out. We are... beset by trolls. A vast number of them.~ */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 56 // from: 111.0
  SAY #25449 /* ~The main assault began just a few nights ago. I think they were driven from the north by the elves, or perhaps the new settlements south of Tethyr. ~ */
  IF ~~ THEN GOTO 108
END

IF ~~ THEN BEGIN 57 // from: 17.2
  SAY #25450 /* ~Please! There is no one else! Think of my family! Think of the servants and their families! The servants! That's it! The trolls may not have killed all the servants because they pose little threat. ~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #25451 /* ~The guards may be dead, but the servants will have seen the attack and will know how many strong the invaders are. Please, if you stay, we may have a chance.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 59 // from: 17.1
  SAY #25455 /* ~I know, I know. Wait! The servants wouldn't have posed much threat to the trolls. Some of them may be alive inside, and they would know numbers and strengths. ~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 60 // from: 20.0
  SAY #25456 /* ~I... I use it to occasionally sneak out while my parents aren't looking. They don't much like me interacting with the local peasants, but I can do so much for them.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 61 // from: 21.0
  SAY #25457 /* ~They seem to get enjoyment by making the peasants beg for scraps. I thought you better than that, but I was wrong. Go then, and I'll do what I can on my own.~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMove","GLOBAL",3)
SetGlobal("SPRITE_IS_DEADNalia","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 62 // from: 22.0
  SAY #25460 /* ~Perhaps a strategic course would be better. You can approach from north of the palisade. There is a secret door that allows entry along the base of the keep wall.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 23.0 62.0
  SAY #25461 /* ~I... I used it to occasionally sneak out while my parents weren't looking. They don't much like me interacting with the local peasants, but I can do so much for them.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 60.0 63.0
  SAY #25464 /* ~You can go on your own, but I am still willing to join. I know the keep well, and I can take to a shadow as quick as nobles to wine. I studied a bit of magery too!~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 65 // from: 25.0
  SAY #25467 /* ~I want to go out and walk amidst the filth, helping those of the lower tiers. They need someone, you know? Let's go; Daleson awaits.~ */
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42123 /* ~All right, I'll do as I've agreed, but you should know that my ultimate goal is to rescue an old friend of mine, above and beyond anything else.~ */ GOTO 102
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58706 /* ~Very well. You should probably know, though, that I eventually intend to hunt down a powerful wizard by the name of Irenicus. It might be quite dangerous.~ */ GOTO 110
  IF ~~ THEN REPLY #42125 /* ~Okay, let's go.~ */ DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 66 // from: 13.0
  SAY #37840 /* ~Here... I'll mark the location on your map. We should head there immediately. Be careful not to be spotted. I hope everything is all right!~ */
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42133 /* ~All right, I'll do as I've agreed, but you should know that my ultimate goal is to rescue an old friend of mine, above and beyond anything else.~ */ DO ~SetGlobalTimer("ArrivedNaliaKeep","GLOBAL",THREE_DAYS)
RevealAreaOnMap("AR1300")
~ UNSOLVED_JOURNAL #40131 /* ~The de'Arnise keep has been invaded

I have met a young woman by the name of Nalia who is desperate to find help for her family's keep, which is under siege by some force that she hasn't yet explained. I have agreed to take her into my party, but we are to travel to this keep (she has marked the area on my map) as soon as possible to assist.~ */ GOTO 102
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58705 /* ~Very well. You should probably know, though, that I eventually intend to hunt down a powerful wizard by the name of Irenicus. It might be quite dangerous.~ */ DO ~SetGlobalTimer("ArrivedNaliaKeep","GLOBAL",THREE_DAYS)
RevealAreaOnMap("AR1300")~ UNSOLVED_JOURNAL #40131 /* ~The de'Arnise keep has been invaded

I have met a young woman by the name of Nalia who is desperate to find help for her family's keep, which is under siege by some force that she hasn't yet explained. I have agreed to take her into my party, but we are to travel to this keep (she has marked the area on my map) as soon as possible to assist.~ */ GOTO 110
  IF ~~ THEN REPLY #42135 /* ~Okay, let's go.~ */ DO ~SetGlobalTimer("ArrivedNaliaKeep","GLOBAL",THREE_DAYS)
RevealAreaOnMap("AR1300")
JoinParty()~ UNSOLVED_JOURNAL #40131 /* ~The de'Arnise keep has been invaded

I have met a young woman by the name of Nalia who is desperate to find help for her family's keep, which is under siege by some force that she hasn't yet explained. I have agreed to take her into my party, but we are to travel to this keep (she has marked the area on my map) as soon as possible to assist.~ */ EXIT
END

IF ~~ THEN BEGIN 67 // from: 17.0
  SAY #37841 /* ~Well... I've been thinking, and I'm pretty sure they would have left someone alive. Daleson... he would be tending the stable. You should try to reach him.~ */
  IF ~~ THEN GOTO 20
END

IF ~Global("EnteredAR1300","GLOBAL",2)
!Dead("Torgal")
~ THEN BEGIN 68 // from:
  SAY #39762 /* ~Please, hurry to the keep and find Daleson. I—I don't have anything else to tell you for now, unless... unless you want me to come with you.~ [NALIA65] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 69 // from:
  SAY #39981 /* ~I can vouch for him, <CHARNAME>. He's served my family for a long time, and well... and there's nobody else, really, who can do his job around here anyway.~ */
  IF ~~ THEN EXTERN ~KPDOMO01~ 2
END

IF ~Global("NaliaKeepPlot","GLOBAL",0)
Dead("Torgal")
~ THEN BEGIN 70 // from:
  SAY #40024 /* ~You... you've done it? They're all dead? What of... what of my father? Is he well?~ [NALIA66] */
  IF ~~ THEN REPLY #40025 /* ~I am sorry, no. I was not able to save him.~ */ DO ~AddXPObject(Player1,45500)
AddXPObject(Player2,45500)
AddXPObject(Player3,45500)
AddXPObject(Player4,45500)
AddXPObject(Player5,45500)
AddXPObject(Player6,45500)
SetGlobal("NaliaKeepPlot","GLOBAL",1)
~ GOTO 71
  IF ~~ THEN REPLY #40026 /* ~Dead. Sorry about your luck.~ */ DO ~AddXPObject(Player1,45500)
AddXPObject(Player2,45500)
AddXPObject(Player3,45500)
AddXPObject(Player4,45500)
AddXPObject(Player5,45500)
AddXPObject(Player6,45500)
SetGlobal("NaliaKeepPlot","GLOBAL",1)
~ GOTO 71
END

IF ~~ THEN BEGIN 71 // from: 70.0 70.1
  SAY #40027 /* ~Dead... he is...~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #40028 /* ~I'm sorry, I must take a moment to collect myself. You have been most kind. Please, let me pay you what I can and then... and then...~ */
  IF ~~ THEN DO ~GiveGoldForce(650)~ GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #40029 /* ~Oh no... ah, I don't suppose I could convince you to remain here for a while? I really need... no, no, it is my own problem. I'll deal with it as best I can.~ */
  IF ~~ THEN REPLY #40031 /* ~Say your piece, Nalia. I'll not lose sleep wondering what you might have said.~ */ GOTO 74
  IF ~~ THEN REPLY #40032 /* ~There's no harm in asking, whatever it is.~ */ GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0 73.1
  SAY #40030 /* ~It's a very awkward situation, and I'm not quite sure if I'm ready to deal with it. I don't have much choice though, now that Father is gone.~ */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #40034 /* ~I am betrothed, you see. Yes, some powerful associates of my father roped me into that tired custom. I am to wed a brat of a man named Isaea Roenall.~ */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #40036 /* ~I think Father regretted it, but that is the way wealthy families gain status in business. He seemed quite willing to stall the inevitable, but now he is gone...~ */
  IF ~~ THEN REPLY #40040 /* ~Regrettable. What is left for you to do?~ */ GOTO 77
  IF ~~ THEN REPLY #40041 /* ~Yes, yes, very sad. What is required of me?~ */ GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 76.0 76.1
  SAY #40038 /* ~The Roenalls, mainly Isaea, have been pressuring. They knew I was the only heir, and traditionally titles fall to a male. I fear Isaea will take control and abuse our wealth.~ */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 78 // from:
  SAY #40039 /* ~Aunty! <CHARNAME> saved our keep from being overrun by trolls! And <PRO_HESHE> is helping keep our home from being taken over by the Roenalls!~ */
  IF ~~ THEN EXTERN ~DELCIA~ 28
END

IF ~~ THEN BEGIN 79 // from: 77.0
  SAY #40042 /* ~I have worked to forge a relationship with those beneath me, but it will not continue with the Roenalls in power. They are snobbish, snooty, and oh so arrogant.~ */
  IF ~~ THEN REPLY #40045 /* ~Poor Nalia, coddled in wealth. Yes, that would be horrible. What is it you want?!~ */ GOTO 81
  IF ~~ THEN REPLY #40046 /* ~Not the type of person I would associate with either. What can I do?~ */ GOTO 81
END

IF ~~ THEN BEGIN 80 // from:
  SAY #40043 /* ~I'm sorry, <CHARNAME>... it's... it's my right to do as I wish with the land, and I trust you. She'll get over it. I'll be in my room, if you need me for anything...~ */
  IF ~~ THEN EXTERN ~KPDOMO01~ 20
END

IF ~~ THEN BEGIN 81 // from: 79.0 79.1
  SAY #40047 /* ~I need a way to get out of the betrothal, and I need to do it soon. They respect the old traditions, and I think I know a way to use one to our mutual advantage.~ */
  IF ~Gender(Player1,MALE)
~ THEN REPLY #40048 /* ~You wish a marriage of convenience then? Seems logical to me. ~ */ DO ~EraseJournalEntry(5083)
EraseJournalEntry(5825)
EraseJournalEntry(6549)
EraseJournalEntry(6576)
EraseJournalEntry(7025)
EraseJournalEntry(7079)
EraseJournalEntry(7262)
EraseJournalEntry(9920)
EraseJournalEntry(10073)
EraseJournalEntry(10074)
EraseJournalEntry(11648)
EraseJournalEntry(16002)
EraseJournalEntry(16336)
EraseJournalEntry(16354)
EraseJournalEntry(16542)
EraseJournalEntry(20986)
EraseJournalEntry(23395)
EraseJournalEntry(23489)
EraseJournalEntry(23491)
EraseJournalEntry(40131)
EraseJournalEntry(42371)
EraseJournalEntry(49487)
~ SOLVED_JOURNAL #10101 /* ~The de'Arnise keep has been cleared

After a difficult battle, the keep of Nalia's family has finally been cleared of its troll invaders. Unfortunately, Lord de'Arnise could not be rescued and had been killed by the troll leader, TorGal. Nalia, however, remains alive... although her future in her own keep seems anything less than certain.~ */ GOTO 82
  IF ~Gender(Player1,FEMALE)
~ THEN REPLY #40050 /* ~If you mean a marriage of convenience, I don't think I am suited. Being female, you know.~ */ DO ~EraseJournalEntry(5083)
EraseJournalEntry(5825)
EraseJournalEntry(6549)
EraseJournalEntry(6576)
EraseJournalEntry(7025)
EraseJournalEntry(7079)
EraseJournalEntry(7262)
EraseJournalEntry(9920)
EraseJournalEntry(10073)
EraseJournalEntry(10074)
EraseJournalEntry(11648)
EraseJournalEntry(16002)
EraseJournalEntry(16336)
EraseJournalEntry(16354)
EraseJournalEntry(16542)
EraseJournalEntry(20986)
EraseJournalEntry(23395)
EraseJournalEntry(23489)
EraseJournalEntry(23491)
EraseJournalEntry(40131)
EraseJournalEntry(42371)
EraseJournalEntry(49487)
~ SOLVED_JOURNAL #10101 /* ~The de'Arnise keep has been cleared

After a difficult battle, the keep of Nalia's family has finally been cleared of its troll invaders. Unfortunately, Lord de'Arnise could not be rescued and had been killed by the troll leader, TorGal. Nalia, however, remains alive... although her future in her own keep seems anything less than certain.~ */ GOTO 82
  IF ~~ THEN REPLY #40052 /* ~I could kill this man. It would solve your problem in a timely manner.~ */ DO ~EraseJournalEntry(5083)
EraseJournalEntry(5825)
EraseJournalEntry(6549)
EraseJournalEntry(6576)
EraseJournalEntry(7025)
EraseJournalEntry(7079)
EraseJournalEntry(7262)
EraseJournalEntry(9920)
EraseJournalEntry(10073)
EraseJournalEntry(10074)
EraseJournalEntry(11648)
EraseJournalEntry(16002)
EraseJournalEntry(16336)
EraseJournalEntry(16354)
EraseJournalEntry(16542)
EraseJournalEntry(20986)
EraseJournalEntry(23395)
EraseJournalEntry(23489)
EraseJournalEntry(23491)
EraseJournalEntry(40131)
EraseJournalEntry(42371)
EraseJournalEntry(49487)
~ SOLVED_JOURNAL #10101 /* ~The de'Arnise keep has been cleared

After a difficult battle, the keep of Nalia's family has finally been cleared of its troll invaders. Unfortunately, Lord de'Arnise could not be rescued and had been killed by the troll leader, TorGal. Nalia, however, remains alive... although her future in her own keep seems anything less than certain.~ */ GOTO 83
  IF ~  Global("PlayerHasStronghold","GLOBAL",0)
OR(2)
Class(Player1,FIGHTER_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #40053 /* ~Speak on. What is it you are proposing to avoid the proposal? A disappearance?~ */ DO ~EraseJournalEntry(5083)
EraseJournalEntry(5825)
EraseJournalEntry(6549)
EraseJournalEntry(6576)
EraseJournalEntry(7025)
EraseJournalEntry(7079)
EraseJournalEntry(7262)
EraseJournalEntry(9920)
EraseJournalEntry(10073)
EraseJournalEntry(10074)
EraseJournalEntry(11648)
EraseJournalEntry(16002)
EraseJournalEntry(16336)
EraseJournalEntry(16354)
EraseJournalEntry(16542)
EraseJournalEntry(20986)
EraseJournalEntry(23395)
EraseJournalEntry(23489)
EraseJournalEntry(23491)
EraseJournalEntry(40131)
EraseJournalEntry(42371)
EraseJournalEntry(49487)
~ SOLVED_JOURNAL #10101 /* ~The de'Arnise keep has been cleared

After a difficult battle, the keep of Nalia's family has finally been cleared of its troll invaders. Unfortunately, Lord de'Arnise could not be rescued and had been killed by the troll leader, TorGal. Nalia, however, remains alive... although her future in her own keep seems anything less than certain.~ */ GOTO 84
  IF ~  !Kit(Player1,Blackguard)
OR(2)
!Class(Player1,FIGHTER_ALL)
Global("PlayerHasStronghold","GLOBAL",1)
~ THEN REPLY #40054 /* ~Speak on. What is it you are proposing to avoid the proposal? A disappearance?~ */ DO ~EraseJournalEntry(5083)
EraseJournalEntry(5825)
EraseJournalEntry(6549)
EraseJournalEntry(6576)
EraseJournalEntry(7025)
EraseJournalEntry(7079)
EraseJournalEntry(7262)
EraseJournalEntry(9920)
EraseJournalEntry(10073)
EraseJournalEntry(10074)
EraseJournalEntry(11648)
EraseJournalEntry(16002)
EraseJournalEntry(16336)
EraseJournalEntry(16354)
EraseJournalEntry(16542)
EraseJournalEntry(20986)
EraseJournalEntry(23395)
EraseJournalEntry(23489)
EraseJournalEntry(23491)
EraseJournalEntry(40131)
EraseJournalEntry(42371)
EraseJournalEntry(49487)
~ SOLVED_JOURNAL #10101 /* ~The de'Arnise keep has been cleared

After a difficult battle, the keep of Nalia's family has finally been cleared of its troll invaders. Unfortunately, Lord de'Arnise could not be rescued and had been killed by the troll leader, TorGal. Nalia, however, remains alive... although her future in her own keep seems anything less than certain.~ */ GOTO 85
END

IF ~~ THEN BEGIN 82 // from: 81.0 81.1
  SAY #40055 /* ~Oh no, no, no, nothing quite so distasteful... er... scandalous as that. That would be laughable. No one would believe that for a second.~ */
  IF ~  Global("PlayerHasStronghold","GLOBAL",0)
OR(2)
Class(Player1,FIGHTER_ALL)
Kit(Player1,Blackguard)
~ THEN GOTO 84
  IF ~  !Kit(Player1,Blackguard)
OR(2)
!Class(Player1,FIGHTER_ALL)
Global("PlayerHasStronghold","GLOBAL",1)
~ THEN GOTO 85
END

IF ~~ THEN BEGIN 83 // from: 81.2
  SAY #40056 /* ~No, no, I don't think he is villainous enough for that. No, he is merely morally repugnant, not criminal. At least to my knowledge.~ */
  IF ~  Global("PlayerHasStronghold","GLOBAL",0)
OR(2)
Class(Player1,FIGHTER_ALL)
Kit(Player1,Blackguard)
~ THEN GOTO 84
  IF ~  !Kit(Player1,Blackguard)
OR(2)
!Class(Player1,FIGHTER_ALL)
Global("PlayerHasStronghold","GLOBAL",1)
~ THEN GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 81.3 82.0 83.0
  SAY #40057 /* ~No, what I really wish is to take advantage of an old tradition, where a fighting soul would become the lord of a manor once the current lord had passed on.~ */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 85 // from: 81.4 82.1 83.1
  SAY #40058 /* ~Actually, I wanted to come with you. My father... my father always told me that possessions were fleeting... happiness mattered more. Let the Roenalls come.~ */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 86 // from: 84.0
  SAY #40059 /* ~You are versed in combat; you would be an impressive obstacle to Isaea. I ask that you assume title to the keep. You will be a figurehead, and I will be a ward of sorts.~ */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #40060 /* ~It is my right as heir to choose who shall lead. I do not know if I could stand before the Roenalls, but you, with your... erh... talents, would prove a daunting figure.~ */
  IF ~~ THEN REPLY #40061 /* ~The Roenalls would accept this? I find that hard to believe.~ */ GOTO 88
  IF ~~ THEN REPLY #40062 /* ~And what would I have to do to assume this role? What would be needed of me?~ */ GOTO 90
  IF ~~ THEN REPLY #40063 /* ~To be <PRO_LADYLORD> <CHARNAME>. I like the sound of that.~ */ GOTO 91
  IF ~~ THEN REPLY #40064 /* ~You are just trying to saddle your troubles on me!~ */ GOTO 92
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #40065 /* ~They will complain, but there is no real reason why you could not do this. Often a fighting soul will take possession of a keep when the lord is... is dead.~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0 90.0 91.0 92.0
  SAY #40066 /* ~Please, this will ensure that the Roenalls do not take control of my home. They are oppressive nobles and will not direct this place in a way that will honor my father.~ */
  IF ~~ THEN REPLY #40070 /* ~It will be an honor to guide this place through its troubles. I shall strive to see it flourish.~ */ GOTO 93
  IF ~~ THEN REPLY #40071 /* ~I'll take your offer, and damn those that stand in our way. I'll see this place run proper.~ */ GOTO 93
  IF ~~ THEN REPLY #40072 /* ~I cannot accept. There are others that would suit it better, I am sure. I am sorry.~ */ GOTO 94
  IF ~~ THEN REPLY #40073 /* ~I'm not having anything to do with this. Find yourself another stooge.~ */ GOTO 94
END

IF ~~ THEN BEGIN 90 // from: 87.1
  SAY #40067 /* ~Just your strength of... er... character. Often a fighting <PRO_MANWOMAN> will take possession of a keep once the lord is... dead. It is a matter of the heirs declaring it.~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 91 // from: 87.2
  SAY #40068 /* ~As well you should, and it is a natural progression. It is not uncommon for a fighting soul to take possession of a keep when the lord is... is dead.~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 92 // from: 87.3
  SAY #40069 /* ~Please, this will benefit us both! You will gain status, and my home will be safe. Often a fighting <PRO_MANWOMAN> will take possession of a keep when the lord... is dead.~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 93 // from: 89.0 89.1 101.0
  SAY #40074 /* ~Wonderful! Now they can't force me out. You are master of this place, within reason. I remain the sole heir and can take away what has been given.~ */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 94 // from: 89.2 89.3
  SAY #40075 /* ~But... very well then. I will remain here to do what must be done. This is exactly what the Roenalls want. I hope you're happy with the misery you leave behind.~ */
  IF ~~ THEN DO ~SetGlobal("RoenalControl","GLOBAL",1)
CreateCreature("QUINT",[3306.2412],14)
LeaveParty()
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogFile()
EscapeAreaMove("AR1300",3234,2477,14)
~ EXIT
END

IF ~~ THEN BEGIN 95 // from: 93.0
  SAY #40076 /* ~Shall we go? No need to wait around, though you are welcome to organize the place as you see fit. The servants will return this place to order. Again, I thank you.~ */
  IF ~~ THEN DO ~SetGlobal("PlayerHasStronghold","GLOBAL",1)
SetGlobal("PCKeepOwner","GLOBAL",1)
RevealAreaOnMap("AR1304")
HideAreaOnMap("AR1300")
StartCutSceneMode()
StartCutScene("Cut32a")
~ EXIT
END

IF ~~ THEN BEGIN 96 // from: 85.0
  SAY #40077 /* ~If you were a warrior of some sort, we could have abused some traditions and installed you as <PRO_LADYLORD>. Ah well, it does not matter. Will you have me in your group?~ */
  IF ~~ THEN REPLY #40078 /* ~You do not wish to fight for your home? Is there nothing I can do?~ */ GOTO 97
  IF ~~ THEN REPLY #40079 /* ~You are welcome to accompany me if you wish. They will not trouble you on the road.~ */ GOTO 100
  IF ~~ THEN REPLY #40080 /* ~I have no need of your company. You will have to do what you can here.~ */ GOTO 99
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #40081 /* ~Hostility would only bring soldiers. They are not criminals, just repugnant. If you were a warrior, you might serve as figurehead to reinforce my hold, but you are not.~ */
  IF ~~ THEN GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #40082 /* ~No, I should leave this place. I would seek sanctuary in your company, if I might? I yearn to go out among the needy and help them. Life was so sheltered here.~ */
  IF ~~ THEN REPLY #40085 /* ~You can seek sanctuary with me, if you like. The road is a hard life though.~ */ GOTO 100
  IF ~~ THEN REPLY #40086 /* ~I have no need of your company. You will have to do what you can here.~ */ GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 96.2 98.1 101.2
  SAY #40083 /* ~Then there is little hope for my future. I will be pampered here until I become what I have hated. Go then, and live your life of adventure. I will waste away here.~ */
  IF ~~ THEN DO ~SetGlobal("NaliaAtKeep","GLOBAL",1)
SetGlobal("RoenalControl","GLOBAL",1)
LeaveParty()
SetDialog("Nalia")
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR1300",3234,2477,14)
~ EXIT
END

IF ~~ THEN BEGIN 100 // from: 96.1 98.0 101.1
  SAY #40084 /* ~Good then. It will be... a sad thing to see this old place go to bad use, but I have no other choice. I will not serve the Roenall family in their snobbish deals.~ */
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42141 /* ~There's something you should know first, Nalia. I intend to rescue an old friend of mine who has been taken hostage by the Cowled Wizards... it could be quite dangerous.~ */ GOTO 105
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58703 /* ~You should probably know that I intend to hunt down a powerful wizard by the name of Irenicus. It might be quite dangerous.~ */ GOTO 110
  IF ~~ THEN REPLY #42142 /* ~Okay, then, let's go.~ */ DO ~JoinParty()~ EXIT
END

IF ~Global("NaliaAtKeep","GLOBAL",1)
Global("PCKeepOwner","GLOBAL",0)
~ THEN BEGIN 101 // from:
  SAY #40087 /* ~Have you given any more thought to my offer? Time is short, and... I do not know how long I can stall the Roenalls.~ [NALIA67] */
  IF ~  Global("PlayerHasStronghold","GLOBAL",0)
OR(2)
Class(Player1,FIGHTER_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #40088 /* ~Yes. If you are still willing, I will lend my name to this place as its <PRO_LADYLORD>.~ */ GOTO 93
  IF ~  !Kit(Player1,Blackguard)
OR(2)
!Class(Player1,FIGHTER_ALL)
Global("PlayerHasStronghold","GLOBAL",1)
~ THEN REPLY #40089 /* ~Yes, you are welcome to travel with me and flee the snobbish boors that would spoil you.~ */ GOTO 100
  IF ~~ THEN REPLY #40090 /* ~No, my mind has not changed in regards to this matter.~ */ GOTO 99
END

IF ~~ THEN BEGIN 102 // from: 43.0 65.0 66.0
  SAY #42126 /* ~An old friend? Who's that?~ */
  IF ~~ THEN REPLY #42128 /* ~Her name is Imoen, and she's been taken prisoner by the Cowled Wizards... and I'm not about to leave her to their mercy.~ */ GOTO 103
  IF ~~ THEN REPLY #42130 /* ~That's none of your concern.~ */ GOTO 104
END

IF ~~ THEN BEGIN 103 // from: 102.0
  SAY #42129 /* ~If she needs help, then of course I'm willing to help you find her, if you want me to. But we have to take care of my family's situation first, that's all I ask!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 104 // from: 102.1
  SAY #42131 /* ~Well, if that's your attitude, I don't know how I can help! Just help me with my family's keep first, and we can discuss all that later, okay?~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 105 // from: 100.0
  SAY #42143 /* ~I don't mind a bit of danger, <CHARNAME>. Who's the old friend?~ */
  IF ~~ THEN REPLY #42144 /* ~Her name's Imoen... I grew up with her in Candlekeep, and I'm not about to leave her to those wizards' mercies.~ */ GOTO 106
  IF ~~ THEN REPLY #42145 /* ~That's none of your concern.~ */ GOTO 107
END

IF ~~ THEN BEGIN 106 // from: 105.0
  SAY #42146 /* ~Well, if she's in need of help, I'd be happy to assist you! I think it's a noble cause to help a friend... so let's go, already!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 107 // from: 105.1
  SAY #42147 /* ~Well, if that's your attitude, I don't know how I'll be able to help. I owe you, though, for all the help you've given me, so I'll do all I can.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 108 // from: 56.0
  SAY #47206 /* ~They are nasty, right? I know trolls can only be permanently killed by fire or acid, but those snake things look even meaner. Why would they come here?~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 109 // from: 5.5
  SAY #49218 /* ~But... I have no choice. You are cruel, but I am desperate. Here are 186 gold pieces. It is every copper that I own.~ */
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Korgan")~ THEN REPLY #49219 /* ~Hmph. If that is all that you have... very well. What is the situation?~ */ DO ~GiveGoldForce(186)
SetGlobal("NaliaCash","GLOBAL",1)~ GOTO 50
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Korgan")~ THEN REPLY #49220 /* ~That will not do. I must have 500.~ */ GOTO 8
  IF ~IsValidForPartyDialog("Anomen")~ THEN DO ~GiveGoldForce(186)
SetGlobal("NaliaCash","GLOBAL",1)~ EXTERN ~ANOMENJ~ 255
  IF ~!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Keldorn")~ THEN DO ~GiveGoldForce(186)
SetGlobal("NaliaCash","GLOBAL",1)~ EXTERN ~KELDORJ~ 185
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN DO ~GiveGoldForce(186)
SetGlobal("NaliaCash","GLOBAL",1)~ EXTERN ~JAHEIRAJ~ 448
  IF ~!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 113
END

IF ~~ THEN BEGIN 110 // from: 43.1 65.1 66.1 100.1
  SAY #58704 /* ~I've never heard of him, I think. Well... danger doesn't really scare me. And I know some magic myself anyway. I could be of some help to you.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 111 // from: 55.0
  SAY #59895 /* ~Worse yet, there are some kind of snake creatures with them. I had never seen the like of them before, but I've been sheltered most of my life. ~ */
  IF ~~ THEN GOTO 56
END

IF ~True()~ THEN BEGIN 112 // from:
  SAY #61236 /* ~Hello again, <CHARNAME>. If... if you have need of some help, I would be willing to join with you. There is little for me here, really.~ */
  IF ~~ THEN REPLY #61237 /* ~Certainly, come with me.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #61238 /* ~No, not at this time.~ */ GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.1
  SAY #61239 /* ~I guess I'll wait here then.~ */
  IF ~~ THEN EXIT
END
