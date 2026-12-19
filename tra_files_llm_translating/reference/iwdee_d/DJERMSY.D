// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DJERMSY.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DJERMSY~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #937 /* ~Shhhhh... be quiet or the goblins will hear us.~ */
  IF ~~ THEN REPLY #938 /* ~What are you doing in the closet?~ */ DO ~AddJournalEntry(5066,INFO)
~ GOTO 1
  IF ~~ THEN REPLY #939 /* ~What's your name, little boy?~ */ DO ~AddJournalEntry(5066,INFO)
~ GOTO 2
  IF ~~ THEN REPLY #940 /* ~Okay, I'll just leave. That way I won't draw any attention to you. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from: 0.0
  SAY #941 /* ~I'm hiding from the goblins. They... they got my dad and sister.~ */
  IF ~~ THEN REPLY #942 /* ~I'm sorry. I know it can't be that comforting for me to just say it, but... it will be okay. Let me take you to the village. I'll find help for you there.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,6255)
EscapeArea()
~ GOTO 3
  IF ~~ THEN REPLY #943 /* ~Tough luck, kid. Life's hard. Get used to it.~ */ GOTO 4
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #944 /* ~That... is... *hilarious*. Ha ha!~ */ DO ~EscapeArea()
~ GOTO 6
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #945 /* ~Life teaches us many valuable lessons, little boy. The gods move in mysterious ways.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #946 /* ~Of course they did. The black gods teach us that the way to spiritual perfection lies on a road of conflict. Your family was found... lacking. Do not add to their failure by lamenting it.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,17343)
EscapeArea()
~ GOTO 6
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GENEUTRAL)
~ THEN REPLY #947 /* ~It's all part of the balance, my child. In time, all things will become clear.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #948 /* ~It's all part of the balance, my child. In time, all things will become clear.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #949 /* ~Do not mourn too deeply, child. If your father and sister were pure of heart, they are in a better place. Justice will come to those who murdered them. Come with me and I will find some help for you.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,6255)
EscapeArea()
~ GOTO 3
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #950 /* ~Goblins... yes. I'm sorry, boy. What are goblins doing far into the pass, anyway? From what I've seen in the area, this is not an appropriate climate for their kind.~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #951 /* ~Goblins... yes. I'm sorry, boy. What are goblins doing far into the pass, anyway? From what I've seen in the area, this is not an appropriate climate for their kind.~ */ GOTO 8
  IF ~~ THEN REPLY #952 /* ~I'm sorry, little boy, but I have to go now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #953 /* ~My name is Jermsy. I lived here at the mill with... oh. My dad and my sister. The goblins got them.~ */
  IF ~~ THEN REPLY #954 /* ~I'm sorry. I know it can't be that comforting for me to just say it, but... it will be okay. Let me take you to the village. I'll find help for you there.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,6255)
EscapeArea()
~ GOTO 3
  IF ~~ THEN REPLY #955 /* ~Tough luck, kid. Life's hard. Get used to it.~ */ GOTO 4
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #956 /* ~That... is... *hilarious*. Ha ha!~ */ DO ~EscapeArea()
~ GOTO 6
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #957 /* ~Life teaches us many valuable lessons, Jermsy. The gods move in mysterious ways.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #958 /* ~Of course they did. The black gods teach us that the way to spiritual perfection lies on a road of conflict. Your family was found... lacking. Do not add to their failure by lamenting it.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,17343)
EscapeArea()
~ GOTO 6
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GENEUTRAL)
~ THEN REPLY #959 /* ~It's all part of the balance, my child. In time, all things will become clear.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #960 /* ~It's all part of the balance, my child. In time, all things will become clear.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #961 /* ~Do not mourn too deeply, child. If your father and sister were pure of heart, they are in a better place. Justice will come to those who murdered them. Come with me and I will find some help for you.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,6255)
EscapeArea()
~ GOTO 3
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #962 /* ~Goblins... yes. I'm sorry, Jermsy. What are goblins doing far into the pass, anyway? From what I've seen in the area, this is not an appropriate climate for their kind.~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #963 /* ~Goblins... yes. I'm sorry, Jermsy. What are goblins doing far into the pass, anyway? From what I've seen in the area, this is not an appropriate climate for their kind.~ */ GOTO 8
  IF ~~ THEN REPLY #964 /* ~I'm sorry, Jermsy, but I have to go now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.7 2.0 2.7 4.0 4.1 5.0
  SAY #965 /* ~Don't worry about me. I'll go to the temple in Kuldahar. I know the way. Now that the goblins are dead, it'll be easy to get there! Bye!~ */
  IF ~~ THEN REPLY #2318 /* ~Farewell, Jermsy.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1 5.1 7.0 7.1 7.2 8.0
  SAY #966 /* ~But... but... what am I supposed to do now?~ */
  IF ~~ THEN REPLY #967 /* ~I'll take care of you until we find somewhere you can stay.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,6255)
EscapeArea()
~ GOTO 3
  IF ~~ THEN REPLY #968 /* ~I suppose you can tag along with me until I find someplace to drop you off.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,17342)
EscapeArea()
~ GOTO 3
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #969 /* ~Claw your way to survival or die. You're not my problem, whelp.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,18709)
EscapeArea()
~ GOTO 6
  IF ~~ THEN REPLY #970 /* ~Er... I don't know. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3 2.3
  SAY #971 /* ~What lesson were the gods trying to teach me?~ */
  IF ~  CheckStatGT(LastTalkedToBy,14,WIS)
~ THEN REPLY #972 /* ~I can't know the will of the gods, but I can say that death is not the end of existence. It is the beginning of a new life. Come with me. I will take you to people who can care for you better than I.~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,6255)
EscapeArea()
~ GOTO 3
  IF ~  CheckStatLT(LastTalkedToBy,15,WIS)
~ THEN REPLY #973 /* ~Er... I don't know, exactly. As I said, the gods move in mysterious ways and... well, it's pretty complicated. Sorry, little boy.~ */ GOTO 4
  IF ~~ THEN REPLY #974 /* ~Sorry, but I have to go now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2 1.4 2.2 2.4 4.2
  SAY #975 /* ~Aaaaaaaaaagh!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.5 1.6 2.5 2.6
  SAY #976 /* ~Things like what?~ */
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GENEUTRAL)
~ THEN REPLY #977 /* ~Weal and woe, both shift in the course of one's existence on this world. The blessing of Tymora and the black kiss of Beshaba are equal partners in each person's life.~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #978 /* ~All beings struggle against the other creatures of the world. It is our lot in this world to strive for life in accordance with... or against nature. But in the end, we will all die and give rise to new life. It is in the nature of things to live and die, my child.~ */ GOTO 4
  IF ~~ THEN REPLY #979 /* ~You have to figure that out on your own, my child.~ */ GOTO 4
  IF ~~ THEN REPLY #980 /* ~I have to go now. Sorry, little boy. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.8 1.9 2.8 2.9
  SAY #981 /* ~I dunno. I keep hearing one of them say that their head hurts. Sometimes they growl and howl, too. Like they're in pain.~ */
  IF ~~ THEN REPLY #982 /* ~Hmmm. Interesting.~ */ GOTO 4
  IF ~~ THEN REPLY #983 /* ~Thanks, kid. Farewell.~ */ EXIT
END
