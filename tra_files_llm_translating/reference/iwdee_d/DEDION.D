// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DEDION.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEDION~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 17 19 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21525 /* ~Greetings, adventurers. I am... *cough* Edion. What brings you to the Burial Isle?~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",4)
~ THEN REPLY #21526 /* ~I am looking for a barbarian shaman named Hjollder. Have you seen him?~ */ GOTO 1
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",4)
~ THEN REPLY #21527 /* ~I am looking for someone... what are you doing on this island?~ */ GOTO 2
  IF ~~ THEN REPLY #21528 /* ~What's wrong? Are you sick?~ */ GOTO 18
  IF ~~ THEN REPLY #21529 /* ~Before I tell you anything, I want to know who *you* are.~ */ GOTO 2
  IF ~~ THEN REPLY #21530 /* ~My tasks are my concern. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21531 /* ~I am afraid not. Sorry to... *cough* disappoint you. A few nights ago, I did see a small boat land on the northeast tip of the island, but I do not know who was... *cough* in it.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21528 /* ~What's wrong? Are you sick?~ */ GOTO 18
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #21533 /* ~Although I sense no evil in your soul, your aura appears tainted with some sort of dark magic.~ */ GOTO 18
  IF ~~ THEN REPLY #21534 /* ~Thanks anyway. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3 1.0
  SAY #21535 /* ~My name is Edion Caradoc. I live here on this... *cough* island. I am a fisherman.~ */
  IF ~  CheckStatGT(LastTalkedToBy,12,INT)
~ THEN REPLY #21536 /* ~You seem to be more than a fisherman, Edion.~ */ DO ~SetGlobal("Know_Edion","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #21528 /* ~What's wrong? Are you sick?~ */ DO ~SetGlobal("Know_Edion","GLOBAL",1)
~ GOTO 3
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #21533 /* ~Although I sense no evil in your soul, your aura appears tainted with some sort of dark magic.~ */ DO ~SetGlobal("Know_Edion","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #21539 /* ~Well met, Edion, but I must be leaving. Farewell.~ */ DO ~SetGlobal("Know_Edion","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.2
  SAY #21540 /* ~Most perceptive. Yes, I am ill. *cough* *cough* It's been bothering me for about a year now, but it will end soon.~ */
  IF ~~ THEN REPLY #21541 /* ~"End soon"? What do you mean?~ */ GOTO 4
  IF ~  CheckStatGT(LastTalkedToBy,12,INT)
~ THEN REPLY #21536 /* ~You seem to be more than a fisherman, Edion.~ */ DO ~SetGlobal("Know_Edion","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0 3.1 16.0 18.0 29.0
  SAY #21544 /* ~*cough* I was once a wizard... a necromancer. I was the ally of knights and kings in a nation far to the south. I was a part of many great and horrible adventures. That... *cough* that seems so long ago, now.~ */
  IF ~~ THEN REPLY #21545 /* ~What happened?~ */ DO ~SetGlobal("Know_Edion_Wizard","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #21547 /* ~Three years ago, I was part of a struggle to protect Tethyr from a bleak cabal of... *cough* wizards and murderous thugs. Individually, they were not powerful. However, they were well organized and had access to devastating magical rituals.~ */
  IF ~~ THEN REPLY #21548 /* ~What kind of rituals?~ */ GOTO 6
  IF ~~ THEN REPLY #21549 /* ~Interesting, but I have to leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #21550 /* ~The most powerful of these rituals was a ceremony that involved dozens of blood sacrifices and... *cough* days of arcane observances. They performed this ritual to eliminate me, the most direct threat to their ascendancy.~ */
  IF ~~ THEN REPLY #21551 /* ~What was the result?~ */ GOTO 7
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #21553 /* ~I am infected by negative... *cough* *cough* energy, and there is no way to be rid of it short of divine intervention. Casting spells quickens the pace of the disease, causing... *cough* pain, rage, and eventually, death.~ */
  IF ~~ THEN REPLY #21554 /* ~There isn't *any* way to cure the disease?~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #21555 /* ~You're a necromancer, correct? Why not undergo the procedure to become a lich?~ */ GOTO 9
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #21555 /* ~You're a necromancer, correct? Why not undergo the procedure to become a lich?~ */ GOTO 9
  IF ~~ THEN REPLY #21557 /* ~I'm sorry to hear that, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #21558 /* ~Only a deity has the power to cure my ailment. However, I am content to simply live out the rest of my days on this isle. The fish are... *cough* plentiful, the visitors are not, and it is a quiet place to die. Few men could ask for more at the end of their days.~ */
  IF ~~ THEN REPLY #21559 /* ~So you're just going to let yourself die?~ */ GOTO 10
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #21555 /* ~You're a necromancer, correct? Why not undergo the procedure to become a lich?~ */ GOTO 9
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #21555 /* ~You're a necromancer, correct? Why not undergo the procedure to become a lich?~ */ GOTO 9
  IF ~~ THEN REPLY #21562 /* ~Farewell, Edion.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 7.2 8.1 8.2
  SAY #21563 /* ~No, my friend... *cough* I cannot do that. I have spent my entire life manipulating the line between this world and the next. It is time for me to cross over that line. Death is the only antidote for my condition.~ */
  IF ~~ THEN REPLY #21564 /* ~So you're just going to let yourself die?~ */ GOTO 10
  IF ~~ THEN REPLY #21565 /* ~You must have collected many magic items over the years, Edion. Would you be willing to part with any of them?~ */ GOTO 11
  IF ~~ THEN REPLY #21566 /* ~You must have quite a hoard of magic items hidden on this island. Why don't you hand them over?~ */ GOTO 12
  IF ~~ THEN REPLY #21567 /* ~What do you know about this island?~ */ GOTO 13
  IF ~~ THEN REPLY #21568 /* ~Very well. I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0
  SAY #21569 /* ~Death is change, but... *cough* it is not the end. Every man is responsible for his own life. I choose to let mine run its course. Do not worry about me. There are far more fish in this lake than there are sunsets left in my life.~ */
  IF ~~ THEN REPLY #21565 /* ~You must have collected many magic items over the years, Edion. Would you be willing to part with any of them?~ */ GOTO 11
  IF ~~ THEN REPLY #21566 /* ~You must have quite a hoard of magic items hidden on this island. Why don't you hand them over?~ */ GOTO 12
  IF ~~ THEN REPLY #21567 /* ~What do you know about this island?~ */ GOTO 13
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1 10.0 14.1 15.0 16.2 29.2
  SAY #21573 /* ~Yes, but I am far more... *cough* interested in buying magical weapons and armor than selling my magic items. The spirits on this island appreciate gifts in the form of a fine sword or a stout suit of armor.~ */
  IF ~~ THEN REPLY #21574 /* ~Very well, let me see what you have.~ */ DO ~StartStore("Edion",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21575 /* ~I'm not interested in *buying* your items, Edion. Give them to me.~ */ GOTO 12
  IF ~~ THEN REPLY #21576 /* ~"The spirits on this island"? What do you know of them?~ */ GOTO 13
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2 10.1 11.1
  SAY #21578 /* ~*cough* *cough* If you think I am going to just hand over these items to you, you must think that stupidity is part of my condition.~ */
  IF ~~ THEN REPLY #21579 /* ~Fine. Let me see what you have for sale.~ */ DO ~StartStore("Edion",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21580 /* ~If I can't persuade you to give me the items, I'll just have to use force. Farewell, Edion.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #21581 /* ~Hmm. Very well. What do you know about this island, Edion?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 9.3 10.2 11.2 12.2 16.1 29.1
  SAY #21582 /* ~Well... *cough* the barbarians use this island to bury their heroes and chieftains. Most of them are buried... *cough* underground, but eventually, they ran out of room and they occasionally bury their heroes on the surface.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #21583 /* ~Recently, something happened on the island that angered the spirits. I believe it was caused by the appearance of an evil spirit on the island, but I cannot say for certain.~ */
  IF ~~ THEN REPLY #21584 /* ~Is there anything that can be done to pacify the spirits?~ */ GOTO 15
  IF ~~ THEN REPLY #21585 /* ~Do you have any magic items hidden away that you would be willing to sell?~ */ GOTO 11
  IF ~~ THEN REPLY #21586 /* ~Thank you for your help. Farewell, Edion.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #21587 /* ~It is possible, but I... *cough* *cough* doubt it. The barbarians have very strong beliefs about sanctity. Once something or someone is "tainted" in their eyes, it is hard for it to be redeemed.~ */
  IF ~~ THEN REPLY #21585 /* ~Do you have any magic items hidden away that you would be willing to sell?~ */ GOTO 11
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 17 19 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 16 // from:
  SAY #21592 /* ~Welcome back, travelers. Is there anything you need?~ */
  IF ~~ THEN REPLY #21590 /* ~Would you be willing to tell us about your past, Edion?~ */ GOTO 4
  IF ~~ THEN REPLY #21567 /* ~What do you know about this island?~ */ GOTO 13
  IF ~  Global("Know_Edion_Wizard","GLOBAL",1)
~ THEN REPLY #21593 /* ~Do you have any magic items I could look at?~ */ GOTO 11
  IF ~  PartyHasItem("mystery")
Global("Know_Edion_Wizard","GLOBAL",1)
Global("CDMystery","MYAREA",0)
~ THEN REPLY #40547 /* ~As a necromancer, can you decipher this text on the Mystery of the Dead?~ */ DO ~SetGlobal("CDMystery","MYAREA",1)
~ GOTO 24
  IF ~  PartyHasItem("mystery")
Global("Know_Edion_Wizard","GLOBAL",1)
Global("CDMystery","MYAREA",1)
NumItemsPartyGT("misc58",2)
~ THEN REPLY #40556 /* ~We have brought three suits of armor. Can you translate the text on Mystery of the Dead now?~ */ DO ~TakePartyItem("misc58")
TakePartyItem("misc58")
TakePartyItem("misc58")
TakePartyItem("mystery")
DestroyItem("mystery")
SetGlobalTimer("CDMysteryTimer","MYAREA",1200)
SetGlobal("CDMystery","MYAREA",2)
~ GOTO 28
  IF ~  PartyHasItem("young")
PartyHasItem("cdyoungn")
Global("CDYoung","GLOBAL",4)
~ THEN REPLY #40577 /* ~A blind dwarven smith said we can banish the spirits plaguing this axe with the aid of a necromancer. He sent instructions.~ */ DO ~SetGlobal("CDYoung","GLOBAL",5)
TakePartyItem("cdyoungn")
DestroyItem("cdyoungn")
~ GOTO 21
  IF ~  PartyHasItem("young")
Global("CDYoung","GLOBAL",5)
~ THEN REPLY #40582 /* ~What's needed for the Young Rage axe again?~ */ GOTO 23
  IF ~~ THEN REPLY #21594 /* ~No, nothing. Farewell, Edion.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 19 even though they appear after this state */
~  Global("SPRITE_IS_DEADYoungNed","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #21595 /* ~*sigh* You have killed Young Ned, yes? You bloodthirsty idiots... *cough* *cough* I will not to wait to see what morbid plans you have for me. Farewell.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 0.2 1.1 1.2
  SAY #21540 /* ~Most perceptive. Yes, I am ill. *cough* *cough* It's been bothering me for about a year now, but it will end soon.~ */
  IF ~~ THEN REPLY #21541 /* ~"End soon"? What do you mean?~ */ GOTO 4
  IF ~~ THEN REPLY #21543 /* ~I must take my leave now, Edion. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  !Global("YoungNed_Dead","GLOBAL",1)
Global("CDMystery","MYAREA",2)
GlobalTimerExpired("CDMysteryTimer","MYAREA")
~ THEN BEGIN 19 // from:
  SAY #40557 /* ~I have translated as much text as possible. Some of it is simply beyond me, but I have deciphered two incantations.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #40558 /* ~One is for repelling undead, and the other appears to be a healing spell.~ */
  IF ~~ THEN DO ~GiveItemCreate("cdmyst",LastTalkedToBy,1,1,1)
SetGlobal("CDMystery","MYAREA",3)
~ GOTO 29
END

IF ~~ THEN BEGIN 21 // from: 16.5
  SAY #40578 /* ~Let me see that.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #40579 /* ~Yes, this seems straightforward enough. I'll need 300 gold for my services.~ */
  IF ~  PartyGoldGT(299)
~ THEN REPLY #40552 /* ~Here you are.~ */ DO ~TakePartyGold(300)
TakePartyItem("young")
DestroyItem("young")
GiveItemCreate("cdyoung",LastTalkedToBy,0,0,0)
SetGlobal("CDYoung","GLOBAL",8)
~ GOTO 29
  IF ~~ THEN REPLY #40580 /* ~Perhaps we'll do this later.~ */ GOTO 29
END

IF ~~ THEN BEGIN 23 // from: 16.6
  SAY #40581 /* ~It's a simple exorcism, for a cost of 300 gold.~ */
  IF ~  PartyGoldGT(299)
~ THEN REPLY #40552 /* ~Here you are.~ */ DO ~TakePartyGold(300)
TakePartyItem("young")
DestroyItem("young")
GiveItemCreate("cdyoung",LastTalkedToBy,0,0,0)
SetGlobal("CDYoung","GLOBAL",8)
~ GOTO 29
  IF ~~ THEN REPLY #40580 /* ~Perhaps we'll do this later.~ */ GOTO 29
END

IF ~~ THEN BEGIN 24 // from: 16.3
  SAY #40548 /* ~Let me see... I can decipher some of it, yes. It's a very ancient dialect of, I believe, eastern necromancers.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #40549 /* ~It appears to be spell incantations. I think this shield may be able to cast spells, if we can decrypt this text.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #40550 /* ~I'd be willing to do so, for a price. As I mentioned before, I'm interested in buying armor to barter with the spirits of the island.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #40551 /* ~They seem to prefer old, rusted shells of armor. Bring me three of them and I'll translate your text.~ */
  IF ~  NumItemsPartyGT("misc58",2)
~ THEN REPLY #40552 /* ~Here you are.~ */ DO ~TakePartyItem("misc58")
TakePartyItem("misc58")
TakePartyItem("misc58")
TakePartyItem("mystery")
DestroyItem("mystery")
SetGlobalTimer("CDMysteryTimer","MYAREA",1200)
SetGlobal("CDMystery","MYAREA",2)
~ GOTO 28
  IF ~~ THEN REPLY #40553 /* ~I'll be back with some armor.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 16.4 27.0
  SAY #40554 /* ~Perfect, just what I'm looking for. The translation shouldn't take more than a few hours to complete.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 20.0 22.0 22.1 23.0 23.1 27.1 28.0
  SAY #40555 /* ~Is there anything else you need?~ */
  IF ~~ THEN REPLY #21590 /* ~Would you be willing to tell us about your past, Edion?~ */ GOTO 4
  IF ~~ THEN REPLY #21567 /* ~What do you know about this island?~ */ GOTO 13
  IF ~  Global("Know_Edion_Wizard","GLOBAL",1)
~ THEN REPLY #21593 /* ~Do you have any magic items I could look at?~ */ GOTO 11
  IF ~~ THEN REPLY #21594 /* ~No, nothing. Farewell, Edion.~ */ EXIT
END
