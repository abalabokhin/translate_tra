// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLARREL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLARREL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 53 even though they appear after this state */
~  GlobalLT("Astrolab","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #15159 /* ~...free... my... people... 
...Astrolabe... whirls... twirls...~ [LARR_01] */
  IF ~~ THEN REPLY #15164 /* ~We have finally found you! We need your help to use the Heartstone Gem.~ */ GOTO 1
  IF ~~ THEN REPLY #15165 /* ~Lich! We will send you to your final resting place ourselves!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #15167 /* ~Uh, all right, then... will do, Larrel.~ */ EXIT
  IF ~~ THEN REPLY #15169 /* ~Not quite the response I was looking for. We shall return.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15170 /* ~...free... my... people... 
...Astrolabe... whirls... twirls...~ [LARR_02] */
  IF ~~ THEN REPLY #15171 /* ~We will not tolerate your ramblings anymore! Prepare to be sent to the Abyss!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #15172 /* ~I see we will need to return at a later time. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #15173 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15174 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #15175 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #15176 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #15177 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #15178 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #15179 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 53 even though they appear after this state */
~  Global("Astrolab","GLOBAL",4)
Global("Know_Larrel","GLOBAL",0)
~ THEN BEGIN 9 // from:
  SAY #15182 /* ~Uhhhh... Greetings, adventurers... Pardon me while I gather my thoughts. Who are you, and what has just come to pass?~ [LARR_10] */
  IF ~~ THEN REPLY #15183 /* ~We are adventurers who have come to the Severed Hand to seek your knowledge and power. In doing so, we learned of the curse bestowed here and your sanity lost centuries ago. We have restored you to some of your former self and beseech you for aid.~ */ DO ~SetGlobal("Know_Larrel","GLOBAL",1)
~ GOTO 11
  IF ~~ THEN REPLY #15184 /* ~To further our journeys, we came to the Severed Hand to find that in order to continue, we had to restore you to some semblance of your former state. Now we ask that you return the favor and divine what we need from the Heartstone.~ */ DO ~SetGlobal("Know_Larrel","GLOBAL",1)
~ GOTO 12
  IF ~~ THEN REPLY #15185 /* ~This is the only answer you need: We have restored you, and we have the power to destroy you as well. We need you to unlock the power of the Heartstone. We care nothing for this pathetic excuse of a hovel that you cursed by your own arrogance.~ */ DO ~SetGlobal("Know_Larrel","GLOBAL",1)
~ GOTO 13
END

IF ~~ THEN BEGIN 10 // from:
  SAY #15186 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #15187 /* ~Indeed you have, noble adventurers. It must have taken great courage and strength to make it as far as you did, let alone restore some balance to my thoughts. I am eternally in your debt. But surely you did not come to the Hand of the Seldarine on a whim? Tell me what it is you seek.~ [LARR_12] */
  IF ~~ THEN REPLY #15188 /* ~I seek knowledge that only can be divined through the Heartstone.~ */ GOTO 14
  IF ~~ THEN REPLY #15189 /* ~I wish to know more of the events that came to pass here in the Hand.~ */ GOTO 18
END

IF ~~ THEN BEGIN 12 // from: 9.1
  SAY #15190 /* ~Hmmm. To the point, I see. Very well. At least you speak honestly. Your deeds will be repaid. What do you wish?~ [LARR_13] */
  IF ~~ THEN REPLY #15191 /* ~We seek to use the divination powers of the Heartstone.~ */ GOTO 14
  IF ~~ THEN REPLY #15192 /* ~First, tell me what happened to you and the Hand.~ */ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 9.2
  SAY #15193 /* ~I was mistaken to think you adventurers were here for reasons other than personal gain. I will not make that same mistake again. Tell me what you want and be quick about it. I will only tolerate so much from orc dung.~ [LARR_14] */
  IF ~~ THEN REPLY #15194 /* ~You stand corrected. You will give us the power we need from the Heartstone.~ */ GOTO 14
  IF ~~ THEN REPLY #15195 /* ~You will relate to us the events that lead to the destruction of the Hand.~ */ GOTO 18
  IF ~~ THEN REPLY #15196 /* ~You are mistaken. Orc dung would show more mercy than us. Prepare to die once again, Larrel.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.0 12.0 13.0 46.0
  SAY #15197 /* ~Very well. As legend states, the Heartstone Gem is an ancient artifact from a time long forgotten. Its most notable owners were the druids of Kuldahar before one within their circle stole the gem. It was thought forever lost, until now...~ [LARR_15] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #15198 /* ~The Heartstone Gem contains powerful scrying abilities that can divine the affairs of people throughout the realms. There are only a few within the land who know how to release its powers. I am one of them.~ [LARR_16] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #15199 /* ~With that said, what is it you seek to learn from the Heartstone Gem?~ [LARR_17] */
  IF ~~ THEN REPLY #15200 /* ~We seek to learn source of the evil that troubles the North.~ */ GOTO 17
  IF ~~ THEN REPLY #15201 /* ~Trouble has reared its ugly head. We seek its source so that we may crush it!~ */ GOTO 17
  IF ~~ THEN REPLY #15202 /* ~We've been hired to look into some problems that have been plaguing the North.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1 16.2
  SAY #15203 /* ~Then you will have what you seek. Hand me the Heartstone Gem.~ [LARR_18] */
  IF ~~ THEN REPLY #15204 /* ~Here you are.~ */ DO ~SetGlobal("Larrel_Cutscene","GLOBAL",1)
TakePartyItem("HeartGM")
SetGlobal("HearstoneGiven","GLOBAL",1)
AddXP2DA("Level_7_Very_hard")
DisplayStringNoNameDlg(Myself,6516)
StartCutScene("ShLarMov")
AddJournalEntry(34238,QUEST)
SetQuestDone(15471)
SetQuestDone(17689)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 11.1 12.1 13.1 19.1 20.1 22.1 23.1 24.1 25.1 26.1 27.1 29.1 31.0 32.1 33.1 34.1 35.1 36.1 37.1 38.1 39.1 40.1 41.1 42.1 43.1 44.1 45.0 46.1
  SAY #15205 /* ~You wish to learn what came to pass within the Hand of the Seldarine? Very well. There is much to tell. Shall I start with the time of prosperity, the betrayal, or our darkest hour?~ [LARR_19] */
  IF ~~ THEN REPLY #15206 /* ~I would hear of the time of prosperity.~ */ GOTO 19
  IF ~~ THEN REPLY #15207 /* ~I would hear of the betrayal.~ */ GOTO 22
  IF ~~ THEN REPLY #15208 /* ~I would hear of the time of darkness.~ */ GOTO 32
  IF ~  Global("DarkestHourRead","GLOBAL",1)
~ THEN REPLY #15209 /* ~If the Astrolabe has been restored, why do you still remain?~ */ GOTO 47
  IF ~~ THEN REPLY #15210 /* ~I must depart for now. We will speak further later on.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #15213 /* ~In light of the greater threat of the orcish and goblin hordes of the North, we elves allied ourselves with the dwarves. The alliance was a desperate one, but it was either that or fall to the dark hordes.~ [LARR_20] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 20
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #15217 /* ~As both races prospered from our mutual cooperation, we furthered our bonds by creating powerful artifacts and weapons. Delicate dwarven craftsmanship combined with ancient elven magic yielded items of great power and unsurpassed beauty.~ [LARR_21] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 21
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #15220 /* ~With the unity of our two races wielding the magical benefits of our labor, the hordes were easily kept in check. Our cooperation continued, and we prospered in harmony for many decades... until the betrayal.~ [LARR_22] */
  IF ~~ THEN REPLY #15222 /* ~Tell us of the betrayal.~ */ GOTO 22
  IF ~~ THEN REPLY #15208 /* ~I would hear of the time of darkness.~ */ GOTO 32
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 18.1 21.0
  SAY #15227 /* ~You will need to be patient as this is a bitter subject for me. A great debate ensued with our dwarven allies regarding the magic items created by our union.~ [LARR_23] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 23
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #15233 /* ~It seems the greed inherent in all dwarves could not be contained. They wanted to begin selling our magic items to the other settlements in the North.~ [LARR_24] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 24
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #15238 /* ~Preposterous, I told them! To allow others access to these artifacts, all for the sake of profit? I was appalled but not surprised. Dwarves cannot resist their selfish nature for long.~ [LARR_25] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 25
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #15243 /* ~My people and I were adamant that the humans were not to have any access to any magical artifacts. After many months of debate, the dwarves conceded, and we thought the issue done.~ [LARR_26] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 26
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #15250 /* ~Then, a day came that marked the fate of both races. Our forces encountered what we thought another typical group of the orc and goblin hordes. What should have been an easy battle turned out to be hard-fought victory—for they were using artifacts and weapons created by the alliance.~ [LARR_27] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 27
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #15263 /* ~Furious, we questioned the dwarves about this. No elf would ever give our greatest treasures to a hated enemy. The dwarves, of course, denied our accusations. In honor of our alliance through the decades, we extended our trust further and tried to come to some solution.~ [LARR_28] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 29
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #15269 /* ~[NULL NODE]~ */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ EXIT
  IF ~~ THEN REPLY #18833 /* ~[no text]~ */ EXIT
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.0
  SAY #15273 /* ~We were fools to believe we could coexist with these rock eaters. Any and all discussions just turned into open argument and further accusations. Did the dwarves think we'd be stupid enough to assume that the artifacts just magically appeared in the Horde's camps?~ [LARR_30] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 31
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #15277 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.0
  SAY #15278 /* ~As to be expected, open conflict broke out. The decades of friendship and prosperity ended that day. The alliance was no more. On that day, the elves of the Hand of the Seldarine were alone against the dwarves and the goblinoid hordes.~ [LARR_32] */
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15210 /* ~I must depart for now. We will speak further later on.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 18.2 21.1
  SAY #15281 /* ~Centuries ago, the Hand of the Seldarine waged war with the dark hordes encroaching on the North. This war waged for decades and towards the end, we found ourselves in a losing position.~ [LARR_33] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 33
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #15285 /* ~The tide of war was against us. Our forces were diminishing slowly but surely after every conflict. We were isolated from the rest of the elves south of us. With no support from our brothers and sisters and impending doom at our doorstep, I became desperate.~ [LARR_34] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 34
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #15290 /* ~I concocted a plan to protect my people and buy us some time. Ancient elven magic speaks of a spell used in days of old, named the "mythal." This mythal embodies the land with a living and protective life force personifying all that is elven.~ [LARR_35] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 35
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #15296 /* ~This living force can also be given abilities of a protective nature. Powers that would have kept the dark hordes away from the Hand of the Seldarine and its surrounding lands. A chance to buy my people time and to marshal reinforcements from our southern brothers and sisters.~ [LARR_36] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 36
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #15300 /* ~Some say believing we had the power to bestow such magic was arrogance. Others would say using the mythal in such a way was blasphemous. I stand by my decision. I did what I had to do to save my people. We began the preparations to lay a mythal.~ [LARR_37] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 37
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #15311 /* ~In the weeks that came to pass, we fortified what remained of our forces within the Hand. My wizards and I locked ourselves within this tower and began the arduous process of laying a mythal.~ [LARR_38] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 38
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #15319 /* ~Within this time, the orcs and goblins sensed our weakened state and moved in for the kill. The largest force we had ever seen besieged the Hand, and the mythal was not near completion. We knew this was our last stand, and my people knew they *had* to buy time.~ [LARR_39] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 39
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #15344 /* ~For a week, we held the horde back. Entrenched in our home, my people fought and the horde paid dearly for every room of the Hand they took. For every elf that fell, the horde paid tenfold. For all the sacrifices my people made, the last line was breached in a week's time.~ [LARR_40] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 40
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #15348 /* ~As the horde began ascending the towers and the last of the defenders fell, I realized my people's sacrifice was not made in vain. We completed the last incantations for the mythal. The spell was cast, and a shroud of pure light and energy engulfed the Hand.~ [LARR_41] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 41
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #15352 /* ~As I watched what I thought was our salvation enter every crevice of the Hand, I became horrified. Something had gone terribly wrong! The force that was supposed to bring life to the land began to twist and corrupt it. It was draining everything and everyone within the Hand... of its soul.~ [LARR_42] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 42
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #15360 /* ~I watched as every living thing within the Hand of the Seldarine had its life drained to the brink of death, driving them mad. Those who died in the battle began to rise as hideous undead.~ [LARR_43] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 43
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #15364 /* ~It was at this point where I realized I wasn't the only one watching the rampant destruction of the Hand and all within. Standing before me was Labelas Enoreth, the elven god of longevity and time.~ [LARR_44] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ GOTO 44
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #15368 /* ~He was angry with me. Angry as he saw the most ancient of elven magic used with carelessness. Angry as he watched the lives and the land of his people being unnaturally twisted. Angry that my pride and arrogance lead to the breakdown of the union between the elves and the dwarves.~ [LARR_45] */
  IF ~~ THEN REPLY #15214 /* ~Continue...~ */ DO ~SetGlobal("DarkestHourRead","GLOBAL",1)
AddJournalEntry(34237,INFO)
~ GOTO 45
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15216 /* ~Forgive me, Larrel. I must take my leave. I may return.~ */ EXIT
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #15372 /* ~I was transformed into a Baelnorn. My punishment was to watch over the ruins of the Hand of the Seldarine and its people. Cursed forever—until the Astrolabe was restored by putting my people to proper rest.~ [LARR_46] */
  IF ~~ THEN REPLY #15215 /* ~I'd like to hear the other aspects of what came to be.~ */ GOTO 18
  IF ~~ THEN REPLY #15210 /* ~I must depart for now. We will speak further later on.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 53 even though they appear after this state */
~  Global("Astrolab","GLOBAL",4)
Global("Know_Larrel","GLOBAL",1)
~ THEN BEGIN 46 // from:
  SAY #15373 /* ~You have returned.~ [LARR_47] */
  IF ~  Global("HearstoneGiven","GLOBAL",0)
~ THEN REPLY #15188 /* ~I seek knowledge that only can be divined through the Heartstone.~ */ GOTO 14
  IF ~~ THEN REPLY #15189 /* ~I wish to know more of the events that came to pass here in the Hand.~ */ GOTO 18
  IF ~  Global("DarkestHourRead","GLOBAL",0)
~ THEN REPLY #15376 /* ~If the Astrolabe has been restored, why do you still remain?~ */ GOTO 47
  IF ~  PartyHasItem("BookEva")
~ THEN REPLY #15377 /* ~Larrel, we found this diary belonging to your daughter.~ */ DO ~TakePartyItem("BookEva")
SetGlobal("Eva_quest","GLOBAL",1)
~ GOTO 48
  IF ~  PartyHasItem("EvaJour")
~ THEN REPLY #15378 /* ~Larrel, this may shed some light on what truly became of your daughter.~ */ DO ~TakePartyItem("EvaJour")
SetGlobal("Know_Larrel","GLOBAL",2)
AddJournalEntry(34236,INFO)
~ GOTO 50
  IF ~  Global("HearstoneGiven","GLOBAL",1)
~ THEN REPLY #15379 /* ~Larrel, take us to Dorn's Deep.~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
StartCutScene("SHLarWrp")
~ EXIT
  IF ~  Global("HearstoneGiven","GLOBAL",1)
~ THEN REPLY #19612 /* ~Actually, we need to resupply before we can continue our journey. Could you take us to Kuldahar instead?~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
StartCutScene("ShLarKul")
~ EXIT
  IF ~~ THEN REPLY #15380 /* ~And we will return again. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 47 // from: 18.3 46.2
  SAY #15381 /* ~As simple as that question is, I do not have an answer. Perhaps there are other elves here that need my help to return to Arvandor. Maybe there is something else I need to resolve in order to complete my punishment.~ [LARR_48] */
  IF ~~ THEN REPLY #15382 /* ~I hope you find peace, Larrel. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 48 // from: 46.3 55.2
  SAY #15383 /* ~My beloved daughter... I see you were thorough in your search of the Hand. The last entries describe her resolve to find a way to reforge the union with those accursed dwarves. I never saw her again...~ [LARR_49] */
  IF ~~ THEN REPLY #15384 /* ~You never saw her again? What became of her?~ */ GOTO 49
  IF ~~ THEN REPLY #15385 /* ~I grieve for your loss, Larrel. I will leave you be.~ */ EXIT
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #15386 /* ~FOOLS! Can you not discern it with your own mind?! Those dwarves committed the worst atrocity knowing its impact on me! They murdered my daughter! For that, I will NEVER forgive them. For the punishment I suffered for my arrogance and pride, Labelas be damned if he thinks I will forgive them for what they did! I would stay in this cursed form, never to see Arvandor, if it meant I could make the dwarves pay for their crime. LEAVE NOW! I WILL NOT SPEAK OF THIS ANYMORE!~ [LARR_50] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 46.4
  SAY #15387 /* ~Once again, I am humbled by the mistakes I made when I was alive. I am a fool. The dwarves did not murder my daughter. She fought side by side with the dwarves, as did I in a time almost forgotten, until the end. Evayne died as one of the greatest heroes of the Hand. Once again, you have my eternal gratitude. If you'll excuse me, I have much to contemplate.~ [LARR_51] */
  IF ~~ THEN REPLY #15388 /* ~Of course. Farewell, Larrel.~ */ DO ~AddXP2DA("Level_9_Average")
DisplayStringNoNameDlg(Myself,6517)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 53 even though they appear after this state */
~  Global("Astrolab","GLOBAL",4)
Global("Know_Larrel","GLOBAL",2)
~ THEN BEGIN 51 // from:
  SAY #15389 /* ~It is good to see you again.~ [LARR_52] */
  IF ~~ THEN REPLY #15390 /* ~How goes your state of contemplation?~ */ GOTO 52
  IF ~~ THEN REPLY #15394 /* ~As it is to see you, Larrel. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #15395 /* ~For the first time in many centuries, I remember what it feels like to be at peace. I thank you for giving that back to me. I will remain here in the Hand to ensure that any elves left here will make it to the afterlife. Perhaps then, Labelas will grant me passage to Arvandor.~ [LARR_53] */
  IF ~  Global("HearstoneGiven","GLOBAL",1)
~ THEN REPLY #21306 /* ~ 'Tis good to hear. Larrel, could you return us to Dorn's Deep?~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
StartCutScene("SHLarWrp")
~ EXIT
  IF ~  Global("HearstoneGiven","GLOBAL",1)
~ THEN REPLY #21307 /* ~It is good to see you are doing well. We are on our way back to Kuldahar and could use your assistance for the journey.~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
StartCutScene("ShLarKul")
~ EXIT
  IF ~~ THEN REPLY #15396 /* ~Farewell, Larrel.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Larrel_Cutscene","GLOBAL",1)
~ THEN BEGIN 53 // from:
  SAY #15397 /* ~Even if Labelas's curse had taken my eyesight, I would still recognize that hole. What you have seen is Dorn's Deep, den of the betrayers. In here is where the wretched dwarves hollowed out their home.~ [LARR_54] */
  IF ~~ THEN DO ~SetGlobal("Larrel_Cutscene","GLOBAL",2)
RevealAreaOnMap("ar6000")
~ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #15398 /* ~Be warned if your journey takes you there. If any of the dwarves remain, expect no quarter, for they will give none. Believe none of their lies, as they will all lead to treachery.~ [LARR_55] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #15399 /* ~If you do decide to venture forth to that dwarven vestige of evil, then I will mark its location on your map. Also, I have the power to take you there if you wish.~ [LARR_56] */
  IF ~~ THEN REPLY #15400 /* ~Then make it so. Take us to Dorn's Deep.~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
StartCutScene("ShLarWrp")
~ EXIT
  IF ~~ THEN REPLY #19613 /* ~Actually, we need to resupply before we can continue our journey. Could you take us to Kuldahar instead?~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
StartCutScene("ShLarKul")
~ EXIT
  IF ~  PartyHasItem("BookEva")
~ THEN REPLY #19622 /* ~One other thing before we depart. We came upon this diary belonging to your daughter.~ */ DO ~TakePartyItem("BookEva")
SetGlobal("Eva_quest","GLOBAL",1)
~ GOTO 48
  IF ~~ THEN REPLY #15401 /* ~Not right now. I have some unfinished business I'd like to attend to. Farewell.~ */ DO ~SetGlobal("OpenDornsDeep","GLOBAL",1)
RevealAreaOnMap("ar6000")
~ EXIT
END
