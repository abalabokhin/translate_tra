// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIFTG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIFTG01~

IF ~True()
~ THEN BEGIN 0 // from: 1.0
  SAY #29793 /* ~The bridge has fallen and ends in death. Call forth the name to summon the path. What is the bridge?~ */
  IF ~~ THEN REPLY #29794 /* ~I don't understand. What do you wish to know?~ */ GOTO 1
  IF ~~ THEN REPLY #29795 /* ~I refuse to answer now. I will return later.~ */ GOTO 2
  IF ~~ THEN REPLY #29796 /* ~Ruin is my answer.~ */ GOTO 3
  IF ~~ THEN REPLY #29797 /* ~Age is my answer.~ */ GOTO 4
  IF ~~ THEN REPLY #29798 /* ~Mercy is my answer.~ */ GOTO 6
  IF ~~ THEN REPLY #29799 /* ~Existence is my answer.~ */ GOTO 7
  IF ~~ THEN REPLY #29800 /* ~Life is my answer.~ */ GOTO 11
  IF ~~ THEN REPLY #29801 /* ~Disease is my answer.~ */ GOTO 8
  IF ~~ THEN REPLY #29802 /* ~Honor is my answer.~ */ GOTO 9
  IF ~~ THEN REPLY #29815 /* ~Wealth is my answer.~ */ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #29803 /* ~The bridge will rise for those who belong. Speak of the bridge to show you belong. Show you belong or suffer the end. ~ */
  IF ~OR(5)
!InParty("Minsc")
Dead("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
Global("MinscRiftg01a","GLOBAL",1)
~ THEN GOTO 0
  IF ~InParty("Minsc")
See("Minsc")
!Dead("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("MinscRiftg01a","GLOBAL",0)
~ THEN DO ~SetGlobal("MinscRiftg01a","GLOBAL",1)
~ EXTERN ~MINSCJ~ 58
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #29816 /* ~The bridge will not rise if you do not belong. Speak of the bridge to show you belong.~ */
  IF ~~ THEN DO ~SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #29817 /* ~Ruin may end in death, but not always, and not with certainty. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #29818 /* ~Age is the process by which you reach death, but not always. It is a symptom, but not an absolute.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0 6.0 7.0 8.0 9.0 10.0
  SAY #29819 /* ~You have failed. Death sends a servant to educate.~ */
  IF ~~ THEN DO ~CreateCreatureObjectEffect("RIFTCR01","SPCLOUD1",Myself)
SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.4
  SAY #29820 /* ~Mercy has no bearing on death, unless granted to prevent it.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 0.5
  SAY #29821 /* ~Existence does not end with death. Existence transcends the end of the body.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 0.7
  SAY #29822 /* ~Disease can be cured, though the means may be hidden.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 0.8
  SAY #29823 /* ~Honor can cause the deaths of many, though it may prevent them just as likely.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 0.9
  SAY #29824 /* ~Though it may be purchased for a few coins, death is no symptom of wealth.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 11 // from: 0.6
  SAY #29825 /* ~Life is the bridge that must end in death, though duty may hold it at bay. You have spoken of the bridge, but this alone is not enough.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 15.0
  SAY #29826 /* ~You are not alone on the bridge. Call forth the name to summon the path. It travels with you, and through it you travel, and yet it does leave you behind. Who is with you?~ */
  IF ~~ THEN REPLY #29827 /* ~I thought there was only one question.~ */ GOTO 15
  IF ~~ THEN REPLY #29828 /* ~I will return later to answer your riddle.~ */ GOTO 14
  IF ~~ THEN REPLY #29829 /* ~The bridge is my answer.~ */ GOTO 17
  IF ~~ THEN REPLY #29830 /* ~Life is my answer.~ */ GOTO 19
  IF ~~ THEN REPLY #29831 /* ~My father is my answer.~ */ GOTO 20
  IF ~~ THEN REPLY #29832 /* ~Charity is my answer.~ */ GOTO 21
  IF ~~ THEN REPLY #29833 /* ~The air is my answer.~ */ GOTO 22
  IF ~~ THEN REPLY #29834 /* ~Friendship is my answer.~ */ GOTO 23
  IF ~~ THEN REPLY #29847 /* ~Time is my answer.~ */ GOTO 25
  IF ~~ THEN REPLY #29848 /* ~The road is my answer.~ */ GOTO 24
END

IF ~~ THEN BEGIN 13 // from:
  SAY #29835 /* ~You have failed. Death sends a servant to educate.~ */
  IF ~~ THEN DO ~CreateCreatureObjectEffect("RIFTCR01","SPCLOUD1",Myself)
SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXTERN ~MINSCJ~ 59
END

IF ~~ THEN BEGIN 14 // from: 12.1 26.1
  SAY #29837 /* ~You begin again when you return. All questions will summon the path or none will.~ */
  IF ~~ THEN DO ~SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.0
  SAY #29844 /* ~There are as many as there are, no less and no more.~ */
  IF ~OR(5)
!InParty("Minsc")
Dead("Minsc")
!See("Minsc")
StateCheck("Minsc",STATE_SLEEPING)
Global("MinscRiftg01b","GLOBAL",1)
~ THEN GOTO 12
  IF ~InParty("Minsc")
See("Minsc")
!Dead("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("MinscRiftg01b","GLOBAL",0)
~ THEN DO ~SetGlobal("MinscRiftg01b","GLOBAL",1)
~ EXTERN ~MINSCJ~ 60
END

IF ~~ THEN BEGIN 16 // from:
  SAY #29856 /* ~You have failed. Death sends a servant to educate.~ */
  IF ~~ THEN DO ~CreateCreatureObjectEffect("RIFTCR02","SPCLOUD1",Myself)
SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXTERN ~MINSCJ~ 61
END

IF ~~ THEN BEGIN 17 // from: 12.2
  SAY #29858 /* ~The bridge is the means, but it is not with you, and you are not through it.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0 19.0 20.0 21.0 22.0 23.0 24.0
  SAY #29859 /* ~You have failed. Death sends a servant to educate.~ */
  IF ~~ THEN DO ~CreateCreatureObjectEffect("RIFTCR02","SPCLOUD1",Myself)
SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 12.3
  SAY #29784 /* ~Life is the path. In the end, it is you that will leave it behind.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 20 // from: 12.4
  SAY #29809 /* ~Parentage is with you, but there is no travel through it. It is within.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 21 // from: 12.5
  SAY #29862 /* ~Charity is yours to dispense and abandon as you see fit. It does not leave you unless you will it.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 22 // from: 12.6
  SAY #29863 /* ~The air around you is with you, and you may travel through it, but it does not leave you, though it can be taken.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 23 // from: 12.7
  SAY #29864 /* ~Friendship travels with you, and through it you may travel, but if it leaves you, then it was not truly friendship.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 24 // from: 12.9
  SAY #29866 /* ~The road is with you, and you travel through it, but it does not leave you behind unless you leave it.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 25 // from: 12.8
  SAY #29867 /* ~Time is with you, and you travel through it, and all the while it moves away. Time goes on with and without you, though duty may make it wait.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0 27.0
  SAY #29869 /* ~The bridge is not stable, and the end changes place. Call forth the name to summon the path. Choose the most difficult step on the bridge.~ */
  IF ~~ THEN REPLY #29871 /* ~How many more questions will there be?~ */ GOTO 27
  IF ~~ THEN REPLY #29872 /* ~I will return to answer this later.~ */ GOTO 14
  IF ~~ THEN REPLY #29873 /* ~The first one, for there is fear in the unknown.~ */ GOTO 28
  IF ~~ THEN REPLY #29874 /* ~The current one, for it alone is my choice.~ */ GOTO 31
  IF ~~ THEN REPLY #29876 /* ~The last one, as the end of the journey is death.~ */ GOTO 30
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #29890 /* ~All of them. Less if the answering is incorrect.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 28 // from: 26.2
  SAY #29878 /* ~Your first step is not of your choice. You are placed on the bridge that is life by providence. The first step is over before you have begun.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 30.0
  SAY #29938 /* ~You have failed. Death sends a servant to educate.~ */
  IF ~~ THEN DO ~CreateCreatureObjectEffect("RIFTCR03","SPCLOUD1",Myself)
SetGlobal("SpawnGuardian","AR0204",0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 26.4
  SAY #29939 /* ~The last step is not yours to choose. Another is chosen, and it may become the last step, but circumstance alone grants it.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 31 // from: 26.3
  SAY #29940 /* ~The current step may be your first and may also become your last. The other two are abstract; this one is yours to choose and shape, though duty may force the choosing. ~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #29941 /* ~You have summoned the path and may join in the guarding. Duty awaits you.~ */
  IF ~~ THEN DO ~AddexperienceParty(42250)
DisplayStringHead(Myself,52979)
SetGlobal("BridgeOpen","AR0204",1)
DestroySelf()
~ EXIT
END
