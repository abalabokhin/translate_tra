// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDENAINI.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDENAINI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8248 /* ~I will not permit you to desecrate this tower! Stay away! I... I... don't want to fight you! Just leave!~ */
  IF ~~ THEN REPLY #8249 /* ~Calm down. We have no intention of desecrating this tower. Tell me—who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #8250 /* ~You'll haunt this place no more, spirit! Time to send you back to your realm!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #8251 /* ~We will do as you ask and leave.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8252 /* ~My... My name is Denaini. I am a priestess of the Hand. Er... what used to be the Hand. As you can see, there isn't much left of it. And what remains is a horrid travesty of what we once held sacred.~ */
  IF ~~ THEN REPLY #8253 /* ~What happened to the Hand?~ */ GOTO 2
  IF ~~ THEN REPLY #8256 /* ~You're a priestess?~ */ GOTO 11
  IF ~~ THEN REPLY #8257 /* ~I will see what remains for myself. Farewell, priestess.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 5.1 6.1 8.1 9.1 13.2 16.0 17.0
  SAY #8258 /* ~The Hand of the Seldarine was once a proud achievement of the Ar'Tel'Quessir. Out of the raw harshness of the cold, we carved a beautiful elven citadel where we prospered for many centuries. During that time, we were in constant war with the dark horde that plagued the area. In the end, the dark horde began to overwhelm us and in a desperate plan to save what was left, Larrel cast the mythal that cursed us all.~ */
  IF ~~ THEN REPLY #8259 /* ~What can you tell me about Larrel and the mythal?~ */ GOTO 3
  IF ~~ THEN REPLY #8263 /* ~Tell me about yourself.~ */ GOTO 11
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 12.0
  SAY #8265 /* ~Larrel was our leader, one of the most respected wizards of the Hand. He was the one responsible for building the Hand of the Seldarine centuries ago. After its creation, the Ar'Tel'Quessir lived in a state of growth and prosperity. Turning the surrounding area into fertile lands and crafting magical items of exceptional power, we made a proud monument to the elven way of life.~ */
  IF ~~ THEN REPLY #8266 /* ~Then what happened?~ */ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8268 /* ~Soon after, we found ourselves in a war with the dark horde. Vicious orcs and goblins who wanted nothing more than to destroy everything we held dear! The war with them raged for many decades. Towards the end, the dark horde was beginning to overrun us. Desperate, Larrel cast the mythal in hopes of bringing us salvation. Instead, he brought annihilation.~ */
  IF ~~ THEN REPLY #8269 /* ~Mythal? Is that some sort of enchantment?~ */ GOTO 5
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #8271 /* ~The mythal is a powerful spell from ancient and almost forgotten elven lore. It creates a living force that embodies the area it is cast on. Sustaining itself on the natural processes of the environment, it can be bestowed with powers to enhance its protective nature.~ */
  IF ~~ THEN REPLY #8272 /* ~And the mythal was intended to protect the Hand from the horde?~ */ GOTO 6
  IF ~~ THEN REPLY #8273 /* ~I see. Can you tell me more about the Hand itself?~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8275 /* ~Yes. When we faced the grim reality that we were losing, we had to buy time to receive reinforcements from our brothers and sisters in the south. Larrel devised a desperate plan to save us. He intended to lay a mythal down on the Hand that would prevent any of the dark horde from entering.~ */
  IF ~~ THEN REPLY #8276 /* ~What happened then?~ */ GOTO 8
  IF ~~ THEN REPLY #8273 /* ~I see. Can you tell me more about the Hand itself?~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #8279 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #8280 /* ~Even with our swords striking swift and our arrows hitting true, our defenses were being breached. We held out for a week before our last line of defense was broken. As the dark horde began ascending our towers and cutting down the last of the elven defenders, a shroud of light engulfed the Hand. We had succeeded in buying Larrel time with our lives. The mythal had been cast.~ */
  IF ~~ THEN REPLY #8281 /* ~What went wrong?~ */ GOTO 9
  IF ~~ THEN REPLY #8273 /* ~I see. Can you tell me more about the Hand itself?~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8284 /* ~At the time, we thought Larrel had released our salvation. Instead, he damned us all. Something went terribly wrong with the spell—every living thing in the surrounding land and inside the Hand itself was drained of its life essence, almost to the point of death. Our people and our attackers became as shades, driven mad by the life that was taken from them. Even worse, the energies of the mythal took those who had died and brought them back as undead.~ */
  IF ~~ THEN REPLY #8285 /* ~You say all living things were driven mad when they became shades, yet you can still speak to me. Why?~ */ DO ~AddJournalEntry(14409,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #8273 /* ~I see. Can you tell me more about the Hand itself?~ */ GOTO 2
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #8289 /* ~A few of us maintained our sanity and some semblance of who we were. Cursed, as we are powerless to do anything to change it or to put any of our brothers and sisters to proper rest.~ */
  IF ~~ THEN REPLY #8290 /* ~A sad tale indeed, Denaini. Could you speak of your time here as a priestess?~ */ GOTO 11
  IF ~~ THEN REPLY #8292 /* ~I grieve for your pain, Denaini. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.1 2.1 10.0 13.3 16.1 17.1
  SAY #8296 /* ~I was one of the younger acolytes of the Hand. During the days when the Hand was still in its glory, I spent most of my time here. As you can see, this level of Solonor Tower was our shrine to our gods. Here is where the elves of the Hand spent some of their free time worshipping.~ */
  IF ~  Global("PriestsQuest","GLOBAL",0)
~ THEN REPLY #8297 /* ~What of the other priests in this tower?~ */ GOTO 12
  IF ~  Global("HolyWaterGiven","GLOBAL",0)
~ THEN REPLY #8298 /* ~Tell me more of this elven shrine.~ */ DO ~SetGlobal("HolyWaterQuestGiven","GLOBAL",1)
AddJournalEntry(14410,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #8300 /* ~As with everyone in the Hand when Larrel cast the mythal, we were drained of our life essence and transformed into this blasphemous state of existence. Except for myself, the priests now haunt the upper levels of Solonor Tower completely void of soul and consciousness. They are condemned to live this way unless... unless someone can put them to rest.~ */
  IF ~~ THEN REPLY #8301 /* ~I'd like to hear more about Larrel and the mythal.~ */ GOTO 3
  IF ~~ THEN REPLY #8303 /* ~You're asking me to kill the priests?~ */ DO ~SetGlobal("PriestsQuest","GLOBAL",1)
~ GOTO 13
  IF ~  GlobalGT("PriestsDead","GLOBAL",24)
~ THEN REPLY #19624 /* ~I have already done what you ask. The priests have been laid to rest.~ */ DO ~SetGlobal("PriestsQuest","GLOBAL",2)
AddJournalEntry(14412,QUEST_DONE)
EraseJournalEntry(15469)
~ EXIT
  IF ~~ THEN REPLY #8304 /* ~I'm not sure I like where this is going. We will speak later, Denaini.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #8305 /* ~You would *not* be killing them—they are already dead! Please, I beg you—I would do it myself if I could. In this ghastly form, I am powerless to bring them peace. All I ask is that you grant them the eternal rest they deserve after being condemned for so long.~ */
  IF ~~ THEN REPLY #8306 /* ~They must be laid to proper rest. I will do as you ask.~ */ DO ~AddJournalEntry(15469,QUEST)
~ GOTO 14
  IF ~~ THEN REPLY #8307 /* ~Perhaps I can be persuaded with a reward of some sort?~ */ DO ~AddJournalEntry(15469,QUEST)
~ GOTO 15
  IF ~~ THEN REPLY #8308 /* ~It sounds rather grim. Give me some time to think about it. In the meantime, can you tell me more about the Hand?~ */ DO ~AddJournalEntry(15469,QUEST)
~ GOTO 2
  IF ~~ THEN REPLY #8309 /* ~I will need some time to decide. I'd like to hear more about your duties in the Hand.~ */ DO ~AddJournalEntry(15469,QUEST)
~ GOTO 11
  IF ~~ THEN REPLY #8310 /* ~I will think about it. Farewell, Denaini.~ */ DO ~AddJournalEntry(15469,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #8311 /* ~Thank you for listening to my desperate plea. Please make it as quick and painless as possible. Return to me when it is done.~ */
  IF ~~ THEN REPLY #8312 /* ~I will return, Denaini.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #8313 /* ~If all you seek is a few magic trinkets, then you will have them. Just please end their suffering. When you have finished, return to me, and I will reward you.~ */
  IF ~~ THEN REPLY #8314 /* ~We have a deal then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.1
  SAY #8315 /* ~In its former glory, this shrine was a monument to our elven gods. The statues and adornment pools were built by our most talented artisans. Flowers blossomed year round in the small garden. We had a simple ritual where we would take a flower from the garden and place it in one of the adornment pools as an offering for our prayer. As you can see, these same pools are not even fit to look at anymore. Until I can find some holy water to purify the pools, they will remain this way.~ */
  IF ~~ THEN REPLY #8316 /* ~I would like to hear more about the Hand.~ */ GOTO 2
  IF ~~ THEN REPLY #8317 /* ~Can you tell me more about yourself and your duties?~ */ GOTO 11
  IF ~~ THEN REPLY #8318 /* ~I will see what I can do, Denaini. Take care.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 17 // from:
  SAY #8319 /* ~You have returned. What is it you wish?~ */
  IF ~~ THEN REPLY #8320 /* ~I'd like to ask you about the Severed Hand.~ */ GOTO 2
  IF ~~ THEN REPLY #8321 /* ~Can you tell me about yourself and your duties?~ */ GOTO 11
  IF ~  PartyHasItem("HOLYWAT")
Global("HolyWaterGiven","GLOBAL",0)
Global("HolyWaterQuestGiven","GLOBAL",1)
~ THEN REPLY #8322 /* ~I have brought some holy water to purify the pools.~ */ DO ~TakePartyItem("HOLYWAT")
AddJournalEntry(14411,QUEST_DONE)
EraseJournalEntry(14410)
~ GOTO 18
  IF ~  GlobalGT("PriestsDead","GLOBAL",24)
Global("PriestsQuest","GLOBAL",1)
~ THEN REPLY #8323 /* ~I have done as you asked. The priests have been laid to rest.~ */ DO ~SetGlobal("PriestsQuest","GLOBAL",2)
AddJournalEntry(14412,QUEST_DONE)
EraseJournalEntry(15469)
~ GOTO 19
  IF ~~ THEN REPLY #8324 /* ~Just visiting. Farewell, Denaini.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #8325 /* ~You have brought holy water! With this, I can purify the pools and restore some glory to this place of beauty. I know it's not much, but please—take this as thanks.~ */
  IF ~~ THEN REPLY #8326 /* ~Farewell, Denaini.~ */ DO ~AddXP2DA("Level_8_Hard")
DisplayStringNoNameDlg(Myself,8139)
SetGlobal("HolyWaterGiven","GLOBAL",1)
SetGlobal("Restore5201","GLOBAL",1)
GiveItemCreate("HELMSUN",LastTalkedToBy,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.3
  SAY #8328 /* ~I thank you. You do not know how much this means to me. The priests of Seldarine's Hand now know peace and can go to the afterlife. May this help you in your cause.~ */
  IF ~~ THEN REPLY #8329 /* ~May you find peace, Denaini. Farewell.~ */ DO ~AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,14413)
GiveItemCreate("SLINGED",LastTalkedToBy,0,0,0)
~ EXIT
END
