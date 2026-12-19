// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRWLF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRWLF01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #33559 /* ~You! You will please help? We are lost in this place, adventurers like you! We have been trapped here for days upon days and need a healer's touch most immediately! Come! Come this way!~ */
  IF ~~ THEN REPLY #33560 /* ~You have wounded? I will help them as best I can. Lead on!~ */ GOTO 3
  IF ~~ THEN REPLY #33561 /* ~Adventurers like me? I am here for a personal reason. Why have you come?~ */ GOTO 1
  IF ~~ THEN REPLY #37367 /* ~Why have you been left alone? If you have wounded, would not the orcs just kill you?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #33564 /* ~Er... why do adventurers always come? Ehh... riches and glories... and things. Come! Wounded in here in the small room with one exit. Very safe place.~ */
  IF ~~ THEN REPLY #33565 /* ~A wise place for your wounded then. I will follow and help as best I can.~ */ GOTO 3
  IF ~~ THEN REPLY #33566 /* ~I imagine it is, though I don't think I want to get cornered in a confined space.~ */ GOTO 5
  IF ~~ THEN REPLY #33567 /* ~If it is so safe, why do you have wounded? And why have the orcs let you live?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.2
  SAY #33568 /* ~Err... ah... we have made a deal with them. Yes, that is it. They have let us leave, and we... ah... do not bother them. It is a good deal, I think.~ */
  IF ~~ THEN REPLY #37369 /* ~But you said you were adventurers. Why have you made deals with the orcs?~ */ GOTO 6
  IF ~~ THEN REPLY #37370 /* ~And they let you keep your wounded around here indefinitely?~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0 6.1 8.1
  SAY #33569 /* ~Yes, come this way. Wounded in the back here. Yes. Move in close.~ */
  IF ~~ THEN DO ~OpenDoor("DOOR43")
OpenDoor("DOOR44")
ActionOverride("firwlf02",MoveToPointNoInterrupt([986.2033]))
MoveToPointNoInterrupt([1066.2095])
SetGlobal("WerewolfMove","LOCALS",1)
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 4 // from:
  SAY #37368 /* ~Yes! The ambush worked for first time ever! Falik never believe that it would work, and now we feed!~ */
  IF ~~ THEN DO ~CreateCreature("wolfwe02",[1093.1867],0)
CreateCreature("wolfwe02",[1267.1986],0)
ActionOverride("firwlf02",ForceSpell(Myself,WOLFWERE_CHANGE))
ForceSpell(Myself,GREATER_WOLFWERE_CHANGE)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #37372 /* ~Yes, you do. You should follow in here. It is safe. The orcs let us be safe in there. You should come in.~ */
  IF ~~ THEN REPLY #37373 /* ~But you said you were adventurers. Why have you made deals with the orcs?~ */ GOTO 6
  IF ~~ THEN REPLY #37374 /* ~And they let you keep your wounded around here indefinitely?~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 2.0 5.0 8.0
  SAY #37375 /* ~We... ah... deals? We...~ */
  IF ~~ THEN REPLY #37376 /* ~I'm waiting...~ */ GOTO 7
  IF ~~ THEN REPLY #37377 /* ~I don't want to cause you further stress when you are so obviously upset. I'll follow.~ */ GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #37378 /* ~Ah... You wait no longer! Ambush stupid when you are already in the lair! Firkraag be damned, I kill you for food!~ */
  IF ~~ THEN DO ~CreateCreature("wolfwe02",[1093.1867],0)
CreateCreature("wolfwe02",[1267.1986],0)
ActionOverride("firwlf02",ForceSpell(Myself,WOLFWERE_CHANGE))
ForceSpell(Myself,GREATER_WOLFWERE_CHANGE)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1 5.1
  SAY #37379 /* ~Ah, yes, you see, it is a very good deal. No more talk. You just walk in to help the wounded. Yes.~ */
  IF ~~ THEN REPLY #37380 /* ~You make deals with orcs? What kind of adventurers are you?~ */ GOTO 6
  IF ~~ THEN REPLY #37381 /* ~Very well. We should not keep your wounded waiting.~ */ GOTO 3
END
