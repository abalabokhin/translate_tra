// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DACCALIA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DACCALIA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #186 /* ~Hello. My name is Accalia. I'm an initiate here at the temple of Tempus. I help Everard maintain the temple armory and perform rituals.~ */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40780 /* ~Well met, Accalia. I'm <GABBER>. You're an initiate in the Tempuran faith, just like me, eh? I didn't realize that the Lord of Battles was so popular up here.~ */ GOTO 1
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40781 /* ~Greetings, Accalia. Rituals, you say? What kind of rituals are celebrated by the Northern temples?~ */ GOTO 19
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #205 /* ~Well met, Accalia. I'm <GABBER>. You're an initiate in the Tempuran faith, eh? I didn't realize that the Lord of Battles was so popular up here.~ */ GOTO 1
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #206 /* ~Greetings, Accalia. Rituals, you say? What kind of rituals?~ */ GOTO 2
  IF ~~ THEN REPLY #207 /* ~Well met, Accalia, but I have to go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #187 /* ~Tempus is revered a great deal by the barbarian tribes up here. They call him "Tempos." We immigrants see a lot of conflict and violence in these parts, and people want to make sense out of it all.~ */
  IF ~~ THEN REPLY #208 /* ~Barbarian tribes? How do they feel about the Ten Towns being here?~ */ GOTO 3
  IF ~~ THEN REPLY #209 /* ~And what sense *can* be made out of it all?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,PALADIN)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #210 /* ~I suppose you could make sense out it, but why not seek a spiritual anchor for hope instead of a gloomy explanation about mankind's warlike nature?~ */ GOTO 5
  IF ~  Global("Accalia_Immigrant","GLOBAL",0)
~ THEN REPLY #211 /* ~You said, "We immigrants." Where are you from?~ */ DO ~SetGlobal("Accalia_Immigrant","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #212 /* ~This is a harsh realm indeed. I must take my leave now. Farewell, Accalia.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3 13.0 17.0 19.0 21.0
  SAY #188 /* ~We celebrate the Feast of the Moon in remembrance of the battle dead. We also sing the Song of the Sword at least once a tenday. Because of the church's close proximity to the site of so many great battles, our congregation also has local celebrations to remember all of the mighty conflicts that have raged across Icewind Dale. The most important daily ceremonies are the Feast of Heroes at highsun and the Song for the Fallen at sunset.~ */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40782 /* ~It's good to see our rituals maintained this far north. What local battles do you celebrate?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",1)
~ GOTO 8
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC)
~ THEN REPLY #217 /* ~Aren't ceremonies for the dead more important for the church of Myrkul?~ */ GOTO 7
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_MAGE)
~ THEN REPLY #218 /* ~Aren't ceremonies for the dead more important for the church of Myrkul?~ */ GOTO 7
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_RANGER)
~ THEN REPLY #219 /* ~Aren't ceremonies for the dead more important for the church of Myrkul?~ */ GOTO 7
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,CLERIC_THIEF)
~ THEN REPLY #220 /* ~Aren't ceremonies for the dead more important for the church of Myrkul?~ */ GOTO 7
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,FIGHTER_CLERIC)
~ THEN REPLY #221 /* ~Aren't ceremonies for the dead more important for the church of Myrkul?~ */ GOTO 7
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
Class(LastTalkedToBy,FIGHTER_MAGE_CLERIC)
~ THEN REPLY #222 /* ~Aren't ceremonies for the dead more important for the church of Myrkul?~ */ GOTO 7
  IF ~~ THEN REPLY #223 /* ~What local battles do you celebrate?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",1)
~ GOTO 8
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #224 /* ~What are the "Feast of Heroes" and the "Song for the Fallen"?~ */ GOTO 9
  IF ~~ THEN REPLY #225 /* ~That's interesting. It was nice speaking with you, Accalia, but I must be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 6.0 15.0 17.2 21.1
  SAY #189 /* ~It changes from season to season, from year to year... like all things. They are mistrustful of us immigrants and often view our settlements here as an intrusion on their land. Sometimes they trade with us, sometimes they war with us.~ */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40783 /* ~Don't the barbarians worship as we do? Is there not common ground to build upon our shared faith?~ */ GOTO 20
  IF ~~ THEN REPLY #226 /* ~Sounds like a love-hate relationship. At least they don't try to kill you *all* the time.~ */ GOTO 10
  IF ~~ THEN REPLY #228 /* ~Bah! Some civilized nation should come up here and smash the life out of those impudent barbarians. How do they expect progress to be made? By sitting on the tundra and beating on a stupid drum?~ */ DO ~IncrementGlobal("Evil_Accalia_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 11
  IF ~  OR(2)
Class(LastTalkedToBy,DRUID)
Class(LastTalkedToBy,FIGHTER_DRUID)
~ THEN REPLY #230 /* ~I suppose it is their nature to see the immigrants as a threat to their way of life. The tribes' anger is probably more out of cultural isolation than any actual threat.~ */ GOTO 10
  IF ~  OR(2)
Class(LastTalkedToBy,RANGER)
Class(LastTalkedToBy,CLERIC_RANGER)
~ THEN REPLY #233 /* ~I suppose it is their nature to see the immigrants as a threat to their way of life. The tribes' anger is probably more out of cultural isolation than any actual threat.~ */ GOTO 10
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #236 /* ~And well they should. You people treat this land like garbage! Why, this very temple is an affront to the pristine beauty of the Spine of the World.~ */ GOTO 12
  IF ~  Global("Accalia_Immigrant","GLOBAL",0)
~ THEN REPLY #237 /* ~You said "us immigrants." Where are you from?~ */ DO ~SetGlobal("Accalia_Immigrant","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #242 /* ~This seems to be a dangerous place to live. I must be going now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 10.1 16.1 20.1
  SAY #190 /* ~It is actually part of a simple truth that we Tempurans believe. Conflict is all around us. Every man and woman has something that he or she believes in, which he or she will die to promote or preserve. Tempus tells us that we should live for something of importance. If we kill, if we die... the same. We preach that conflict and war are vital to mankind's existence.~ */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40784 /* ~I know the tenets of our faith well. Conflict is part of the natural order.~ */ GOTO 13
  IF ~~ THEN REPLY #245 /* ~I agree. Even if we don't like the fact that it's happening, conflict is pretty inevitable in life.~ */ GOTO 13
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #247 /* ~What a joke. I can't believe you're actually serious. War isn't vital to our existence. How about things like love and tolerance? How do those fit into Tempus's plan? Some theory you got there.~ */ GOTO 14
  IF ~~ THEN REPLY #250 /* ~That's something to think about. I must be going now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #191 /* ~The point is that it's not "gloomy." It's not an end unto itself. Conflict, war—they are the means to an end. Tempus does not determine the merit of a cause. He simply measures the valor and dedication of those who are brave enough to fight, kill and die for what they believe in.~ */
  IF ~~ THEN REPLY #253 /* ~Hmm. That seems like a rather empty philosophy. I'd much rather belong to a religion that stands for something of moral significance.~ */ GOTO 15
  IF ~~ THEN REPLY #254 /* ~You do have a point. I suppose I do practice what you preach. The battle between good and evil is as old as Abeir-Toril itself. However, I cannot revere conflict itself. Even if I rely on war to accomplish my goals, I certainly do not cherish the activity.~ */ GOTO 15
  IF ~~ THEN REPLY #324 /* ~An interesting viewpoint. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.3 3.6 10.0 15.1 20.0
  SAY #192 /* ~I am originally from Neverwinter. I came here to aid Battlelord Everard when the former Warpriest, Renfeld, was killed in a battle against the barbarians near Bryn Shander.~ */
  IF ~~ THEN REPLY #258 /* ~Ouch. I guess those barbarians really don't like the immigrants too much.~ */ GOTO 3
  IF ~  Global("Jered_Stone","GLOBAL",1)
~ THEN REPLY #259 /* ~What's Everard like?~ */ GOTO 16
  IF ~~ THEN REPLY #262 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1 2.2 2.3 2.4 2.5 2.6
  SAY #193 /* ~True, the church of Myrkul does perform ceremonies for the dead, but that foul god does them no honor. Tempus holds a special place in his heart for those who have died in battle, showing valor and passion. We celebrate their deaths to show respect for a life given to battle.~ */
  IF ~~ THEN REPLY #263 /* ~I see. What local battles do you celebrate?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #264 /* ~How pathetic. Holding a celebration for those who have thrown away their lives... that's just stupid.~ */ GOTO 12
  IF ~~ THEN REPLY #265 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0 2.7 7.0 9.0
  SAY #194 /* ~We celebrate the Battle of Jerrod's Stone. I'd tell you more about it, but Everard prefers that any questions about it be directed to him... he has somewhat of a different perspective on the teachings than most. Ask him about it if you see him.~ */
  IF ~~ THEN REPLY #266 /* ~How about the Feast of Heroes and Song for the Fallen?~ */ GOTO 9
  IF ~~ THEN REPLY #272 /* ~What's Everard like?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",1)
~ GOTO 16
  IF ~~ THEN REPLY #273 /* ~Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.8 8.0
  SAY #195 /* ~They're pretty straightforward. The Feast of Heroes is a meal that we eat at highsun. During it, we remember the final meal which each warrior eats before he or she enters mortal battle. The Song for the Fallen is a dirge that we sing at sunset as a daily memorial for those who have died in battle.~ */
  IF ~~ THEN REPLY #274 /* ~Interesting. What local battles do you celebrate?~ */ DO ~SetGlobal("Jered_Stone","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #276 /* ~Thank you. I must take my leave now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1 3.3 3.4
  SAY #196 /* ~It is just part of our daily routine. We know that the barbarians are just a few peaks away and we immigrants understand the danger that they bring into our lives.~ */
  IF ~  Global("Accalia_Immigrant","GLOBAL",0)
~ THEN REPLY #278 /* ~You said "we immigrants." Where are you from?~ */ DO ~SetGlobal("Accalia_Immigrant","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #280 /* ~It seems almost pointless to live in such harsh conditions. Aren't people afraid?~ */ GOTO 4
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.2
  SAY #197 /* ~That is exceptionally rude. We are different from the barbarians, but they are honorable people who brave extremely harsh conditions and live proud lives. I do not believe we have anything more to discuss. Good day.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("Accalia_Jerk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 3.5 7.1
  SAY #198 /* ~This temple is a symbol of the endurance of mankind in the face of adversity. I will not have you insult my people or my faith again. Try it and I'll crack your blasphemous head against the corner of the nearest building. Believe me, people here wouldn't criticize me for doing it if I told them what you just said. Good day.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("Accalia_Jerk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 4.0 4.1
  SAY #199 /* ~Exactly. That is why we Easthaveners practice the Tempuran faith and perform the rituals of the Lord of Battles.~ */
  IF ~~ THEN REPLY #293 /* ~What rituals do you perform?~ */ GOTO 2
  IF ~~ THEN REPLY #296 /* ~I understand now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 4.2
  SAY #200 /* ~Thank you for starting an argument with me. You have proven my point admirably. Good day... idiot.~ */
  IF ~~ THEN REPLY #298 /* ~Farewell.~ */ DO ~SetGlobal("Accalia_Jerk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 5.0 5.1
  SAY #201 /* ~We all must seek our own paths through life. I have chosen the path of the warrior, walking in the bloody footsteps of the Lord of Battles. As a woman, it is difficult to do at times, especially since I am a foreigner to this land. The native barbarians do not believe that foreigners understand what "Tempos" really stands for, and they certainly don't believe that women can be his champions or representatives on Toril. Perhaps someday this will change.~ */
  IF ~~ THEN REPLY #301 /* ~How do the barbarians feel about the Ten Towns being here?~ */ GOTO 3
  IF ~~ THEN REPLY #306 /* ~Where are you from?~ */ GOTO 6
  IF ~~ THEN REPLY #308 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 6.1 8.1 17.1
  SAY #202 /* ~Everard... well, Everard is still adjusting to his position here. I think he'd much rather still be serving Tempus on the front lines, but his duty is to guard this holy site—the site of Jerrod's Stone. You should ask him about it; he knows more of the tale than I do.~ */
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40785 /* ~Everard is new to the Order of the Broken Blade?~ */ GOTO 21
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #312 /* ~Everard is both a warrior and a priest? How does that fit into the Tempuran faith?~ */ GOTO 4
  IF ~~ THEN REPLY #314 /* ~Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Accalia_Jerk","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #203 /* ~Hello again. Can I help you with something?~ */
  IF ~~ THEN REPLY #315 /* ~Could you tell me about the Tempuran rituals?~ */ GOTO 2
  IF ~~ THEN REPLY #316 /* ~Can you tell me about the high priest of the temple of Tempus?~ */ GOTO 16
  IF ~~ THEN REPLY #317 /* ~Can you tell me about the barbarian tribes?~ */ GOTO 3
  IF ~~ THEN REPLY #318 /* ~Farewell, Accalia.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Accalia_Jerk ","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #204 /* ~Well, well. It's you again. Why are you bothering me? I have nothing to say to you.~ */
  IF ~~ THEN REPLY #320 /* ~Farewell, Accalia.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 0.1
  SAY #40786 /* ~Our rituals are not much different than the rest of the order.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 20 // from: 3.0
  SAY #40787 /* ~The barbarians know him as "Tempos", and just that difference is a source of mistrust in itself. The native barbarians do not believe that foreigners understand what "Tempos" really stands for. We know that the barbarians are just a few peaks away and we immigrants understand the danger that they bring into our lives.~ */
  IF ~  Global("Accalia_Immigrant","GLOBAL",0)
~ THEN REPLY #278 /* ~You said "we immigrants." Where are you from?~ */ DO ~SetGlobal("Accalia_Immigrant","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #280 /* ~It seems almost pointless to live in such harsh conditions. Aren't people afraid?~ */ GOTO 4
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 16.0
  SAY #40788 /* ~Yes. Like many of our faith, Everard has seen his share of battles, and of battle-wounds, and now his place is here.~ */
  IF ~~ THEN REPLY #315 /* ~Could you tell me about the Tempuran rituals?~ */ GOTO 2
  IF ~~ THEN REPLY #317 /* ~Can you tell me about the barbarian tribes?~ */ GOTO 3
  IF ~~ THEN REPLY #318 /* ~Farewell, Accalia.~ */ EXIT
END
