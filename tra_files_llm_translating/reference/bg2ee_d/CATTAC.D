// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CATTAC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CATTAC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #206 /* ~I would be pleased to have you join me, Haer'Dalis.~ */
  IF ~~ THEN REPLY #210 /* ~So be it. I will linger with the primes here for a short while yet... Should you change your mind soon, my raven, you can find me in the tavern above.~ */ GOTO 2
  IF ~~ THEN REPLY #211 /* ~The gem, we have it! Come, my birds, let us to the playhouse fly! The inn is in the Bridge District of this city, in the basement of the Five Flagons.~ [HAERDA81] */ GOTO 1
  IF ~~ THEN REPLY #212 /* ~No, we must not leave until that gem is ours. So much depends on it, my wandering hounds.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #207 /* ~I think we should go our own ways for now. Perhaps we shall meet again later.~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
Attack(NearestEnemyOf(Myself))
~ JOURNAL #6426 /* ~Finding Irenicus in Hell

I have followed Irenicus unwillingly to the Hells, tethered to him by the soul that he holds. We are neither completely alive nor completely dead, but we both hold power over this place in which Bhaal once ruled. My own perceptions have conjured up tests of myself, tests which led me to know myself better and brought me closer to finding my soul. And I have; it rests in the body of Irenicus, who has been preparing for my arrival.

We are on equal footing here. I only hope that I have the power to wrest my soul from his grasp once and for all. I feel that I must heed the warning that the demon gave me as well... the Tears of Bhaal also sting. With hope, they will sting Irenicus and not myself, for I must use every advantage that I can.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #208 /* ~I've no need of you, bard. Begone and good riddance.~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
Attack(NearestEnemyOf(Myself))
~ JOURNAL #6426 /* ~Finding Irenicus in Hell

I have followed Irenicus unwillingly to the Hells, tethered to him by the soul that he holds. We are neither completely alive nor completely dead, but we both hold power over this place in which Bhaal once ruled. My own perceptions have conjured up tests of myself, tests which led me to know myself better and brought me closer to finding my soul. And I have; it rests in the body of Irenicus, who has been preparing for my arrival.

We are on equal footing here. I only hope that I have the power to wrest my soul from his grasp once and for all. I feel that I must heed the warning that the demon gave me as well... the Tears of Bhaal also sting. With hope, they will sting Irenicus and not myself, for I must use every advantage that I can.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #209 /* ~Wonderful! I have heard a little of your quest... you hold a power in your soul, my raven, that would fascinate any Doomguard.~ */
  IF ~~ THEN DO ~TakePartyGold(2000000000)
Shout(2)
EscapeArea()
~ JOURNAL #6426 /* ~Finding Irenicus in Hell

I have followed Irenicus unwillingly to the Hells, tethered to him by the soul that he holds. We are neither completely alive nor completely dead, but we both hold power over this place in which Bhaal once ruled. My own perceptions have conjured up tests of myself, tests which led me to know myself better and brought me closer to finding my soul. And I have; it rests in the body of Irenicus, who has been preparing for my arrival.

We are on equal footing here. I only hope that I have the power to wrest my soul from his grasp once and for all. I feel that I must heed the warning that the demon gave me as well... the Tears of Bhaal also sting. With hope, they will sting Irenicus and not myself, for I must use every advantage that I can.~ */ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #5783 /* ~This corridor ends in a blank wall with a defaced picture of an eye on it. For the time being, there is no way to pass.~ */
  IF ~~ THEN JOURNAL #6426 /* ~Finding Irenicus in Hell

I have followed Irenicus unwillingly to the Hells, tethered to him by the soul that he holds. We are neither completely alive nor completely dead, but we both hold power over this place in which Bhaal once ruled. My own perceptions have conjured up tests of myself, tests which led me to know myself better and brought me closer to finding my soul. And I have; it rests in the body of Irenicus, who has been preparing for my arrival.

We are on equal footing here. I only hope that I have the power to wrest my soul from his grasp once and for all. I feel that I must heed the warning that the demon gave me as well... the Tears of Bhaal also sting. With hope, they will sting Irenicus and not myself, for I must use every advantage that I can.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8932 /* ~Nor can I, but the inevitable must happen. Bones grow weary and battle becomes foolhardy. Oh, I would not wish it anytime soon, but someday.~ */
  IF ~~ THEN EXIT
END
