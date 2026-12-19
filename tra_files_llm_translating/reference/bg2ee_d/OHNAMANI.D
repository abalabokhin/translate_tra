// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNAMANI.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNAMANI~

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB55","OH6300",2)
~ THEN BEGIN 0 // from:
  SAY #93119 /* ~Oh, thank Tymora! My Kirik lives, yes? Telana took him? Oh, thank the gods! We will be reunited. Please get me out!~ [OH93119] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB55","OH6300",2)
~ THEN BEGIN 1 // from:
  SAY #93130 /* ~I must leave now! Kirik is waiting for me, I know it! Thank you once again, <CHARNAME>! You are a true hero!~ [OH93130] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
SetGlobal("ohn_kirik_plot","GLOBAL",12)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1280.1033],SSE)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_amanis_plot","global",0)
~ THEN BEGIN 2 // from:
  SAY #87882 /* ~Greetings. I am Amanis Khal, lately of Calimshan. This is my son, Kirik. Welcome to the Hidden Refuge. I overheard Telana speaking to you; I hope that you can help us.~ [OH87882] */
  IF ~~ THEN DO ~SetGlobal("ohn_amanis_plot","global",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 10.0
  SAY #87883 /* ~You must have many questions. If you have any for me, I'd be pleased to answer them.~ [OH87883] */
  IF ~~ THEN REPLY #87884 /* ~How did you come to be here, Amanis?~ */ GOTO 4
  IF ~~ THEN REPLY #87885 /* ~You are from Calimshan?~ */ GOTO 7
  IF ~~ THEN REPLY #87886 /* ~I have none at the moment. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 6.0
  SAY #87887 /* ~Not long ago, I fled to Athkatla with my son. I took a room that overlooked the water. It was quiet, but I was very afraid the Red Wizards would find me and Kirik. I was also afraid that I would soon run out of money.~ [OH87887] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #87888 /* ~By chance, I overheard another guest at the inn, an elf named Daxus, discussing a "wild mage camp." You cannot imagine my astonishment! He was speaking to Telana. I interrupted, explained myself, and implored her to take us here. Kirik has the talent too, you know—a fact with which I struggle.~ [OH87888] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0 9.0
  SAY #87889 /* ~That is my tale, or part of it. Would you like to know anything else?~ [OH87889] */
  IF ~~ THEN REPLY #87884 /* ~How did you come to be here, Amanis?~ */ GOTO 4
  IF ~~ THEN REPLY #87885 /* ~You are from Calimshan?~ */ GOTO 7
  IF ~~ THEN REPLY #87890 /* ~What happened to Kirik's father?~ */ GOTO 8
  IF ~~ THEN REPLY #87891 /* ~Nothing more for now. Thank you, Amanis, and farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1 6.1
  SAY #87892 /* ~Yes, I am a Calishite, originally from the great city of Calimport. As a traveling performer, however, I have not stayed in any one place for long since I was a child, though I never left Calimshan till recently.~ [OH87892] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #87893 /* ~Alas! His death is partly why I am here, so far from the country that I know and love. He was also a wild mage, and together we used our unique gifts to entertain. I know now how foolish and dangerous this was! But performing gave us places in the world and the chance to raise our son well.~ [OH87893] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #87894 /* ~Emissaries of the Order saw one of our performances and killed my husband on the spot. I was lucky and escaped, fleeing with my Kirik to Amn... Forgive me for crying! We have a saying in Calimshan: "The ocean is made of a mother's tears."~ [OH87894] */
  IF ~~ THEN GOTO 6
END

IF ~  AreaCheck("OH6100")
OR(2)
Global("ohn_amanis_plot","global",1)
Global("ohn_amanis_plot","global",5)
~ THEN BEGIN 10 // from:
  SAY #87895 /* ~Greetings once again, <CHARNAME>.~ [OH87895] */
  IF ~~ THEN GOTO 3
END

IF ~  AreaCheck("OH6100")
Global("ohn_amanis_plot","global",2)
~ THEN BEGIN 11 // from:
  SAY #87896 /* ~Oh, <CHARNAME>! Help me! My Kirik is gone—gone!~ [OH87896] */
  IF ~~ THEN REPLY #87897 /* ~Of course I will help! Calm down and let me know what happened.~ */ DO ~SetGlobal("ohn_amanis_plot","global",3)
~ GOTO 13
  IF ~~ THEN REPLY #87898 /* ~Calm yourself. How can I help you?~ */ DO ~SetGlobal("ohn_amanis_plot","global",3)
~ GOTO 13
  IF ~~ THEN REPLY #87899 /* ~Gone? You should not have let him out of your sight!~ */ DO ~SetGlobal("ohn_amanis_plot","global",3)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #87900 /* ~You are too cruel! But—it is true! Please help.~ [OH87900] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.0 11.1 12.0
  SAY #87901 /* ~Hayes said he saw him, my Kirik, by—by the edge of the camp, playing. He may be lost in the woods, with all our traps and tricks! Or perhaps—perhaps he was kidnapped by the Order!~ [OH87901] */
  IF ~~ THEN REPLY #87902 /* ~We will do whatever we can to find your son.~ */ GOTO 16
  IF ~~ THEN REPLY #87903 /* ~Kidnapped by the Order? That seems unlikely. My guess is that he's lost; I'll find him.~ */ GOTO 17
  IF ~~ THEN REPLY #87904 /* ~I cannot do this for you right now. Farewell.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2 15.1
  SAY #87905 /* ~What?! You would abandon him to his fate? Please do not! Please reconsider!~ [OH87905] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_amanis_plot","global",3)
~ THEN BEGIN 15 // from:
  SAY #87906 /* ~You have returned! Will you seek out Kirik?~ [OH87906] */
  IF ~~ THEN REPLY #87907 /* ~Yes, we will do what we can.~ */ GOTO 16
  IF ~~ THEN REPLY #87908 /* ~Not at the moment. Farewell.~ */ GOTO 14
END

IF ~~ THEN BEGIN 16 // from: 13.0 15.0
  SAY #87909 /* ~Thank you for agreeing to help! Go to the woods—go quickly, please!~ [OH87909] */
  IF ~~ THEN DO ~SetGlobal("ohn_amanis_plot","global",4)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.1
  SAY #87910 /* ~You are right, you are right. It would not make sense. The Wild Forest may be just as deadly as the Order for a young boy, though. Go there, quickly, please!~ [OH87910] */
  IF ~~ THEN DO ~SetGlobal("ohn_amanis_plot","global",4)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_amanis_plot","global",4)
!See("ohnkirik")
~ THEN BEGIN 18 // from:
  SAY #87911 /* ~Please find him! Please find my boy!~ [OH87911] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_amanis_plot","global",4)
See("ohnkirik")
~ THEN BEGIN 19 // from:
  SAY #87912 /* ~Ah, may Ilmater bless you! You have found my boy, my darling boy—the only thing I have left in all the world. Kirik! Do not EVER run away again!~ [OH87912] */
  IF ~~ THEN DO ~SetGlobal("ohn_amanis_plot","global",5)
~ EXTERN ~OHNKIRIK~ 25
END

IF ~~ THEN BEGIN 20 // from:
  SAY #87914 /* ~There, there. We should dry our eyes, Kirik! We are safe now, thanks to them. From now on, I will do whatever I can to keep you safe. No wandering, do you hear? And perhaps I should forbid you to use wild magic.~ [OH87914] */
  IF ~~ THEN REPLY #87915 /* ~I am not sure that is wise. Wild magic is a part of him. He can't just give it up.~ */ DO ~SetGlobal("OHN_KIRIK_WM","global",1)
~ GOTO 21
  IF ~~ THEN REPLY #87916 /* ~I agree, Amanis. Wild magic is too dangerous.~ */ GOTO 22
  IF ~~ THEN REPLY #87917 /* ~Do not rob him of his birthright, Amanis. You have little else to pass on.~ */ DO ~SetGlobal("OHN_KIRIK_WM","global",1)
~ GOTO 21
  IF ~~ THEN REPLY #87918 /* ~Good idea. Your pup needs a tighter leash.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.2
  SAY #87919 /* ~Perhaps you are right, <CHARNAME>. I should not make rash judgments. It was not even wild magic that led to this, after all! I'll not keep him from practicing it—but I will be watchful. Farewell, and thank you once again.~ [OH87919] */
  IF ~~ THEN DO ~SetGlobal("ohn_kirik_plot","global",6)
AddexperienceParty(3500)
~ EXIT
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN DO ~SetGlobal("ohn_kirik_plot","global",6)
AddexperienceParty(3500)
~ EXTERN ~VALYGARJ~ 133
  IF ~  IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("ohn_kirik_plot","global",6)
AddexperienceParty(3500)
~ EXTERN ~NEERAJ~ 125
END

IF ~~ THEN BEGIN 22 // from: 20.1 20.3
  SAY #87922 /* ~Indeed. It is for his own good that he learns to relinquish his power at a young age. Please, accept this shield as a gift. My husband was skilled in combat as well as magic, and it belonged to him—but Kirik will have no need of it, for he will lead a safe life! Farewell, and thank you once again.~ [OH87922] */
  IF ~~ THEN DO ~SetGlobal("ohn_kirik_plot","global",7)
GiveItemCreate("ohnshld1",Player1,1,0,0)
AddexperienceParty(3500)
~ EXIT
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN DO ~SetGlobal("ohn_kirik_plot","global",7)
GiveItemCreate("ohnshld1",Player1,1,0,0)
AddexperienceParty(3500)
~ EXTERN ~VALYGARJ~ 134
  IF ~  IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("ohn_kirik_plot","global",7)
GiveItemCreate("ohnshld1",Player1,1,0,0)
AddexperienceParty(3500)
~ EXTERN ~NEERAJ~ 127
END

IF ~  AreaCheck("OH6200")
Global("OHN_AMANIS_FINALE","LOCALS",0)
~ THEN BEGIN 23 // from:
  SAY #93495 /* ~Ah, my friend! We have so much to thank you for. Kirik has been playing <CHARNAME> versus Red Wizard ever since I returned; I am glad to see him so happy, but I hope—well, I hope his life is not so exciting as yours.~ [OH93495] */
  IF ~~ THEN REPLY #93496 /* ~He is just playing, Amanis! Besides, I rather like the idea of being a role model.~ */ DO ~SetGlobal("OHN_AMANIS_FINALE","LOCALS",1)
~ GOTO 24
  IF ~~ THEN REPLY #93497 /* ~I hope so too, for his sake and yours.~ */ DO ~SetGlobal("OHN_AMANIS_FINALE","LOCALS",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #93498 /* ~Of course, of course! I did not mean to suggest that you were a bad influence!~ [OH93498] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #93499 /* ~Those are grim words, but after that ordeal, I think it is good to think of things realistically.~ [OH93499] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0
  SAY #93500 /* ~I think we will travel with Telana for a time. We have no place else to go. I do not feel very safe, but I would feel less safe alone.~ [OH93500] */
  IF ~~ THEN REPLY #93501 /* ~May the gods watch over you and Kirik, Amanis. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #93502 /* ~Safe travels, Amanis.~ */ EXIT
  IF ~~ THEN REPLY #93503 /* ~Keep in mind that your weakness may yet be your undoing. Farewell.~ */ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_AMANIS_FINALE","LOCALS",1)
~ THEN BEGIN 27 // from:
  SAY #93504 /* ~Thank you once again, <CHARNAME>! Tymora watch over you.~ [OH93504] */
  IF ~~ THEN EXIT
END
