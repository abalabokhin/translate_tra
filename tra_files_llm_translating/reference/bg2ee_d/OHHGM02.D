// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHGM02.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHGM02~

IF ~~ THEN BEGIN 0 // from:
  SAY #82151 /* ~Kill them!~ */
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #82165 /* ~Wait! We don't want to fight you!~ */ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #82165 /* ~Wait! We don't want to fight you!~ */ DO ~Shout(64)
~ EXTERN ~DORNJ~ 816
  IF ~~ THEN REPLY #82168 /* ~No, don't kill them! Kill other folk!~ */ EXIT
  IF ~~ THEN REPLY #82274 /* ~Go ahead, monk. Make my day.~ */ EXTERN ~OHHGM03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82385 /* ~They consume the preserved brains of our ancestors.~ */
  IF ~~ THEN REPLY #82386 /* ~Show me where they are. They must pay for these dark deeds.~ */ EXTERN ~OHHKENO~ 6
  IF ~~ THEN REPLY #82387 /* ~Dark creatures from the Underdark eating brains, you say? I think it's time we were going.~ */ EXTERN ~HEXXATJ~ 371
  IF ~~ THEN REPLY #82388 /* ~That's no concern of ours. Where is the scepter of Nan Kung Chi?~ */ EXTERN ~OHHGM01~ 1
END
