// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : REVEN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~REVEN3~

IF ~  !PartyHasItem("DAGG03")
~ THEN BEGIN 0 // from:
  SAY #10256 /* ~Ворюга заплатит СМЕРТЬЮ! ВЕРНИ! ВЕРНИ кинжал!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  PartyHasItem("DAGG03")
~ THEN BEGIN 1 // from:
  SAY #10257 /* ~Кинжал! У тебя кинжал. Отдай его МНЕ! Теперь смогу успокоиться, успокоиться навеки...~ */
  IF ~~ THEN REPLY #10463 /* ~Прежде чем я отдам тебе кинжал, ты должен дать мне что-нибудь взамен.~ */ GOTO 2
  IF ~~ THEN REPLY #10464 /* ~О каком именно кинжале ты говоришь?~ */ GOTO 3
  IF ~~ THEN REPLY #10465 /* ~Забирай свой кинжал и оставь меня в покое, проклятая нежить!~ */ GOTO 4
  IF ~~ THEN REPLY #10466 /* ~Я не отдам тебе кинжал. Возвращайся в могилу, воскресшая тварь!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.3 3.1
  SAY #10628 /* ~Ты... не... отдаешь кинжал. Если не отдашь кинжал... ты умрешь...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #10629 /* ~Кинжал... того, кто убил меня... кинжал Алатоса...~ */
  IF ~~ THEN REPLY #10630 /* ~Забирай свой кинжал и оставь меня в покое, проклятая нежить!~ */ GOTO 4
  IF ~~ THEN REPLY #10631 /* ~Я не отдам тебе кинжал. Возвращайся в могилу, воскресшая тварь!~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.0
  SAY #10632 /* ~Наконец-то... кинжал...~ */
  IF ~~ THEN DO ~TakePartyItem("DAGG03")
DestroyItem("DAGG03")
AddexperienceParty(900)
Kill("REVEN")
~ EXIT
END
