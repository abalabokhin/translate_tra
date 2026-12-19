// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DPERDIEM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPERDIEM~

IF ~  NumberOfTimesTalkedTo(0)
!Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #9244 /* ~Welcome to our humble church, disciples of suffering. I am Brother Perdiem, servant of Ilmater. What brings you here today? Do you seek ecstasy at the hands of Ilmater's servants?~ */
  IF ~~ THEN REPLY #9245 /* ~This temple doesn't seem like the place where kind, gentle gods are worshipped.~ */ GOTO 1
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #9246 /* ~You do not do the work of Ilmater. This temple is a mockery of all that Ilmater stands for.~ */ GOTO 1
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #9247 /* ~You do not do the work of Ilmater. This temple is a mockery of all that Ilmater stands for.~ */ GOTO 1
  IF ~  Global("Know_Poquelin","GLOBAL",1)
~ THEN REPLY #9248 /* ~No, I do not seek ecstasy. I seek Revered Brother Poquelin.~ */ GOTO 2
  IF ~~ THEN REPLY #9249 /* ~I seek no such thing. Leave me be. Farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #9253 /* ~Our god is kind and forgiving. We are not. As servants of Ilmater, it is our duty to strip all resistance to suffering from the bodies of believers and unbelievers alike. Once your resistance has been stripped away, you will weep in the arms of Ilmater.~ */
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #9256 /* ~Suffering is not a mandate from the church! It is not an end unto itself. Suffering is taken on for the sake of others. It is a means by which we can express charity and humility. All you are doing is *inflicting* suffering for its own sake.~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
!Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #9258 /* ~Suffering is not a mandate from the church! It is not an end unto itself. Suffering is taken on for the sake of others. It is a means by which one can express charity and humility. All you are doing is *inflicting* suffering for its own sake.~ */ GOTO 4
  IF ~~ THEN REPLY #9260 /* ~That might be your task, but you're not going to be inflicting *any* suffering on us.~ */ GOTO 3
  IF ~~ THEN REPLY #9263 /* ~I don't need any suffering today. Farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #9723 /* ~If you seek Revered Brother Poquelin, you also seek ecstasy. He is the road upon which we travel to paradise. He awakened us to the true worship of Ilmater. He showed us the Coming Sign—no longer the bloody rack, but the bound hands. He believes it will be used often in the coming years.~ */
  IF ~~ THEN REPLY #9724 /* ~Look, we think that Poquelin is involved in some extremely bad activities. Don't you care about that?~ */ GOTO 4
  IF ~~ THEN REPLY #9725 /* ~Wake up, Perdiem. Poquelin is using you. You're serving him, not Ilmater.~ */ GOTO 4
  IF ~~ THEN REPLY #9726 /* ~Just tell us where Poquelin is, okay?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.4 1.2 1.3 4.1 5.0 6.0
  SAY #9727 /* ~I can leave no soul untouched, no nerve dulled. If you attempt to travel on this holy ground, you will face the servants of Ilmater. My poor brothers were found spiritually lacking. Now they serve Ilmater from beyond the grave. You have been warned, heathen.~ */
  IF ~~ THEN DO ~AddJournalEntry(34302,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 1.1 2.0 2.1
  SAY #9728 /* ~When your world is turned upside-down, when your understanding of the universe is stolen from you, all you have left is faith. From my faith, all I can hold onto is law. It is this law that we obey. It is *all* we can obey. This is why we follow Poquelin.~ */
  IF ~~ THEN REPLY #9729 /* ~What you're doing is *wrong*. Can't you see that?~ */ GOTO 5
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #9731 /* ~*You* do not determine what is right and what is wrong! We Ilmaterians are synoptic. We see with one eye, one mind. We see with the eye of our god. If we lose our sight, we must follow one who can lead. Those who falter will be cast into the Abyss to burn for their transgressions. Without Poquelin, our faith would die. It is all we can understand.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #9733 /* ~The Revered Brother is above, in the Ascension Cave. He cannot be disturbed. He has given me, one of his trusted lieutenants, a key to the stairwell. All six are needed to ascend. In this way, we can only meet him in a conclave, as equals.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ GOTO 3
END

IF ~  NumTimesTalkedToGT(0)
!Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #9735 /* ~So you have returned, heathen. The garments you wear weigh down not only your bodies, but your souls. Let us wrap your bodies in hair shirts, saturated with scarlet tears. This will liberate your souls from the terrible burden of our world.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #9736 /* ~My... my god. I know not who you are, but you have delivered us from such a terrible nightmare... I dreamt that I was swimming in pitch under a blood red moon. So much suffering have I caused. So much suffering must I endure to repay the debt of sin I have incurred.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Crazy_Speech","GLOBAL",1)
GiveItem("perdiem",LastTalkedToBy)
SetQuestDone(34302)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 15.0 16.0
  SAY #9740 /* ~I am Perdiem, once a faithful priest of Ilmater. I used to watch over a monastery of faithful priests and priestesses outside of Illefarn. One day, a man came to the monastery. He said his name was Poquelin, and that he had come to help us find the true faith of Ilmater.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #9741 /* ~There was something about his eyes, his voice, that hypnotized us. His voice was so commanding, so powerful, that we were swept up in his sermons with a disturbing passion... it frightened us, but we could not help but fall deeper into his web of deception.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #9742 /* ~We abandoned dozens of sick and dying worshippers in the halls of our monastery. We went north, through the Kuldahar Pass. Many died, but at that point, we no longer cared. All was done for the glory of Ilmater, for the propagation of the faith.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #9743 /* ~Even as Poquelin became more fascist, more militant, we could do nothing to resist. Poquelin's idol had us enthralled. Those who resisted were drained of life and turned into the zombies who guarded this black temple.~ */
  IF ~~ THEN DO ~AddJournalEntry(34296,QUEST)
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #9745 /* ~It used to be a temple to Berronar Truesilver, though you'd never recognize it now. I have not only committed blasphemy against my god, but against a proud mother goddess of the dwarves. I owe a great debt to many gods and people. Thank you for liberating my soul.~ */
  IF ~~ THEN REPLY #9747 /* ~No problem, friend. You can start repaying your debt by healing me.~ */ DO ~StartStore("LDD_Per",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #9748 /* ~You're welcome. Can you heal us?~ */ DO ~StartStore("LDD_Per",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #9749 /* ~It is true. You have caused much pain and death in your madness. The path to recovery will be a long one, but our fight continues. What can you tell us about Poquelin?~ */ GOTO 14
  IF ~~ THEN REPLY #9751 /* ~Sure. What do you know about Poquelin?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2 13.3
  SAY #9752 /* ~Poquelin is no priest of Ilmater. He is a sorcerer of some sort. There is something cold and unnatural about his eyes. His skin, his hair... everything about him rings false. The way he walks, the way he holds himself... it is as though he is a stranger in his own body.~ */
  IF ~~ THEN REPLY #9753 /* ~Interesting. Could you heal me?~ */ DO ~StartStore("LDD_Per",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END

IF ~  Global("Crazy_Speech","GLOBAL",0)
NumTimesTalkedToGT(0)
Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #9755 /* ~My... my god. You have delivered us from such a terrible nightmare... I dreamt that I was swimming in pitch under a blood red moon. So much suffering have I caused. So much suffering must I endure to repay the debt of sin I have incurred. I am sorry that I sought to cause you harm.~ */
  IF ~~ THEN REPLY #9756 /* ~How did all of this happen?~ */ DO ~SetGlobal("Crazy_Speech","GLOBAL",1)
GiveItem("perdiem",LastTalkedToBy)
SetQuestDone(34302)
~ GOTO 9
END

IF ~  Global("Crazy_Speech","GLOBAL",1)
~ THEN BEGIN 16 // from:
  SAY #9757 /* ~I bow before you in thanks, my friends. Although I am unworthy to truly consider myself to be your equal, I ask if there is anything I can do to help you.~ */
  IF ~~ THEN REPLY #9756 /* ~How did all of this happen?~ */ GOTO 9
  IF ~~ THEN REPLY #9759 /* ~Can you heal me?~ */ DO ~StartStore("LDD_Per",LastTalkedToBy)
~ EXIT
END
