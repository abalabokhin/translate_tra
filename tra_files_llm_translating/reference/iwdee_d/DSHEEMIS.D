// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSHEEMIS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSHEEMIS~

IF ~  NumberOfTimesTalkedTo(0)
GlobalLT("Sheemish_Escape","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #17811 /* ~Papa? Papa, is that you? It's me, Sheemish.~ */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #17814 /* ~Papa? No, I'm not your papa, Sheemish. I don't have any children. At least... none that I know of. Heh heh. Who is your papa?~ */ GOTO 1
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #17816 /* ~No, I'm definitely not your papa, Sheemish. I'm a woman. My name is <GABBER>. Who is your father?~ */ GOTO 1
  IF ~~ THEN REPLY #17819 /* ~I'm not your papa, Sheemish. What's your father's name?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #17822 /* ~My papa is Conlan. He's a blacksmith in Kuldahar. He's *this* big and *this* tall, and if he were here, he'd beat the stuffin' out of these monsters. "Pow, pow!" "Oof. Argh!" That last sound was the lizards and spiders getting beat up... not my dad.~ */
  IF ~~ THEN REPLY #17825 /* ~Well, Sheemish, I'll see what I can do about "beating the stuffin'" out of the monsters for you.~ */ EXIT
  IF ~~ THEN REPLY #17826 /* ~Fear not, lad. I'll take care of the monsters.~ */ EXIT
  IF ~~ THEN REPLY #17827 /* ~*sigh* I can go kill the monsters... I guess.~ */ EXIT
  IF ~~ THEN REPLY #17830 /* ~Beshaba smiles on you, boy. You'll be lucky to get out of this maze even if I happen to kill everything between you and the door. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #17831 /* ~I bet that my dad could beat up your dad.~ */ GOTO 2
  IF ~  Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
GlobalGT("SPRITE_IS_DEADDRAGON_EYE_KID","GLOBAL",4)
~ THEN REPLY #17832 /* ~I already took care of all the monsters in the lizard man caves and everything between you and the exit. You can leave anytime you want, Sheemish.~ */ DO ~SetGlobal("Sheemish_Escape","GLOBAL",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.4
  SAY #17833 /* ~Can not.~ */
  IF ~~ THEN REPLY #17834 /* ~Can too.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #17835 /* ~Nuh-uh.~ */
  IF ~~ THEN REPLY #17836 /* ~Uh-huh.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #17837 /* ~My dad can breathe fire, and he has a big hammer.~ */
  IF ~~ THEN REPLY #17838 /* ~Yeah, well my dad can shoot lightning from his fingers and throw giants around.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #17839 /* ~So are you going to get rid of the monsters or not?~ */
  IF ~~ THEN REPLY #17826 /* ~Fear not, lad. I'll take care of the monsters.~ */ EXIT
  IF ~~ THEN REPLY #17827 /* ~*sigh* I can go kill the monsters... I guess.~ */ EXIT
  IF ~~ THEN REPLY #17830 /* ~Beshaba smiles on you, boy. You'll be lucky to get out of this maze even if I happen to kill everything between you and the door. Farewell.~ */ EXIT
  IF ~  Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
GlobalGT("SPRITE_IS_DEADDRAGON_EYE_KID","GLOBAL",4)
~ THEN REPLY #17843 /* ~I already took care of all the monsters in the lizard man caves and everything between you and the exit. You can leave anytime you want, Sheemish.~ */ DO ~SetGlobal("Sheemish_Escape","GLOBAL",1)
~ GOTO 7
END

IF ~  Global("Sheemish_Escape","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #17841 /* ~Didja get rid of all the monsters yet?~ */
  IF ~~ THEN REPLY #17844 /* ~No, I haven't gotten rid of the monsters.~ */ EXIT
  IF ~  Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
GlobalGT("SPRITE_IS_DEADDRAGON_EYE_KID","GLOBAL",4)
~ THEN REPLY #17846 /* ~Yes, I have. You can leave anytime you want, Sheemish.~ */ DO ~SetGlobal("Sheemish_Escape","GLOBAL",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 1.5 5.3 6.1
  SAY #17847 /* ~Yay! Thanks. Boy, my papa sure will be glad when I get home.~ */
  IF ~~ THEN REPLY #17848 /* ~Farewell, Sheemish.~ */ DO ~AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,17346)
AddJournalEntry(34201,QUEST)
~ EXIT
END

IF ~  Global("Sheemish_Escape","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #17850 /* ~Thanks again for saving me. My papa said you could have this key to the chest in his shop. He keeps a big hammer in there. WHAM! "How do you like that, Mister Giant?" "Raaarrr! Not very much!" Ha ha! Get it?~ */
  IF ~~ THEN REPLY #17851 /* ~Yes, you're very funny. Thanks for the key.~ */ DO ~GiveItem("KeyCon",LastTalkedToBy)
SetGlobal("Sheemish_Escape","GLOBAL",3)
AddJournalEntry(34198,QUEST_DONE)
EraseJournalEntry(34201)
~ EXIT
  IF ~~ THEN REPLY #17882 /* ~Sure. Sure. Thanks for the key, Sheemish.~ */ DO ~GiveItem("KeyCon",LastTalkedToBy)
SetGlobal("Sheemish_Escape","GLOBAL",3)
AddJournalEntry(34198,QUEST_DONE)
EraseJournalEntry(34201)
~ EXIT
  IF ~~ THEN REPLY #17883 /* ~Enough with the jokes, kid. I didn't save you so I could listen to your yammering. Just hand over the key and I'll be on my way.~ */ DO ~GiveItem("KeyCon",LastTalkedToBy)
SetGlobal("Sheemish_Escape","GLOBAL",3)
AddJournalEntry(34198,QUEST_DONE)
EraseJournalEntry(34201)
~ EXIT
END

IF ~  Global("Sheemish_Escape","GLOBAL",3)
~ THEN BEGIN 9 // from:
  SAY #17884 /* ~Someday, I'm going to make armor and weapons and horseshoes and spearheads and kettles and helmets and scythes and knives and mechanical dragons and spoons stuff like my papa, and it'll be great! I'll put big razor things on all of the armor so it looks very scary! "I'm a big warrior! Watch out for me!"~ */
  IF ~~ THEN REPLY #17885 /* ~That's terrific, Sheemish. Farewell.~ */ EXIT
END

IF ~  Global("Sheemish_Escape","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #17886 /* ~Thanks again for saving me. My papa's going to be so happy when I get home!~ */
  IF ~~ THEN EXIT
END
