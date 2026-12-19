// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KARAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KARAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20458 /* ~They do at that. Do you... recall his tales? They could last for days, a snippet at a time here and there. He built a history, so you felt like you were there.~ */
  IF ~~ THEN REPLY #20467 /* ~He was a fine man, despite his cautious nature. They both were.~ */ GOTO 2
  IF ~~ THEN REPLY #20472 /* ~True... true enough. You are wise to see as such.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0
  SAY #20468 /* ~I think you are right. It is a shame when the dead take the living with them. ~ */
  IF ~~ THEN REPLY #20482 /* ~Ehh! I think I still have a stitch in my leg from lying in that cold cell we were in. It is good to be up and moving.~ [JAHEIR75] */ GOTO 3
  IF ~~ THEN REPLY #20483 /* ~A copper for your thoughts. You are looking rather pensive today. Doubts about your current path, perhaps?~ [JAHEIR77] */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #20476 /* ~Yes, and they are missed. ~ */
  IF ~~ THEN REPLY #20480 /* ~Gorion said he carried much of those that had died. He wished I would not shoulder such a weight, but if I must, it should be in a sturdy pack and not loose in my arms.~ */ GOTO 1
  IF ~~ THEN REPLY #20481 /* ~So it would be behind you, but still with you, and would not obscure your vision.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1 5.0
  SAY #20484 /* ~Perhaps, though I have little choice in changing where I am bound.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #16555 /* ~Cernd's child

We have recovered Cernd's child from Deril. Cernd has renamed the boy Ahsdale and brought him to the druid grove to be reared. He bade me to come and collect him from there after a day or so.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #20486 /* ~I have no doubt in my course. Do you have so little faith in me?~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #16555 /* ~Cernd's child

We have recovered Cernd's child from Deril. Cernd has renamed the boy Ahsdale and brought him to the druid grove to be reared. He bade me to come and collect him from there after a day or so.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #11822 /* ~Who are you, may I ask? Can you tell me anything of this place?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #11861 /* ~Master, thou didst place me here out of kindness, but thou hast forgotten me! Have I simply slipped from thy thoughts? Master, please hear me!~ */
  IF ~~ THEN EXIT
END
