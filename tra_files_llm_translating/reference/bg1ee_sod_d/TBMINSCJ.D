// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TBMINSCJ.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TBMINSCJ~

IF ~  HPPercentLT(Myself,50)
Global("Hurt","LOCALS",0)
AreaCheck("TU0018")
~ THEN BEGIN 0 // from:
  SAY #30139 /* ~Я получил тяжелое ранение, и Бу очень сильно напуган. Пусть Бранвен полечит мои раны, иначе ты рискуешь остаться с осиротевшим хомяком.~ [TTMINS92] */
  IF ~~ THEN DO ~SetGlobal("Hurt","LOCALS",1)
~ EXIT
END

IF ~  PartyHasItem("ttsword1")
Global("GotSword","LOCALS",0)
~ THEN BEGIN 1 // from:
  SAY #30140 /* ~Прекрасный меч. Прекрасный БЛЕСТЯЩИЙ меч. Используй его с умом, ибо он явно зачарован. У Бу на такие вещи глаз наметан.~ [TTMINS93] */
  IF ~~ THEN DO ~SetGlobal("GotSword","LOCALS",1)
~ EXIT
END
