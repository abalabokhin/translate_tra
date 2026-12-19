// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDHSEN.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDHSEN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #75048 /* ~Who goes there?~ [OH75048] */
  IF ~~ THEN REPLY #75049 /* ~Good day to you. My name is <CHARNAME>.~ */ GOTO 1
  IF ~  InParty("dorn")
IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 365
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #75050 /* ~Well met, <CHARNAME>. I am Tennek. What can I do for you?~ [OH75050] */
  IF ~~ THEN REPLY #75051 /* ~I ask nothing more than you've already given. In these troubled times, a simple pleasant greeting is a rare treasure.~ */ GOTO 4
  IF ~~ THEN REPLY #75052 /* ~That depends. There's a few items I could use on my journey: If you or your colleagues have them, there's much we could discuss.~ */ GOTO 5
  IF ~~ THEN REPLY #75053 /* ~You can die quickly and with minimal struggle.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #75054 /* ~If you're making a joke, <CHARNAME>, I should warn you I'm not amused.~ [OH75054] */
  IF ~~ THEN REPLY #75055 /* ~I leave the jokes to jesters. Slaughter's more my style.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #75056 /* ~Then have at you, <PRO_RACE>!~ [OH75056] */
  IF ~~ THEN DO ~SetGlobal("OHD_Camp_hostile","oh5300",1)
SetGlobal("OHD_PostCamp","LOCALS",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #75057 /* ~What you say is all too true. I know not where you go, but I hope your journey is quick and safe.~ [OH75057] */
  IF ~~ THEN REPLY #75058 /* ~Thank you for that, Tennek. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #75059 /* ~What are you looking for?~ [OH75059] */
  IF ~~ THEN REPLY #75060 /* ~Let's see what you have.~ */ DO ~StartStore("OHDHSEN",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #75066 /* ~Hey, Terpfen! You have visitors!~ [OH75066] */
  IF ~~ THEN DO ~SetGlobal("OHD_enter_terpfen","oh5300",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHDCUT04")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #75069 /* ~So you had us stop the caravan so it could catch us? There's a good strategy.~ [OH75069] */
  IF ~~ THEN EXTERN ~OHDHOKK~ 1
END

IF ~~ THEN BEGIN 8 // from:
  SAY #75071 /* ~Well hey, thanks for keeping the rest of us in the loop.~ [OH75071] */
  IF ~~ THEN REPLY #75072 /* ~Cut him some slack. I'm sure he just didn't want you to worry.~ */ GOTO 9
  IF ~~ THEN REPLY #75073 /* ~Priests trade in hidden knowledge. Faulting one for keeping secrets? You may as well curse the wind for blowing.~ */ EXTERN ~OHDHOKK~ 2
  IF ~~ THEN REPLY #75074 /* ~Perhaps you'll find some solace knowing you died well informed.~ */ DO ~SetGlobal("OHD_Camp_hostile","OH5300",1)
SetGlobal("OHD_PostCamp","LOCALS",3)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #75075 /* ~An 'alf-orc blackguard is apparently stalking my caravan. That's something worth worrying about.~ [OH75075] */
  IF ~~ THEN REPLY #75076 /* ~Good point.~ */ EXTERN ~OHDTERP~ 1
END
