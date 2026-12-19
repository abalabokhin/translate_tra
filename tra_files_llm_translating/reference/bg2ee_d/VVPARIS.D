// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVPARIS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVPARIS~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #41309 /* ~You really should reconsider. You know it is in your best interests.~ */
  IF ~~ THEN EXTERN ~VVSHAD6~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41313 /* ~Mere stories, told to frighten you into staying with a dying organization. Why would they fear competition? Because they are weak. ~ */
  IF ~~ THEN EXTERN ~VVSHAD6~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41317 /* ~Nonsense. They were as free in their wills as you are now. As you are now.~ */
  IF ~~ THEN DO ~SetGlobal("CharmedShad6","GLOBAL",1)
ReallyForceSpell("vvshad6",VAMPIRE_DOMINATION)
ActionOverride("vvshad6",ClearAllActions())
ActionOverride("vvshad6",Wait(2))~ EXIT
END

IF ~True()~ THEN BEGIN 3 // from:
  SAY #41332 /* ~As you are now. There, isn't that better? Whom do you follow now? Shhhh, yes, I know.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #41333 /* ~I see you lurking about over there! I think it would be best if you moved on. No need in you losing your life over something as simple as this.~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN GOTO 5
  IF ~Global("WorkingForBodhi","GLOBAL",0)
Global("WorkingForAran","GLOBAL",0)~ THEN GOTO 6
  IF ~Global("WorkingForAran","GLOBAL",1)~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #41336 /* ~Ahh, it is you, <CHARNAME>. The recruiting of Shadow Thief guild members continues quite well, don't you think? This spry little fellow has decided to join the mistress's cause.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #41337 /* ~Ahh, I know of you. This is your end if you fail the choosing when the time comes. Ours shall be the stronger guild, and you shall serve it well. Remember.~ */
  IF ~~ THEN DO ~ActionOverride("vvshad6",ClearAllActions())
ActionOverride("vvshad6",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #41338 /* ~You? I know of you. I fear you are in the wrong place at the wrong time, and certainly acting for the wrong side. This is the fate for all of you. Shall I make him dance? Yes, I think so!~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #41345 /* ~Not a prize specimen, perhaps, but every little bit shall help, I am sure. I am sure the plan is epic in design. Good eve to you, <CHARNAME>; I must return to the mistress's chambers.~ */
  IF ~~ THEN DO ~ActionOverride("vvshad6",ClearAllActions())
ActionOverride("vvshad6",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #41346 /* ~Attack them, slave! Attack those you would call <PRO_BROTHERSISTER>!~ */
  IF ~~ THEN DO ~ActionOverride("vvshad6",Enemy())
Enemy()~ EXIT
END
