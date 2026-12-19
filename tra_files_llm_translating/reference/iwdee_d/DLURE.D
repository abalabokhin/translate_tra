// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLURE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLURE~

IF ~  Global("Master_Quest","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #27225 /* ~Salutations to the travelers. Welcome to Castle Maluradek[Mah-loo-rah-dek]. I am your adversary.~ */
  IF ~~ THEN REPLY #27260 /* ~We have no quarrel with you, spirit.~ */ DO ~SetGlobal("Know_Luremaster","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #27261 /* ~Does the adversary have a name?~ */ DO ~SetGlobal("Know_Luremaster","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #27262 /* ~Stand aside lest I destroy you.~ */ DO ~SetGlobal("Know_Luremaster","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #27263 /* ~I have no time to talk to your kind. Farewell.~ */ DO ~SetGlobal("Know_Luremaster","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27226 /* ~There is the matter of our disagreement.~ */
  IF ~~ THEN REPLY #27264 /* ~Of what disagreement do you speak?~ */ GOTO 2
  IF ~~ THEN REPLY #27265 /* ~Farewell, spirit.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #27231 /* ~At some point, you will come to believe that you should leave the castle. I will resist this course of action with all of my power.~ */
  IF ~~ THEN REPLY #27266 /* ~Why would you do such a thing?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.1 2.0 4.0 4.1 5.0 5.1 5.2
  SAY #27232 /* ~You must enter the lure. You must prove that you are worthy of bearing the mantles of heroes. If you succeed, you will be allowed to leave. If not, you will die here.~ */
  IF ~~ THEN REPLY #27267 /* ~Is this some kind of joke?~ */ GOTO 6
  IF ~~ THEN REPLY #27268 /* ~Very well. We accept your challenge.~ */ GOTO 7
  IF ~~ THEN REPLY #27269 /* ~I have no time to talk to your kind. Farewell.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #27234 /* ~My name is not important. As some say, it is the action, not the actor, who is of principle significance. Your actions in this lure will prove if you are actors of sufficient stature for the roles you are required to play.~ */
  IF ~~ THEN REPLY #27270 /* ~What are you asking us to do?~ */ GOTO 3
  IF ~~ THEN REPLY #27269 /* ~I have no time to talk to your kind. Farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #27235 /* ~There will be time enough for destruction in the days to come. In the meantime, enter the lure and take up my challenge. It is in your best interest, I assure you.~ */
  IF ~~ THEN REPLY #27272 /* ~I think not. I think it is in your best interest to stand aside.~ */ GOTO 3
  IF ~~ THEN REPLY #27270 /* ~What are you asking us to do?~ */ GOTO 3
  IF ~~ THEN REPLY #27269 /* ~I have no time to talk to your kind. Farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #27236 /* ~Some might call it such, but doing so would inject no levity into the matters at hand. Your goal is clear. It is up to you to attain it.~ */
  IF ~~ THEN REPLY #27275 /* ~Can you give us a hint as to what we need to do?~ */ GOTO 7
  IF ~~ THEN REPLY #24061 /* ~Very well.~ */ GOTO 7
  IF ~~ THEN REPLY #27277 /* ~You'll pay for this, spirit.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 3.1 3.2 6.0 6.1 6.2
  SAY #27237 /* ~North, east, south, and west,
In towers four the purgatives rest.
Feed them where the spirits nest,
Or forever here remain, our guest.~ */
  IF ~~ THEN REPLY #27278 /* ~Excuse me?~ */ GOTO 8
  IF ~~ THEN REPLY #27279 /* ~This is ridiculous.~ */ GOTO 8
  IF ~~ THEN REPLY #27280 /* ~Riddles? I traveled this whole distance for riddles?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #27240 /* ~The sun rises, the earth warms,
Four men lie cold, yet no one mourns.
"Leave them be!" the mad lord warns,
and from my work their praise is shorn.~ */
  IF ~~ THEN REPLY #27281 /* ~That makes no sense.~ */ GOTO 9
  IF ~~ THEN REPLY #17803 /* ~I understand.~ */ GOTO 9
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 8.2
  SAY #27242 /* ~Return here when you have completed the task at hand. Only then will you be admitted into these tragic halls.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("csGBrdEx")
AddJournalEntry(27206,QUEST)
~ EXIT
END

IF ~  Global("Master_Quest","GLOBAL",3)
~ THEN BEGIN 10 // from:
  SAY #27602 /* ~Welcome. I must say that I'm pleasantly surprised by your progress.~ */
  IF ~~ THEN REPLY #27284 /* ~Does this mean we can leave?~ */ GOTO 11
  IF ~~ THEN REPLY #27285 /* ~Let us leave.~ */ GOTO 11
  IF ~~ THEN REPLY #27286 /* ~Is there anything else you need from us?~ */ GOTO 12
  IF ~~ THEN REPLY #27287 /* ~Why are you doing this?~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1
  SAY #27244 /* ~No. You may not leave until you have learned the story of what happened here.~ */
  IF ~~ THEN REPLY #27288 /* ~We entered your blasted lure. We put the spirits of the knights to rest. Now why won't you let us go?~ */ GOTO 12
  IF ~~ THEN REPLY #27289 /* ~Will you tell us what happened?~ */ GOTO 13
  IF ~~ THEN REPLY #27290 /* ~I'll find a way out, you'll see.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 10.2 11.0
  SAY #27245 /* ~It is important that you learn what happened here. It is important that I know you are capable of understanding the significance of why I am here.~ */
  IF ~~ THEN REPLY #27291 /* ~Why *are* you here?~ */ GOTO 13
  IF ~~ THEN REPLY #27292 /* ~I don't care about why you are here. I care about how I'm going to get out of here.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 10.3 11.1 12.0
  SAY #27246 /* ~I cannot be the narrator of my own tale. I spent my whole life telling other peoples' stories. The spirits that haunt this place are the ledger upon which my transactions were recorded.~ */
  IF ~~ THEN REPLY #27293 /* ~Where should we begin looking?~ */ GOTO 15
  IF ~~ THEN REPLY #27294 /* ~I'm tired of your games, riddlemaster.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 11.2 12.1 13.1
  SAY #27247 /* ~There is no way out save by my grace. If you attempt to avoid your responsibility as heroes, not only will you fail, you will be no better than the man who penned this tragedy with his cowardice.~ */
  IF ~~ THEN REPLY #27270 /* ~What are you asking us to do?~ */ GOTO 15
  IF ~~ THEN REPLY #27296 /* ~I've heard enough from you. Farewell.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 13.0 14.0 14.1
  SAY #27248 /* ~To understand this shameful tale,
Through princely guards you must prevail.
'Neath unused arms and unstruck mail,
Will you find the coffin's nail.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #27249 /* ~'Round and 'round the sun does fly,
And one man left below will die.
His crime? To make the peasant's eye
Reflect his lord's ignoble lie.~ */
  IF ~~ THEN DO ~SetGlobal("Master_Quest","GLOBAL",4)
StartCutSceneMode()
StartCutScene("csGBrdEx")
AddJournalEntry(27208,QUEST)
EraseJournalEntry(27206)
~ EXIT
END

IF ~  Global("Master_Quest","GLOBAL",4)
~ THEN BEGIN 17 // from:
  SAY #27250 /* ~Now you stand where I once stood. Given enough time, perhaps you will sit where I sat, lay where I laid, and die where I died. However, unlike me, you will have the benefit of your hands and your voice in your final days.~ */
  IF ~~ THEN REPLY #27297 /* ~I have no intention of dying here. What is your next riddle, bard?~ */ GOTO 18
  IF ~~ THEN REPLY #27298 /* ~We'll see about that.~ */ GOTO 19
  IF ~~ THEN REPLY #27299 /* ~I've grown tired of your riddles.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.2
  SAY #27251 /* ~There is no riddle here. There is simply a choice. You can stay in this dungeon until you die of starvation, or you can try to find a way out.~ */
  IF ~~ THEN REPLY #27300 /* ~What kind of a choice is that?~ */ GOTO 20
  IF ~~ THEN REPLY #27277 /* ~You'll pay for this, spirit.~ */ GOTO 20
  IF ~~ THEN REPLY #27302 /* ~I have nothing more to say to you.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #27252 /* ~So we shall. While I cannot say that I am optimistic about your chances, I am less pessimistic than I have been about anyone else.~ */
  IF ~~ THEN REPLY #27277 /* ~You'll pay for this, spirit.~ */ GOTO 20
  IF ~~ THEN REPLY #27302 /* ~I have nothing more to say to you.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 18.0 18.1 18.2 19.0 19.1
  SAY #27253 /* ~Your host was held unjustly while
The lord so full of wrath and guile
Demanded that this bard should style
A tale to make his people smile.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #27254 /* ~Suffer not your host's cruel doom,
Use your time to flee his room.
Shadowed dogs lurk in the gloom,
And weave escape upon their loom.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #27255 /* ~If we chance to meet once more,
Your host will have a gift in store.
Defeat our shades in righteous war,
And we shall haunt this place no more.~ */
  IF ~~ THEN DO ~SetGlobal("Master_Quest","GLOBAL",5)
StartCutSceneMode()
StartCutScene("duDClose")
AddJournalEntry(27209,QUEST)
EraseJournalEntry(27208)
~ EXIT
END

IF ~  Global("Master_Quest","GLOBAL",5)
~ THEN BEGIN 23 // from:
  SAY #27256 /* ~Time and time again, you have proven to exceed the castle's previous guests in both bravery and wits. Not only that, but you escaped death in the miserable dungeons where I perished so many decades ago.~ */
  IF ~~ THEN REPLY #27305 /* ~May we go now?~ */ GOTO 24
  IF ~~ THEN REPLY #27306 /* ~That's right, we did. Let us go.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1
  SAY #27257 /* ~Before you go, I would have you perform one final service for the residents of this castle.~ */
  IF ~~ THEN REPLY #27307 /* ~What is that?~ */ GOTO 25
  IF ~~ THEN REPLY #27308 /* ~I'm not doing anything more for you. Let us go!~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0 24.1
  SAY #27258 /* ~Put our spirits to rest. Rid this castle of its specters in a battle worthy of a master poet's pen. After all I have put you through, it is only fitting that you now have a chance to strike back at those who have maligned you. We salute your bravery, heroes.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #27259 /* ~To arms!~ */
  IF ~~ THEN DO ~SetGlobal("Master_Quest","GLOBAL",6)
Enemy()
~ EXIT
END

IF ~  Global("Master_Quest","GLOBAL",6)
~ THEN BEGIN 27 // from:
  SAY #27603 /* ~At last... I am vanquished. I have waited long for this day. I am glad that it is by your hand that I perish for all time.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #27243 /* ~You have proven to be more resourceful and fit for survival than any of the hundreds that have come before. You have demonstrated courage and wit where others cowered and yowled in frustration.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #27605 /* ~Your perseverance and strength of arms has allowed you to prevail where others found only death and defeat. You are a shining light in a dark and frightening world filled with terrible beasts and faceless evils.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #27606 /* ~It is the deeds such as yours—the deeds of heroes—that shall inspire the hearts and minds of generations to come. Take care that your deeds are not forgotten. For it is the doom of man that he forgets.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #27607 /* ~Farewell... heroes.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("duLurBye")
~ EXIT
END
