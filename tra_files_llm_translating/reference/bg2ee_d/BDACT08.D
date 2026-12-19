// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDACT08.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDACT08~

IF ~Global("BardPlot1","GLOBAL",46)~ THEN BEGIN 0 // from:
  SAY #41628 /* ~What... what transpires here? A ruin, a castle... is it abandoned and empty? Is there no one to tell me where I am? Oh, I shall die here alone...~ */
  IF ~~ THEN EXTERN ~BDACT05~ 36
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41629 /* ~Wait, good sir! What do you mean? Why must I leave?~ */
  IF ~~ THEN EXTERN ~BDACT05~ 38
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41630 /* ~But... have you no name, good sir? Is my savior a blank enchantment in this place?~ */
  IF ~~ THEN EXTERN ~BDACT05~ 39
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41631 /* ~No, for I know the name not, Your Grace. But I... I am Karenina.~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",47)
StartCutSceneMode()
StartCutScene("Cut31m")~ EXIT
END

IF ~Global("BardPlot1","GLOBAL",47)~ THEN BEGIN 4 // from:
  SAY #41632 /* ~Why do you turn me away, good Velden? Why are you so cold?~ */
  IF ~~ THEN EXTERN ~BDACT05~ 40
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41635 /* ~But why? I do not see! Will you live your years in this empty hall, barren and friendless? Is that your life? Is that all?~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #41636 /* ~Take your passion while you may, good Velden! Accept my love and warm your hearth this once!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 42
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41638 /* ~No, my love! Be touched by pain and be alive! Accept this... kiss... Forget your endless years and thrive...~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31n")~ EXIT
END

IF ~Global("BardPlot1","GLOBAL",52)
Global("Doonce","LOCALS",0)~ THEN BEGIN 8 // from:
  SAY #41685 /* ~What... what transpires here? A ruin, a castle... is it abandoned and empty?~ */
  IF ~~ THEN DO ~SetGlobal("playmistake","GLOBAL",0)
SetGlobal("Doonce","LOCALS",1)~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #41686 /* ~Is there no one who might tell me where I am, in this desert of ice and snow? Oh, I shall die here alone...~ */
  IF ~~ THEN REPLY #41687 /* ~You shall not die today, woman of the lands below. I shall call my servant to tend to you, but then you must be quickly gone, I fear.~ */ DO ~IncrementGlobal("playmistake","GLOBAL",1)~ GOTO 11
  IF ~~ THEN REPLY #41688 /* ~You shall not die here this day, woman of the lands below. I shall call my servant to tend to you, quickly. But then you must go, I fear.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #41689 /* ~Wait, good sir! What do you mean? Why must I leave?~ */
  IF ~~ THEN REPLY #41691 /* ~Ask no more questions, woman, but come inside from the cold. The keep is warm enough for now, and the boy will come as he was told.~ */ GOTO 12
  IF ~~ THEN REPLY #41692 /* ~Ask no more questions, woman, just do as you're told. The keep is warm enough for now, and only fools stay out in the cold.~ */ DO ~IncrementGlobal("playmistake","GLOBAL",1)~ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #41690 /* ~Er... wait! Wait, good sir! What do you mean? Why must I leave?~ */
  IF ~~ THEN REPLY #41693 /* ~Ask no more questions, woman, but come inside from the cold. The keep is warm enough for now, and the boy will come as he was told.~ */ GOTO 12
  IF ~~ THEN REPLY #41694 /* ~Ask no more questions, woman, just do as you're told. The keep is warm enough for now, and only fools stay out in the cold.~ */ DO ~IncrementGlobal("playmistake","GLOBAL",1)~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 10.1 11.0 11.1
  SAY #41695 /* ~But... have you no name, good sir? Is my savior a blank enchantment in this place?~ */
  IF ~~ THEN REPLY #41696 /* ~I... am the wizard Velden. Does this frighten you?~ */ GOTO 13
  IF ~~ THEN REPLY #41697 /* ~I... am the wizard known as Velden. Does this scare you?~ */ DO ~IncrementGlobal("playmistake","GLOBAL",3)~ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #41698 /* ~No, for I know the name not, Your Grace. But I... I am Karenina.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31r2")~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #41699 /* ~Er... no, for I... know the name not, Your Grace. But I... I am Karenina.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("Cut31r2",FALSE)
~ EXIT
END

IF ~Global("BardPlot1","GLOBAL",52)~ THEN BEGIN 15 // from:
  SAY #41700 /* ~Why do you turn me away, good Velden? Why are you so cold?~ */
  IF ~~ THEN REPLY #41701 /* ~You do not understand... I have watched centuries... unfold. You are but a passing flame. I cannot embrace you as you wish, Karenina; this cannot be.~ */ GOTO 16
  IF ~~ THEN REPLY #41702 /* ~You do not understand... I have watched ages unfold. You are but a passing flame. I cannot love you as you ask... Karenina; this cannot be.~ */ DO ~IncrementGlobal("playmistake","GLOBAL",1)~ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #41703 /* ~But why? I do not see! Will you live your years in this empty hall, barren and friendless? Is that your life? Is that all?~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #41704 /* ~Take your passion while you may, good Velden! Accept my love and warm your hearth this once!~ */
  IF ~~ THEN REPLY #41705 /* ~To accept... would be a pain for me I could not bear. Do not do this to me, good Karenina; I beg you, flee from here...~ */ DO ~IncrementGlobal("playmistake","GLOBAL",1)~ GOTO 19
  IF ~~ THEN REPLY #41706 /* ~To accept... would be a pain for me I cannot speak. Do not do this, good Karenina; I beg you, fly away...~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #41707 /* ~No, my lord! Be touched by pain and be alive!~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #41708 /* ~Er... no, my lord! Be... touched by pain and be alive!~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 18.0 19.0
  SAY #41709 /* ~Accept this... kiss... forget your endless years and thrive...~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31s")~ EXIT
END
