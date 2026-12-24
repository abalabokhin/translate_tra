// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BVICON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BVICON~

IF ~  InteractingWith("Kivan")
RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #14500 /* ~Приветствую тебя, дартиир. Знаю, ты считаешь меня врагом, но давай забудем наши разногласия.~ [VICON27] */
  IF ~~ THEN EXTERN ~BKIVAN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14501 /* ~Иблит! Если ты этого хочешь, пусть так и будет.~ [VICON28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14502 /* ~Я больше не поклоняюсь Лолт.~ [VICON29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14503 /* ~Не надо угрожать мне, Киван, это приведет лишь к твоей смерти.~ [VICON30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14504 /* ~Если ты так хочешь умереть, я с удовольствием помогу.~ [VICON31] */
  IF ~~ THEN EXTERN ~BKIVAN~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14587 /* ~Иблит! Раз ты так хочешь, так будет.~ [VICON28] */
  IF ~~ THEN EXTERN ~BKIVAN~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14588 /* ~Я больше не поклоняюсь Лолт.~ [VICON29] */
  IF ~~ THEN EXTERN ~BKIVAN~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14589 /* ~Я больше не поклоняюсь Лолт.~ [VICON29] */
  IF ~~ THEN EXTERN ~BKIVAN~ 8
END

IF ~  InteractingWith("Kivan")
RandomNum(4,2)
~ THEN BEGIN 8 // from:
  SAY #14591 /* ~Приветствую тебя, дартиир. Знаю, ты считаешь меня врагом, но давай забудем наши разногласия.~ [VICON27] */
  IF ~~ THEN EXTERN ~BKIVAN~ 1
END

IF ~  InteractingWith("Kivan")
RandomNum(4,3)
~ THEN BEGIN 9 // from:
  SAY #14592 /* ~Приветствую тебя, дартиир. Знаю, ты считаешь меня врагом, но давай забудем наши разногласия.~ [VICON27] */
  IF ~~ THEN EXTERN ~BKIVAN~ 9
END

IF ~  InteractingWith("Kivan")
~ THEN BEGIN 10 // from:
  SAY #14593 /* ~Приветствую тебя, дартиир. Знаю, ты считаешь меня врагом, но давай забудем наши разногласия.~ [VICON27] */
  IF ~~ THEN EXTERN ~BKIVAN~ 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14597 /* ~Не смей угрожать мне, Киван, это приведет лишь к твоей смерти.~ [VICON30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #14598 /* ~Не смей угрожать мне, Киван, это приведет лишь к твоей смерти.~ [VICON30] */
  IF ~~ THEN EXTERN ~BKIVAN~ 11
END
