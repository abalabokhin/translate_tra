// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB9~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31113 /* ~В храмах можно поговорить со жрецами точно так же, как с владельцами гостиниц. Они часто предлагают множество полезных услуг, в храмах, как правило, можно подлечиться, приобрести особые предметы или опознать сокровища, найденные во время путешествий.~ */
  IF ~~ THEN EXIT
END
