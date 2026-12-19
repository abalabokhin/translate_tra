// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BJAN25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BJAN25~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("ExpBJan1","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #67991 /* ~Oh my, my, my... I had the strangest dream last night, Minscy. I dreamt a wizard snuck into our camp while we slept and cast a spell that made you and I switch identities.~ [JANJ2501] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan1","LOCALS",1)~ EXTERN ~BMINSC25~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68000 /* ~Just our minds were switched, Minscy. You were me, and I was you. Oh my... what if it wasn't a dream? What if it was real? What if you're really me, and I'm really you? Suddenly, I feel sort of funny... HAMSTERS AND RANGERS AND HEROES TOGETHER!~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68004 /* ~I AM FED UP WITH YOUR WILY TRICKS, YOU uh... uh... PIPSQUEAK! GIVE ME BACK MY HAMSTER, OR uh... uh... OR FEEL THE WRATH OF MY uh... uh... THE WRATH OF MY MIGHTY uh... BOOT! (Yes, that will do.)~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68020 /* ~Okay, Minscy, settle down. You win. Just a little existential prank is all—no hard feelings I hope. (Hmmm... I really thought that would work...)~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #68022 /* ~No, lass, I'm not hurt, and the limp is not new. I've had it as long as you've known me. 'Tis a wooden leg, you see. I was smuggling crackers into Waterdeep several years back (the council had outlawed them due to near constant cracker-related debauchery, you see... I couldn't let THAT pass...).~ [JANJ2512] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #68023 /* ~The council had sealed off all ports and mobilized the army to stop illegal cracker entry. The city was shut down, martial law was declared, and people huddled in their homes for fear and want of crackers. I could not stand idly by while such persecution was visited on the somewhat innocent peoples of Waterdeep. So I smuggled crackers. Salted, unsalted, and herb-riddled alike, it mattered not. All came in, and all were consumed in secret orgies of cracker-related tomfoolery.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #68026 /* ~Then came the unpleasant business with the hanging. I hadn't seen Picklefeather's eyes bulge like that since that wyvern kicked him in the ba... (oops! Innocent elvish lass, have to watch the tongue) uh... in the arm (yes, that will do). The moral of the story is, you reap what you steal. I still own a warehouse full of saltines. I send a box to all of my friends each year. Seem to have fewer friends each year as a result, but that's to be expected.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68031 /* ~What wooden leg? I have no wooden leg. ~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68036 /* ~Why, yes, I suppose I am at that. *grin*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68084 /* ~What's the matter, Minscy? Did you lose *snicker*... lose *giggle*... lose something?~ [JANJ2516] */
  IF ~~ THEN EXTERN ~BMINSC25~ 9
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68090 /* ~This bulge here? Why, that's (ha ha) that's nothing. I'm just happy to see you, Minscy. *giggle* Oh, those tiny feet tickle so.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68101 /* ~Boo would never do such a thing... uh, at least I hope he wouldn't. Actually, now that I think about it, that's a chance I'm not willing to take. Here you go, Minscy—Boo's yours again, safe and sound.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 11
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68103 /* ~Ah, I suppose there are precious few of us indeed who are truly worthy of that particular honor.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68160 /* ~I was just thinking how much you remind me of my cousin Gabber. Ironic name his parents gave him, since he never said a word till the day he died. Caught a case of the Tethyrian tongue gout from eating an unwashed turnip when he was but a babe. Poor little Gabber's tongue shriveled up like an honest Amnian merchant's purse. Turned him into the strong, silent type... kind of like you, Valygar.~ [JANJ2518] */
  IF ~~ THEN EXTERN ~BVALYG25~ 6
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68184 /* ~My stories aren't pointless! Now where was I? Oh, that's right. Gabber. His tongue was nothing but a long, skinny piece of flesh by the time the disease was done with it. But Gabber was determined to learn to talk. He did tongue exercises and tongue stretches everyday, and his tongue kept getting longer and more nimble the more he worked with it. They say he was able to pick locks with his unusual appendage, though I never had the privilege of witnessing that feat myself. By the time he was a young man, he could flick that thing out a full two feet in front of his face and make the tip twirl like a Calim veil dancer.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #68188 /* ~Too bad he came to such a tragic ending. Gabber wasn't much of a looker, you know, and he couldn't say a word with that freakishly long tongue of his. But for some inexplicable reason, the ladies loved him. In the end, that was what did him in. Nomis Stormfingers, an extremely large and jealous village smith, found my unfortunate cousin in a compromising position with Mrs. Stormfingers. Nomis reached inside Gabber's mouth, yanked that long lingua out, looped it around his throat, and strangled him with it. Lynched him with his own tongue, if you can believe it.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 7
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68199 /* ~Of course not! That's why you remind me so much of Gabber—you're both tongue-tied.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 8
END

IF WEIGHT #1 ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Global("ExpBJan2","LOCALS",0)~ THEN BEGIN 17 // from:
  SAY #68236 /* ~Anomen, my friend, I realize that I've been less than polite with you in the past, and I wish to apologize.~ [JANJ2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan2","LOCALS",1)~ EXTERN ~BANOME25~ 7
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68241 /* ~Indeed! All know that you're an unrepentant ass. 'Tis not my place to bring it up. ~ */
  IF ~~ THEN EXTERN ~BANOME25~ 9
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68243 /* ~Your ugliness, both in body and soul, although true, is inappropriate for discussion and rankly impolite. You're stupid, poorly educated, and always smell faintly of lilacs, but it was wrong of me to bring attention to it.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 10
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68248 /* ~Arrogant, drunken, piggish, whiny, pompous are common adjectives used to describe you, but I was wrong to say so. You are completely incapable of independent thought and soil yourself with regularity seldom found outside of the nursery. I shall no longer bring these things up in front of others. ~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #68255 /* ~Well, I'm glad that, despite your idiocy, you managed to grasp the concept of my apology and mumble some poorly worded forgiveness. Cheers!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Alignment("Anomen",MASK_GOOD)
Global("ExpBJan3","LOCALS",0)~ THEN BEGIN 22 // from:
  SAY #68263 /* ~Anomen, I've been having such a lovely time and have thought to share some reflections with you.~ [JANJ2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan3","LOCALS",1)~ EXTERN ~BANOME25~ 13
END

IF ~~ THEN BEGIN 23 // from:
  SAY #68268 /* ~ 'Tis exactly that subject I wish to discuss. Now, it's common knowledge that knights are cleric initiates who are too stupid and ugly to be presentable in church. ~ */
  IF ~~ THEN EXTERN ~BANOME25~ 15
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68270 /* ~So, being a failed cleric...~ */
  IF ~~ THEN EXTERN ~BANOME25~ 16
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68273 /* ~Of course you didn't "fail"! They have to tell the failures something to keep up blind obedience—that is to say, morale.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 18
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68277 /* ~"Icky"? (Ha ha!) Did you think of that on your own? (Ha ha ha ha!)~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
Global("ExpBJan4","LOCALS",0)~ THEN BEGIN 27 // from:
  SAY #68279 /* ~So, Keldorn, while we're on the subject of adult diapers, ah, you're getting on in years, aren't you?~ [JANJ2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan4","LOCALS",1)~ EXTERN ~BKELDO25~ 15
END

IF ~~ THEN BEGIN 28 // from:
  SAY #68284 /* ~Well, it's just that as Uncle Stinky was nearing your age, he was prone to a terrible diaper rash. I thought you too might be suffering in noble knightish silence. No man should face diaper rash alone.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 16
END

IF ~~ THEN BEGIN 29 // from:
  SAY #68289 /* ~No, 'twas the fish heads that earned him that moniker. Real name is Rooctal or Slooble or something. I can't recall. Why, as Pappy used to say, "If you can't join 'em, take your boot and—"~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 17
END

IF ~~ THEN BEGIN 30 // from:
  SAY #68301 /* ~...which is really the reason I had the donkey to begin with. Good luck with the rash!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #68505 /* ~Ah, finally, someone who appreciates my tales! A story about dwarves, eh? Let me see... Of course—my cousin Kimble. Not himself a dwarf, per se, but Kimble always was of peculiar tastes for a gnome. He fell in love with a dwarven lass. She was stout and stocky, with a gruff voice and a soft, supple, full beard...~ [JANJ2515] */
  IF ~~ THEN EXTERN ~BKORGA25~ 12
END

IF ~~ THEN BEGIN 32 // from:
  SAY #68507 /* ~Oh yes, she was a fine-looking woman... to Kimble's eyes, at least. She cast a spell on him far stronger than any sorcerer ever could. But she wouldn't have anything to do with my cousin—she had dwarven princes and clan lords after her calloused hand, and she couldn't be bothered with a dirt poor turnip-farming gnome. But Kimble's heart wouldn't be denied... he left his own family to follow this bewitching creature back to her clan home. ~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 13
END

IF ~~ THEN BEGIN 33 // from:
  SAY #68509 /* ~You wanted a story about dwarves, and this is the only one I've got. I can't just make up a lie, you know... that would be an affront to the grand tradition of storytelling in my family! Now, where was I? Oh yes, Kimble. My cousin followed the lovely dwarven lass to her clan home in the Alimir Mountains and started a turnip farm there. He had a rough go of it at first, let me tell you... taxes, levies, zoning restrictions. It was almost like the dwarves didn't want him and his farm there. But they had never tried turnips, so they didn't really know what they were missing.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #68510 /* ~Once those turnips started to sprout, things changed in a hurry. Turns out the dwarves of that particular clan LOVED turnips. Fried, baked, boiled, whipped, pureed, mashed—you couldn't find a meal of the day that they didn't have turnips with. Turnips became so fashionable the dwarves began to wear clothes made from turnips. Never did a dwarf look so snazzy (or smell so appetizing) as when he was dressed up in a turnip top hat and turnip tails, with turnip skin shoes to complete the ensemble. And with his turnip business booming, Kimble found himself with more wealth than he knew what to do with. Just walking around his house was an effort, what with all the mountains of gold spilling out of every door of every room.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 14
END

IF ~~ THEN BEGIN 35 // from:
  SAY #68513 /* ~Happy ending? I never said any such thing. Kimble was rich, true enough—but it turns out his dwarven love didn't share her clan's fondness for turnips. In fact, she was deathly allergic. She did her best to avoid the lethal vegetables, but as popular as Kimble's crops were, it was only a matter of time until she accidentally ate one. It killed her, of course. Heartbroken, Kimble tried to return to his own people. But the dwarves weren't just going to let him and his turnips leave. They threw him in prison and demanded he reveal the secrets of turnip farming, but that isn't something you can just teach. You either have the gift or you don't, and dwarves don't. In the end, Kimble's frail body succumbed to the dwarves' torture and interrogation, and he left to join his beloved in the afterlife. And that particular clan of dwarves discovered that turnip farmers were almost as tasty as the turnips themselves. Or so I've heard.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 15
END

IF WEIGHT #4 ~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("ExpBJan5","LOCALS",0)~ THEN BEGIN 36 // from:
  SAY #68529 /* ~Mazzy, dear, have I ever told you about my Aunt Petunia the ranger?~ [JANJ2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan5","LOCALS",1)~ EXTERN ~BMAZZY25~ 15
END

IF ~~ THEN BEGIN 37 // from:
  SAY #68532 /* ~Really? Are you quite sure? This is the one where she...~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 16
END

IF ~~ THEN BEGIN 38 // from:
  SAY #68534 /* ~Well then, let me regale you with tales of my years as a...~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 17
END

IF ~~ THEN BEGIN 39 // from:
  SAY #68538 /* ~But I didn't even say anything! Ah, here's one I KNOW you haven't heard. Back when I was...~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 18
END

IF ~~ THEN BEGIN 40 // from:
  SAY #68541 /* ~A-HA! I made that last one up just to test you, Mazzy! There is no such story.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 19
END

IF ~~ THEN BEGIN 41 // from:
  SAY #68547 /* ~Huh... that really didn't go the way I expected.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~InParty("Korgan")
See("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
Global("ExpBJan6","LOCALS",0)~ THEN BEGIN 42 // from:
  SAY #68555 /* ~Korgy, old pal, have I ever told you how much you remind me of my uncle Uriah Twin-Hammers?~ [JANJ2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan6","LOCALS",1)~ EXTERN ~BKORGA25~ 16
END

IF ~~ THEN BEGIN 43 // from:
  SAY #68559 /* ~That's exactly the kind of thing Twin-Hammers would say. He was a ruthless, savage, bloodthirsty outlaw who would kill anyone or anything that got in his way. He used to repeatedly terrorize a certain gnomish village he frequently wandered through in his never-ending quest for profit and bloodshed. ~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 18
END

IF ~~ THEN BEGIN 44 // from:
  SAY #68564 /* ~Of course, all good things come to an end. Fed up with Uriah's antics, the village hired a hero to protect them and enforce the law—the legendary Clint Hackman (so named for his habit of chopping his foes to little bits). With the townsfolk peering from their windows, the outlaw and the famous lawman stared each other down in the center of the dusty, deserted street. Cold as ice, Uriah said, "I've killed women and children. I've killed everything that walks or crawls on this earth. And now I'm here to kill you."~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #68575 /* ~Alas, Uriah met his end in that street. With his first blow, he broke his hammer on Hackman's shield, and that was it. Weaponless, he wasn't much of a match for the mighty Clint. If my uncle had only been named Twin-Hammer because he carried two weapons, he might still be alive today. But Uriah got his nickname for the mighty hammer he carried in his belt and the even mightier... uh, "hammer" he had *beneath* his belt, if you get my drift. A fine instrument to have, but not much good in a fight.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 17
END

IF WEIGHT #6 ~InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("ExpBJan7","LOCALS",0)~ THEN BEGIN 46 // from:
  SAY #68590 /* ~If you don't mind me saying so, Cernd, you seem a bit jumpy around me. Do I, uh... unnerve you somehow?~ [JANJ2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan7","LOCALS",1)~ EXTERN ~BCERND25~ 51
END

IF ~~ THEN BEGIN 47 // from:
  SAY #68592 /* ~Ah, my Flashers and such? Concerned they may be unnatural? Unbalancing? Unnaturally balancing?~ */
  IF ~~ THEN EXTERN ~BCERND25~ 52
END

IF ~~ THEN BEGIN 48 // from:
  SAY #68597 /* ~Nothing to be concerned about, I assure you. Only the finest of fillings find foothold in a fantabulous Jansen Family Flasher firework. Find fault and finances refunded free.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 53
END

IF ~~ THEN BEGIN 49 // from:
  SAY #68601 /* ~Oh, I would recommend it. Normally sedate Uncle Flippy turned into quite the conversationalist after getting a little too close to one. "WHAT?!" he would say. "WHAT?! WHAT?!"~ */
  IF ~~ THEN GOTO 61
END

IF WEIGHT #8 /* Triggers after states #: 99 even though they appear after this state */
~InParty("HaerDalis")
See("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
Global("ExpBJan8","LOCALS",0)~ THEN BEGIN 50 // from:
  SAY #68692 /* ~Haery, could I draw upon your bardic prowess to help me with a little poem I'm working on? It's a tribute to our fearless leader.~ [JANJ2508] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan8","LOCALS",1)~ EXTERN ~BHAERD25~ 38
END

IF ~~ THEN BEGIN 51 // from:
  SAY #68694 /* ~Great, Haery. I knew I could count on you. I'm off to a pretty good start, but I need rhymes for "purple," "orange," and "silver."~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 39
END

IF ~~ THEN BEGIN 52 // from:
  SAY #68698 /* ~Okay, I'll work on that stanza myself. Maybe you can help me with the next verse. What's a good rhyme for "bucket"?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 40
END

IF ~~ THEN BEGIN 53 // from:
  SAY #68707 /* ~Ah, Haery, let's just forget about it. I was born a storyteller, and a storyteller I'll remain until the day I die. I'm no poet, and I never will be.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 41
END

IF ~~ THEN BEGIN 54 // from:
  SAY #68710 /* ~Indeed? Well, I must say I've never looked at goat cheese quite the same way again. And neither did poor Gilbert. Or any of his cats.~ [JANJ2514] */
  IF ~~ THEN EXTERN ~BIMOEN25~ 64
END

IF ~~ THEN BEGIN 55 // from:
  SAY #68712 /* ~Oh? A new story? My, my... you've got the tiniest toes on my gnomish feet wiggling like Aunt Petunia trying to get into her sunday dress. Let's hear it.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 65
END

IF ~~ THEN BEGIN 56 // from:
  SAY #68715 /* ~Ingenious! Go on.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 66
END

IF ~~ THEN BEGIN 57 // from:
  SAY #68717 /* ~Well, he must have been very disappointed. I know I would have been.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 67
END

IF ~~ THEN BEGIN 58 // from:
  SAY #68720 /* ~Hmph. I don't blame <PRO_HIMHER>. Uncle Scratchy once did something similar with a bad mixture of turnip stew and vinegar, but the smell was probably worse.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 68
END

IF ~~ THEN BEGIN 59 // from:
  SAY #68723 /* ~Hmmm. What happened to the balor?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 69
END

IF ~~ THEN BEGIN 60 // from:
  SAY #68726 /* ~Hmmm. Hm. All right. Yes, very good job there, lass. At least one turnip reference might be called for in the future, but all-around well done.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 70
END

IF ~~ THEN BEGIN 61 // from: 49.0
  SAY #68770 /* ~Not as comical as you might think. Now he's taking complaints in a Waterdhavian festhall. *sigh* What do they say down there? "You got troubles? That and a gold piece will get you as far as Flippy hears."~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 99 even though they appear after this state */
~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ExpBJan9","LOCALS",0)~ THEN BEGIN 62 // from:
  SAY #68850 /* ~You know... Binky, I've been considering this plan of yours that you had with the Iron Throne and all that. Interesting ideas... but flawed.~ [JANJ2509] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan9","LOCALS",1)~ EXTERN ~BSAREV25~ 36
END

IF ~~ THEN BEGIN 63 // from:
  SAY #68853 /* ~For instance, whose idea was it to put impurities into the iron? Sounds like the lame idea of some yes-man underling who didn't know when to quit. No doubt you had him flogged.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 38
END

IF ~~ THEN BEGIN 64 // from:
  SAY #68859 /* ~Speaking of a good flog, I'm brought to mind of poor Aunty Sara. She too had a master plan to take over the Sword Coast, you know. Although hers was considerably less dramatic and involved the use of some tasty recipes for turnip pie and some mind-altering herbs that Aunty Sara had bought from a rather disreputable Turmish mage.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 39
END

IF ~~ THEN BEGIN 65 // from:
  SAY #68861 /* ~Do you think she would listen to us? You can trust a Turmish mage about as far as you can kick him... and even then it's not a bad idea to carry a good thumping stick. But, alas, Aunty Sara just cackled in her most villain-like way and was determined to carry on with her plan to hypnotize the Sword Coast. Alas, she was completely undone by an over-the-top exposition she gave to a spy that she had captured... and who subsequently escaped, of course, before she could have him killed. It's what villains do, I understand, when they're not busy defiling iron.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 40
END

IF ~~ THEN BEGIN 66 // from:
  SAY #68867 /* ~Of course, they say that Duke Eltan had already had a bit of Aunty's pie and enjoyed it immensely. Rather than become hypnotized, he just became rather pleasantly obsessed with silken undergarments. This, of course, led to the first Great Underwear Shortage. It's also known as the Three-Year Wedgie Drought, but that's another story completely.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 41
END

IF ~~ THEN BEGIN 67 // from:
  SAY #68873 /* ~Your stepfather, eh? Was he a megalomaniac as well? Must have been quite a merchant. Was he into crate building, perchance? Everywhere I look, I see crates... business must be lucrative.~ [JANJ2517] */
  IF ~~ THEN EXTERN ~BSAREV25~ 44
END

IF ~~ THEN BEGIN 68 // from:
  SAY #68879 /* ~Ah, yes. I know the fellow. Handsome young gnome, apple of his mother's eye. Wealthy, debonaire, beloved by all. Your stepfather was a fortunate man to have met him.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 45
END

IF ~~ THEN BEGIN 69 // from:
  SAY #68881 /* ~Now that sounds like quite a tragedy. Tsk. There are some mighty crooked people out there. Gnomes, even. Just terrible.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 46
END

IF ~~ THEN BEGIN 70 // from:
  SAY #68884 /* ~Well, it's, ummm... it's a good thing for him you never have, hm?~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 47
END

IF ~~ THEN BEGIN 71 // from:
  SAY #68887 /* ~Uhhh... yes, yes. I see. (Ahem!) I'll just go stand over by <CHARNAME> for a while. Nothing personal, I just felt the wind change.~ */
  IF ~~ THEN DO ~MoveToObject(Player1)~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 99 even though they appear after this state */
~InParty("Nalia")
See("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
Global("ExpBJan10","LOCALS",0)~ THEN BEGIN 72 // from:
  SAY #68906 /* ~Nalia, my dear, you've been positively morose as of late. Probably from studying all those scrolls. You remind me of Golodon... prior to his addiction to poppy seed muffins, of course.~ [JANJ2510] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan10","LOCALS",1)
~ EXTERN ~BNALIA25~ 14
END

IF ~~ THEN BEGIN 73 // from:
  SAY #68910 /* ~Exactly! And I've been recording <CHARNAME>'s adventures in a suitably epic story. Ending's not clear, but the rest is dynamo. Maybe you can help me come up with a title?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 15
END

IF ~~ THEN BEGIN 74 // from:
  SAY #68914 /* ~Nonsense! You just need the proper inspiration. Hmm... maybe "The Bhaal Cabal"? How about "Fall of the Bhaal Cabal"?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 16
END

IF ~~ THEN BEGIN 75 // from:
  SAY #68916 /* ~How about "Fall of the Bhaal Cabal Hall"? Oo! I know! "Fall of All the Bhaal Cabal from the Tall Wall of the Hall"! Yes! Yes, perfect!~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 17
END

IF ~~ THEN BEGIN 76 // from:
  SAY #68918 /* ~Now *there's* the smile I like to see!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #68951 /* ~Yes, my dusky little margarita? What warning would that be?~ [JANJ2519] */
  IF ~~ THEN EXTERN ~BVICON25~ 15
END

IF ~~ THEN BEGIN 78 // from:
  SAY #68955 /* ~You know, this reminds me of the time Uncle Scratchy laid me flat with the handle of a horseman's flail. "Look behind you!" he says. "Why? What's behind me?" I say. "A Tiberian Dung Beetle!" he cries, looking frantic. So of course I scream in terror and look behind me... and lost a bag of the most scrumptious turnips ever to come out of Scornubel. Ma Jansen was furious, and the lump was more painful than six weeks with the Calishite itch.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 16
END

IF ~~ THEN BEGIN 79 // from:
  SAY #68963 /* ~And then there was that time I took a drow at his word. "Bifflechips," says I, "you had better be telling the truth." And, of course, he swore up and down that he was. Needless to say, not four weeks later, I was stewing in the lower intestines of a giant cave wyrm without even so much as a torch or a sense of irony. I would have been a goner if gnomes weren't well known for causing severe bouts of intestinal gas.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 17
END

IF ~~ THEN BEGIN 80 // from:
  SAY #68969 /* ~Now, if I had a copper for every time— Eh, wait a second. I feel something... who's behind me? What *is* that back there?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 18
END

IF ~~ THEN BEGIN 81 // from:
  SAY #68971 /* ~What? But I—ouch! AHHHH! AHHHH, NOOOO! I'M TOO YOUNG A GNOME TO DIE! AHHHHH! HELP ME, SOMEONE! AN ANTIDOTE, AN ANTIDOTE! PAIN GIVES ME GAS! AHHHH!~ */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #68972 /* ~I DON'T WANT TO—eh? Wait a minute, that's a fly. A dead fly. You mean I ripped off my own shirt for nothing?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 19
END

IF ~~ THEN BEGIN 83 // from:
  SAY #68974 /* ~You're a cruel, cruel woman, Viconia. Garl help me, but I am so turned on right now.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 20
END

IF ~~ THEN BEGIN 84 // from:
  SAY #68976 /* ~Oh, don't get all huffy. It's just that at this angle you look a lot like my Uncle Ager of the Tomes.~ [JANJ2513] */
  IF ~~ THEN EXTERN ~BEDWIN25~ 30
END

IF ~~ THEN BEGIN 85 // from:
  SAY #68978 /* ~Eh, no, he was a mage. Tell me, Edwin, are you having trouble at home?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 31
END

IF WEIGHT #11 /* Triggers after states #: 99 even though they appear after this state */
~InParty("Jaheira")
See("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
Global("ExpBJan11","LOCALS",0)~ THEN BEGIN 86 // from:
  SAY #69172 /* ~You know, Jaheira, in all our travels, your smile has eluded me.~ [JANJ2511] */
  IF ~~ THEN DO ~SetGlobal("ExpBJan11","LOCALS",1)~ EXTERN ~BJAHEI25~ 18
END

IF ~~ THEN BEGIN 87 // from:
  SAY #69175 /* ~That is the thing. Perhaps I have moved you on occasion, but any fleeting glimmer of a smile is gone before it properly lights the room.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 19
END

IF ~~ THEN BEGIN 88 // from:
  SAY #69178 /* ~Eh, perhaps illustrating the horror of unappreciated storytelling? Well... I had an Uncle Richard that tried to bring nude theater to a festival in Waterdeep...~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0
  SAY #69207 /* ~Exposure is usually good for an actor's career, but even so, a cold reception for the play caused the cast to shrink steadily. Blackballed, my uncle tried to recruit from the thieves' guild, but they wouldn't let their nick-ers go.~ */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #69210 /* ~"Just bare with me," he would say, but they were afraid of being stripped of their dignity. He gave up the lead to attract new members, and eventually the production's genius was uncovered, even with his part left out.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 20
END

IF ~~ THEN BEGIN 91 // from:
  SAY #69212 /* ~They can't all take the brass ring.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 22
END

IF ~~ THEN BEGIN 92 // from:
  SAY #69213 /* ~I will if you will, my dear.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 93 // from:
  SAY #69214 /* ~Verdict?~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 21
END

IF ~~ THEN BEGIN 94 // from:
  SAY #69304 /* ~Hey! I resemble that remark.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 96
END

IF ~~ THEN BEGIN 95 // from:
  SAY #69874 /* ~So... you finally got little Aerie pregnant. About time, if I do say so myself. You two were going at it like a pair of hormonally imbalanced bunnies. I was beginning to wonder if <CHARNAME>'s bow was out of arrows, if you get my drift. It's like the time my cousin Hedgehog...~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 155
END

IF ~~ THEN BEGIN 96 // from:
  SAY #69912 /* ~You did well, Aerie. He's a fine, healthy-looking baby! Reminds me of the advice me own father gave me about raising kids. Jan, he said, whatever you do... HEY! The little tyke just smiled at me!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 158
END

IF ~~ THEN BEGIN 97 // from:
  SAY #70152 /* ~Agh. Get a room.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 154
END

IF ~~ THEN BEGIN 98 // from:
  SAY #88631 /* ~The Landing Buttresses. The Congregation of Yams. The Pollywog Snacks. What? It's over?! Oh no!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
END

IF WEIGHT #7 ~  IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Neera")
!AreaType(DUNGEON)
Global("OHN_jan25","GLOBAL",0)
~ THEN BEGIN 99 // from:
  SAY #101849 /* ~Neera, my girl, have you ever considered a career in object appropriation?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_jan25","GLOBAL",1)
~ EXTERN ~BNEERA25~ 74
END

IF ~~ THEN BEGIN 100 // from:
  SAY #101851 /* ~A shame. You'd make an excellent accom—assistant.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 75
END

IF ~~ THEN BEGIN 101 // from:
  SAY #101853 /* ~Indeed! With your feminine wiles and terrifying hair, you could get into almost any location!~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 76
END

IF ~~ THEN BEGIN 102 // from:
  SAY #101855 /* ~Just imagine the bountiful riches, the teeth-rattling THUMP of the turnip-launcher as we make our getaway, the outraged screams...~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 77
END

IF ~~ THEN BEGIN 103 // from:
  SAY #101857 /* ~Not thievery—appropriation. The art is an age-old tradition, worthy of honor and respect!~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 78
END

IF ~~ THEN BEGIN 104 // from:
  SAY #101859 /* ~Bugger.~ */
  IF ~~ THEN EXIT
END
