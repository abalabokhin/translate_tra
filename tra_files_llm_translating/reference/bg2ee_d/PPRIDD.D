// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPRIDD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPRIDD~

IF ~  !PartyHasItem("MISC9A")
!PartyHasItem("MISC8Z")
~ THEN BEGIN 0 // from:
  SAY #51520 /* ~Only builder may pass. His hand alone shall open the way once focus of power is restored.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #62156 /* ~Escaping the asylum

I must find the "hand of the builder" to advance. I'm not sure what that means.~ */ EXIT
END

IF ~  PartyHasItem("MISC9A")
!PartyHasItem("MISC8Z")
~ THEN BEGIN 1 // from:
  SAY #51656 /* ~The hand of the builder may open the way, but focus of power must first be restored.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #62157 /* ~Escaping the asylum

I must also find the "focus of power" to advance. I'm not sure what that means. Perhaps it some sort of magic device or crystal.~ */ EXIT
END

IF ~  !PartyHasItem("MISC9A")
PartyHasItem("MISC8Z")
~ THEN BEGIN 2 // from:
  SAY #51657 /* ~Focus of power can be restored, but only the hand of the builder may open the passage.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #62156 /* ~Escaping the asylum

I must find the "hand of the builder" to advance. I'm not sure what that means.~ */ EXIT
END

IF ~  PartyHasItem("MISC9A")
PartyHasItem("MISC8Z")
~ THEN BEGIN 3 // from:
  SAY #51658 /* ~Focus of power may be restored, and the hand of the builder opens the passage. The way is open.~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
DisplayString(Myself,48476)
EraseJournalEntry(62156)
EraseJournalEntry(62157)
Unlock("HeadDoor")
OpenDoor("HeadDoor")
AddXPObject(Player1,29500)
AddXPObject(Player2,29500)
AddXPObject(Player3,29500)
AddXPObject(Player4,29500)
AddXPObject(Player5,29500)
AddXPObject(Player6,29500)
SetGlobal("openHead","AR1512",1)
SetInterrupt(TRUE)
~ UNSOLVED_JOURNAL #10140 /* ~Escaping the asylum

It seems I have collected the hand of the creator and the crystal that the door needed. The way is open... hopefully for me to escape, although somehow I doubt it is this easy.~ */ EXIT
END
