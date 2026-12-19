// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHARPY.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHARPY~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27472 /* ~Before we feast upon these most welcome visitors, it would please me to know their names. So... tell me, my succulent morsels, who are you?~ */
  IF ~~ THEN REPLY #27497 /* ~My name is <GABBER>. I hope you like it, because it's the last name you'll ever hear.~ */ GOTO 1
  IF ~~ THEN REPLY #27498 /* ~Knowing our names won't make a difference in the place we're about to send you, hag.~ */ GOTO 1
  IF ~~ THEN REPLY #10717 /* ~My name is not important.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 2.0 2.1 3.0 3.2 4.3 5.1 5.2 6.2 7.0 7.1 7.2
  SAY #27474 /* ~Brave ones, eh? Good! You'll need every bit of your courage when your flesh is being peeled from your shattered bones. I assure you, you won't die right away. But you *will* die. That I can guarantee you. Sisters!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #27491 /* ~Oh, please. It's so much easier when I don't have to strain to hear your words over the screams of your dying comrades.~ */
  IF ~~ THEN REPLY #27500 /* ~Come then, creature. Let us see who does the dying here today.~ */ GOTO 1
  IF ~~ THEN REPLY #27501 /* ~I've heard enough harpy wailing for one day. Prepare to meet the same fate as your "sisters" in the courtyard.~ */ GOTO 1
  IF ~~ THEN REPLY #27499 /* ~What does it matter if you know our names or not?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #27492 /* ~I simply wish to know the names of the would-be heroes that are brave enough to venture into the realm of Mag, Queen of the Harpies!~ */
  IF ~  !Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #27503 /* ~Call yourself whatever you wish, you winged-cow. In a moment, you'll be just another corpse in need of looting.~ */ GOTO 1
  IF ~~ THEN REPLY #27504 /* ~Right. Next you'll be telling us that this is *your* castle.~ */ GOTO 4
  IF ~~ THEN REPLY #27505 /* ~Your wishes are no concern of ours. You shall be dead soon anyway.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #27493 /* ~Not entirely. That prattling specter and his ensorcelled beasts claim dominion over the halls of this castle. But it is Mag who rules the skies!~ */
  IF ~  GlobalGT("Know_Luremaster","GLOBAL",0)
~ THEN REPLY #27506 /* ~What do you know of this Luremaster?~ */ GOTO 5
  IF ~~ THEN REPLY #27507 /* ~You mean to tell me this castle is ruled by a ghost?~ */ GOTO 5
  IF ~  GlobalGT("SPRITE_IS_DEADWyvern","GLOBAL",0)
~ THEN REPLY #27508 /* ~What about the wyverns? Surely they don't recognize your claim to the title of "Queen of the Skies."~ */ GOTO 6
  IF ~~ THEN REPLY #27509 /* ~I'm afraid your reign has come to an end... your highness.~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 6.0 6.1
  SAY #27494 /* ~You needn't concern yourself with him. He is dead... just like you will soon be. The only difference is that, even in death, his voice still caries power over man and beast.~ */
  IF ~~ THEN REPLY #27510 /* ~What does he want?~ */ GOTO 7
  IF ~~ THEN REPLY #27511 /* ~Enough of your threats, vulture. Let us see if you fight as well as you speak.~ */ GOTO 1
  IF ~  !Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #27512 /* ~You're right. We'll worry about the ghost later. Right now I'm more interested in finding out if harpies taste like chicken.~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #27495 /* ~Those simple reptiles are nothing but a minor nuisance. They are weak! Slaves to the whims of a mad spirit, just like the rest of the dumb beasts that are imprisoned within these walls. They are nothing like Mag! My brethren and I are beyond the power of such paltry enchantments!~ */
  IF ~~ THEN REPLY #27513 /* ~Who is this spirit?~ */ GOTO 5
  IF ~~ THEN REPLY #27514 /* ~Exactly how many creatures does this ghost command?~ */ GOTO 5
  IF ~~ THEN REPLY #27515 /* ~It matters little. Slaves or no, we're going to dispatch you just the same.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #27496 /* ~Who cares? As long as fools such as yourselves continue to come here seeking answers, my sisters and I will stay out of his way. In fact, we're grateful to him. He puts food on the table... so to speak.~ */
  IF ~~ THEN REPLY #27516 /* ~Digusting wretch! I'll have no more of your vile talk.~ */ GOTO 1
  IF ~~ THEN REPLY #27517 /* ~You'll find no easy meal here, monster.~ */ GOTO 1
  IF ~  !Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #27518 /* ~We'll see how hungry you are after I split open your belly and feed your own guts to you.~ */ GOTO 1
END
