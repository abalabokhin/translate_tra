// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARMAT01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARMAT01~

IF ~~ THEN BEGIN 0 // from:
  SAY #64694 /* ~No, the countess must be mad with grief! There must be some mistake!~ [SARMAT07] */
  IF ~~ THEN EXTERN ~SARCPT01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64695 /* ~Why are you doing this, Countess? I am Ardic's friend! Your son and I grew up together!~ [SARMAT08] */
  IF ~~ THEN EXTERN ~SARKIS01~ 1
END

IF ~Global("MateoJob","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #64716 /* ~Who are you? Are you here to further torment me, to heap more scorn upon my head?~ [SARMAT09] */
  IF ~~ THEN REPLY #64717 /* ~My name is <CHARNAME>. I think you've been framed.~ */ GOTO 3
  IF ~~ THEN REPLY #64718 /* ~I am <CHARNAME>. I want to ask you some questions.~ */ GOTO 4
  IF ~~ THEN REPLY #64719 /* ~I just came to see them chop off your head, traitor! ~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0
  SAY #64720 /* ~Praise Waukeen, someone who believes me! ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #64721 /* ~You may ask, but no one believes my answers. The words of the countess have condemned me in the eyes of everyone.~ */
  IF ~~ THEN REPLY #64722 /* ~I believe you are innocent, Mateo.~ */ GOTO 3
  IF ~~ THEN REPLY #64723 /* ~Why would the countess make up such a story?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #64724 /* ~I am no traitor! Only the words of the countess have put me here!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.1 5.0
  SAY #64725 /* ~I cannot understand why she would falsely accuse me. She is a good woman. When I was growing up with Ardic, her son, she was like a second mother to me.~ [SARMAT10] */
  IF ~~ THEN REPLY #64726 /* ~Maybe she and Ardic planned this as revenge for what Gromnir did to her husband.~ */ GOTO 8
  IF ~~ THEN REPLY #64727 /* ~I thought it was pretty obvious she was lying to Captain Samand.~ */ GOTO 9
  IF ~~ THEN REPLY #64728 /* ~I didn't ask for your life story, traitor. I'm just here to watch you suffer.~ */ UNSOLVED_JOURNAL #65028 /* ~Betrayal at the gates

Mateo claims he is innocent and cannot understand why the countess would accuse him. Perhaps it is tied to her missing son? I should talk to the countess to see if she is hiding anything.~ */ GOTO 7
  IF ~~ THEN REPLY #64732 /* ~Maybe that merchant, Kiser Jhaeri, is involved?~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #64729 /* ~You cannot make me suffer more than I already am. I have nothing more to say to you. Talk to the countess if you want your answers.~ */
  IF ~~ THEN DO ~SetGlobal("MateoJob","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #64730 /* ~No, that is not possible. If Ardic or his mother felt anything when Gromnir banished the count, it was only relief. He was a brutal, savage man. They are better off without him.~ */
  IF ~~ THEN REPLY #64735 /* ~Could the countess be under some type of duress?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.1 8.0 10.0
  SAY #64731 /* ~The countess did seem to be acting strangely when she spoke to Captain Samand. At first, I thought it was grief over Ardic's loss, but now I think there may be something more sinister afoot.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 6.3
  SAY #64733 /* ~I do not know if Kiser is involved, but if he is, the countess herself may be in as much danger as I am. Kiser is devious, and maybe he has some hold over her.~ */
  IF ~~ THEN GOTO 9
END

IF ~Global("CountessJob","GLOBAL",0)
Global("MateoJob","GLOBAL",1)~ THEN BEGIN 11 // from: 9.0
  SAY #64734 /* ~I regret that there is nothing more I can tell you. You must speak to the countess at her home to find the reasons behind her actions.~ [SARMAT11] */
  IF ~~ THEN DO ~SetGlobal("MateoJob","GLOBAL",1)~ UNSOLVED_JOURNAL #65028 /* ~Betrayal at the gates

Mateo claims he is innocent and cannot understand why the countess would accuse him. Perhaps it is tied to her missing son? I should talk to the countess to see if she is hiding anything.~ */ EXIT
END

IF ~Global("CountessJob","GLOBAL",1)~ THEN BEGIN 12 // from:
  SAY #64736 /* ~Who... who goes there? You... are you real? Or are you just another of my fevered hallucinations?~ [SARMAT12] */
  IF ~~ THEN REPLY #64737 /* ~Hallucinations? What are you talking about?~ */ GOTO 13
  IF ~~ THEN REPLY #64739 /* ~I assure you I am quite real.~ */ GOTO 13
  IF ~Global("KiserJob","GLOBAL",0)~ THEN REPLY #64740 /* ~I need Ardic's testimony to prove your innocence, Mateo. ~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #64738 /* ~I fear I am going crazy in this cell. Sometimes, when it is quiet, I imagine I can hear Ardic's voice, calling as if from a great distance. ~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #64979 /* ~But you cannot help me, no matter whether you be of flesh or a mere vision of my tortured mind. Please just let me descend into the soothing embrace of madness!~ */
  IF ~~ THEN EXIT
END
