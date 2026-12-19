// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DTHERIK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DTHERIK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5067 /* ~You are not welcome here. Leave this place.~ */
  IF ~~ THEN REPLY #5731 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #5732 /* ~Why am I not welcome here?~ */ GOTO 3
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~~ THEN REPLY #5734 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 7
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #5735 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #5738 /* ~Why have you returned? You are not welcome here. Leave this place.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #5732 /* ~Why am I not welcome here?~ */ GOTO 3
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 7
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #5749 /* ~I am... Therik. My brethren and I guard this crypt against intruders... Leave this place.~ */
  IF ~~ THEN REPLY #5732 /* ~Why am I not welcome here?~ */ GOTO 3
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 7
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.0
  SAY #5756 /* ~You are not one of the faithful. Only a follower of the faith may enter here. Leave this place.~ */
  IF ~~ THEN REPLY #5757 /* ~What faith is it that you speak of?~ */ GOTO 4
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 7
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #5762 /* ~Myrkul, Lord of the Dead, holds sway here. Embrace Myrkul, become one of the brethren. Then you will be welcome among us. Otherwise, leave this place.~ */
  IF ~~ THEN REPLY #5763 /* ~Become undead? Is that what you are saying?~ */ GOTO 5
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 7
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #5768 /* ~Yes... Embrace Myrkul. Become one of the brethren. Otherwise, leave this place.~ */
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 7
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 0.2 1.2 2.1 3.1 4.1 5.0 7.1 8.0 9.0 10.0 11.0 12.0
  SAY #5773 /* ~Then you shall die. Make peace with your god in what little time you have on this earth... Brethren! Slay this intruder!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3 1.3 2.2 3.2 4.2 5.1
  SAY #5777 /* ~Kuldahar... That name is not familiar to me. I know nothing of Kuldahar. Seek elsewhere. Leave this place.~ */
  IF ~~ THEN REPLY #2611 /* ~If you are not responsible, then who is?~ */ GOTO 8
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #5782 /* ~I... do not know. I tire of these questions. Leave this place.~ */
  IF ~~ THEN REPLY #5733 /* ~I have no intention of leaving here.~ */ GOTO 6
  IF ~  !PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ DO ~StartCutScene("vstherc1")
~ EXIT
  IF ~  PartyHasItem("KeyGate")
~ THEN REPLY #1502 /* ~Very well, farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 0.5 1.5 2.4 3.4 4.4 5.3 7.3 8.2
  SAY #5793 /* ~Wait... The key. It is in your possession. Give me the key, and then you may leave this place.~ */
  IF ~~ THEN REPLY #5794 /* ~No, I will not give you the key.~ */ GOTO 6
  IF ~~ THEN REPLY #5795 /* ~What key is it that you speak of?~ */ GOTO 10
  IF ~~ THEN REPLY #5797 /* ~Can you tell me what this key is for?~ */ GOTO 11
  IF ~~ THEN REPLY #5798 /* ~Very well, here is the key. Farewell.~ */ DO ~TakePartyItem("KeyGate")
StartCutScene("vstherc1")
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #5799 /* ~The key. You found it in the statue. Give me the key, and then you may leave this place.~ */
  IF ~~ THEN REPLY #5794 /* ~No, I will not give you the key.~ */ GOTO 6
  IF ~~ THEN REPLY #5797 /* ~Can you tell me what this key is for?~ */ GOTO 11
  IF ~~ THEN REPLY #5798 /* ~Very well, here is the key. Farewell.~ */ DO ~TakePartyItem("KeyGate")
StartCutScene("vstherc1")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.1
  SAY #6066 /* ~It unlocks the tomb... You must not enter there. It is forbidden. Give me the key, and then you may leave this place.~ */
  IF ~~ THEN REPLY #5794 /* ~No, I will not give you the key.~ */ GOTO 6
  IF ~~ THEN REPLY #6068 /* ~What tomb is it that you speak of?~ */ GOTO 12
  IF ~~ THEN REPLY #5798 /* ~Very well, here is the key. Farewell.~ */ DO ~TakePartyItem("KeyGate")
StartCutScene("vstherc1")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #6070 /* ~I will not answer... You must not enter there. It is forbidden. Give me the key, and then you may leave this place.~ */
  IF ~~ THEN REPLY #5794 /* ~No, I will not give you the key.~ */ GOTO 6
  IF ~~ THEN REPLY #5798 /* ~Very well, here is the key. Farewell.~ */ DO ~TakePartyItem("KeyGate")
StartCutScene("vstherc1")
~ EXIT
END
