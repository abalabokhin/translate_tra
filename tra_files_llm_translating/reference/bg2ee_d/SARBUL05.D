// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARBUL05.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARBUL05~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71431 /* ~You got some business with us? Think hard on this, because you don't *want* to have business with us!~ */
  IF ~~ THEN REPLY #71432 /* ~Leave these elves alone. They aren't bothering anybody.~ */ GOTO 1
  IF ~~ THEN REPLY #71433 /* ~I suggest you leave immediately lest I bring justice raining down upon your head!~ */ GOTO 1
  IF ~~ THEN REPLY #71434 /* ~I just came over to watch the fun. You gonna kill these refugees or what?~ */ DO ~ReputationInc(-1)
DialogInterrupt(FALSE)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #71435 /* ~Figures... you find elves, you find elf-lovers! Mind your own business, and you won't get hurt.~ */
  IF ~~ THEN REPLY #71437 /* ~This is my business... now back off or feel the wrath of a child of Bhaal!~ */ GOTO 5
  IF ~~ THEN REPLY #71438 /* ~Fine, I don't want any trouble.~ */ GOTO 4
  IF ~~ THEN REPLY #71439 /* ~You had your chance... now it's killing time!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #71436 /* ~Hah! I like your style. Right to the point. Well, boys... you heard the <PRO_MANWOMAN>! Let's rid this town of these elven refugee scum!~ */
  IF ~~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXIT
  IF ~IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~KORGA25J~ 12
  IF ~IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~VICON25J~ 32
  IF ~IsValidForPartyDialog("Edwin")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~EDWIN25J~ 9
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~KELDO25J~ 12
  IF ~IsValidForPartyDialog("Mazzy")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~MAZZY25J~ 8
  IF ~IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~JAHEI25J~ 38
  IF ~IsValidForPartyDialog("Anomen")
Alignment("Anomen",MASK_GOOD)~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())~ EXTERN ~ANOME25J~ 33
  IF ~IsValidForPartyDialog("Aerie")~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())
~ EXTERN ~AERIE25J~ 32
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #71440 /* ~You must be new here. Well, you're going to learn how things work in Saradush. And it's going to be a hard lesson!~ */
  IF ~~ THEN DO ~SetGlobal("BulliesAttackElves","AR5000",2)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #71441 /* ~Smart move... now clear out and leave us to our fun.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #73377 /* ~A Bhaalspawn? Look, we were just having some fun. We don't want no trouble with you—we ain't stupid! We'll leave the pointy-ears alone.~ */
  IF ~~ THEN DO ~SetGlobal("BulliesLeaveElves","GLOBAL",1)
~ EXIT
END
