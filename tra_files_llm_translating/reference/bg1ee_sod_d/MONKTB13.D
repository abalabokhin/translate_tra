// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB13.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB13~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31112 /* ~Купить предметы можно, поговорив с владельцем магазина или гостиницы. Также можно отдохнуть, сняв комнату, послушать разные слухи за кружкой эля или попытаться что-нибудь украсть. На экране Покупки/Продажи предметы, которые выбранный в данный момент персонаж не может использовать (из-за запретов, налагаемых классом), будут выделены красной заливкой, но это не значит, что ими не сможет воспользоваться другой персонаж.~ */
  IF ~~ THEN EXIT
END
