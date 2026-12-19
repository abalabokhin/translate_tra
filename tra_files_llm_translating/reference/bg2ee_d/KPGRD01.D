// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPGRD01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPGRD01~

IF ~~ THEN BEGIN 0 // from:
  SAY #40333 /* ~I... I only meant...~ */
  IF ~~ THEN EXTERN ~KPCAPT02~ 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40337 /* ~I... I thank you, my <PRO_LADYLORD>... I truly expected to... to...~ */
  IF ~~ THEN EXTERN ~KPCAPT02~ 14
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40343 /* ~Me, my <PRO_LADYLORD>? I... I'm sorry, my <PRO_LADYLORD>, I never meant for this to—~ */
  IF ~~ THEN EXTERN ~KPCAPT02~ 16
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40345 /* ~Well... I never intended to steal from you, my <PRO_LADYLORD>. But... my wife... she's come down awfully sick. I've had healers and priests come to see her, but they say a simple spell won't do.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #40346 /* ~Special medicines are needed, expensive ones. I... I could never afford such an expense. But... but I CAN'T just watch my wife DIE!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #40347 /* ~I'm so sorry, my <PRO_LADYLORD>... I just thought... a few things won't be missed. Small things. Maybe... maybe I would be able to sell them... and save up enough to... to...~ */
  IF ~~ THEN REPLY #40348 /* ~I see. That is not an excuse. Take this man away and execute him immediately.~ */ EXTERN ~KPDOMO01~ 59
  IF ~~ THEN REPLY #40349 /* ~I see. I shall be lenient, then, and only expel you from the guard. Take him away.~ */ EXTERN ~KPDOMO01~ 60
  IF ~~ THEN REPLY #40350 /* ~I think I understand. I shall forgive you this once, Lastin. But any further thefts, and your life is immediately forfeit.~ */ EXTERN ~KPCAPT02~ 17
  IF ~~ THEN REPLY #40351 /* ~How much are these medicines, Lastin?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #40353 /* ~And... and I can keep my job here? Oh, th-thank you, my <PRO_LADYLORD>, thank you! I... I will never do it again, I promise!~ */
  IF ~~ THEN EXTERN ~KPCAPT02~ 18
END

IF ~~ THEN BEGIN 7 // from: 5.3
  SAY #40355 /* ~They are... they come to 500 gold pieces, my <PRO_LADYLORD>. I... I shall never be able to afford such an amount. Not if I... live... to be a hundred.~ */
  IF ~PartyGoldGT(499)~ THEN REPLY #40356 /* ~Then I shall pay for the medicines myself to spare this woman. Next time, come and ask me yourself.~ */ DO ~TakePartyGold(500)
IncrementGlobal("KPRevolt","GLOBAL",-1)
~ GOTO 8
  IF ~~ THEN REPLY #40357 /* ~That is a very large sum indeed. I wish I could help you.~ */ GOTO 9
  IF ~~ THEN REPLY #40358 /* ~That's a tough break. Did you really think you could collect all that from the keep? You are a fool.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #40359 /* ~You... you will? Oh, thank you, my <PRO_LADYLORD>! THANK YOU! You... you are more generous than I could have possibly dreamed!~ */
  IF ~~ THEN REPLY #40360 /* ~But there is still the matter of your crime. I cannot overlook it. You must be executed immediately.~ */ GOTO 11
  IF ~~ THEN REPLY #40361 /* ~But there is still the matter of your crime. You cannot serve in the guard any longer. Expel him, and take him back to his home.~ */ GOTO 12
  IF ~~ THEN REPLY #40362 /* ~I shall let the matter of your crime pass for now. If it happens again, that will be a different story. Next time... use better judgment, Lastin.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #40363 /* ~I... I know, my <PRO_LADYLORD>. I wish I could help my wife.~ */
  IF ~~ THEN REPLY #40364 /* ~I cannot overlook your actions, however. Take him away and execute him immediately.~ */ EXTERN ~KPDOMO01~ 59
  IF ~~ THEN REPLY #40365 /* ~I cannot overlook what you have done. You are expelled from the guard, Lastin. Go home.~ */ EXTERN ~KPDOMO01~ 60
  IF ~~ THEN REPLY #40366 /* ~You will not help her by stealing. I shall overlook what you have done... this time. Any further thefts and you will pay with your life.~ */ EXTERN ~KPCAPT02~ 17
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #40367 /* ~I... yes, my <PRO_LADYLORD>. A... desperate... fool. I only wanted to... to save her. To try.~ */
  IF ~~ THEN REPLY #40368 /* ~Be that as it may, I cannot overlook your crime. Execute him immediately.~ */ EXTERN ~KPDOMO01~ 59
  IF ~~ THEN REPLY #40369 /* ~You can still try, but not in this keep. You are hereby expelled from the guard, Lastin.~ */ EXTERN ~KPDOMO01~ 60
  IF ~~ THEN REPLY #40370 /* ~Indeed. I shall forgive your actions for now since they were borne of desperation. Do not do this again, Lastin.~ */ EXTERN ~KPCAPT02~ 17
END

IF ~~ THEN BEGIN 11 // from: 8.0
  SAY #40371 /* ~If... if it means my wife is to be cured, I will gladly accept my punishment. I wish... I wish I had known you were a kind <PRO_MANWOMAN> sooner, my <PRO_LADYLORD>...~ */
  IF ~~ THEN DO ~IncrementGlobal("KPRevolt","GLOBAL",1)~ EXTERN ~KPCAPT02~ 19
END

IF ~~ THEN BEGIN 12 // from: 8.1
  SAY #40373 /* ~You... you are most generous, my <PRO_LADYLORD>. I shall never forget what you have done for me... never!~ */
  IF ~~ THEN EXTERN ~KPCAPT02~ 14
END

IF ~~ THEN BEGIN 13 // from: 8.2
  SAY #40374 /* ~I... I shall, my <PRO_LADYLORD>, I shall! Th-thank you! I shall never forget this!~ */
  IF ~~ THEN EXTERN ~KPCAPT02~ 20
END
