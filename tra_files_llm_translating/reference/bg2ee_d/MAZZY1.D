// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAZZY1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAZZY1~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #24002 /* ~Ho, noble friends! I beg your assistance in this evil place.~ [MAZZY01] */
  IF ~~ THEN REPLY #24003 /* ~Well met! Who addresses me?~ */ GOTO 1
  IF ~~ THEN REPLY #24004 /* ~A halfling lass? What business do you have in so dangerous a setting as this?~ */ GOTO 2
  IF ~~ THEN REPLY #24005 /* ~You'll get no charity from me! Rot in your prison for all that I care!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #24006 /* ~Your Grace, I am Mazzy Fentan, a valiant servant of justice and righteousness. As you can see, I could use your assistance. ~ [MAZZY76] */
  IF ~~ THEN REPLY #24007 /* ~And you shall have it. How did you come to be here?~ */ GOTO 4
  IF ~~ THEN REPLY #24008 /* ~Obviously, you're not to be trusted. Even if you speak the truth, you deserve your fate.~ */ GOTO 6
  IF ~~ THEN REPLY #24009 /* ~How do we know that you speak the truth? You could be one of the shadows laying a trap.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #24010 /* ~Lass indeed! I am a warrior! My business is to make this setting less dangerous by destroying the evil that festers within.~ */
  IF ~~ THEN REPLY #24011 /* ~A blunder, I admit. Who is it that I speak to?~ */ GOTO 1
  IF ~~ THEN REPLY #24013 /* ~Enough of this. I've no time to listen to you jabber.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.1 7.1
  SAY #24014 /* ~I should rather rot in this cage than suffer dishonor by consorting with such as you. I expect you'll join my ill-fated companions in a short time.~ */
  IF ~~ THEN REPLY #24018 /* ~What do you imply, halfling?~ */ GOTO 8
  IF ~~ THEN REPLY #24019 /* ~Enjoy your cage, little one.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 7.0
  SAY #24016 /* ~I am an adventurer. I led my party here to discover the source of the evil that has befallen the area, which became abundantly clear when it slaughtered my companions at the Shadow Altar.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #24017 /* ~You have fought my jailors, the shadows. Those unfortunate souls are the remnants of live victims who have been perverted by the power of the dark fiend, the Shade Lord.~ */
  IF ~~ THEN REPLY #24020 /* ~Why is it here, and what does it want?~ */ GOTO 9
  IF ~~ THEN REPLY #24021 /* ~A fanciful tale. I believe only what I see with my own eyes.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 1.1 8.1 13.2 15.0
  SAY #24022 /* ~Contemptuous oaf! Have you no honor? If this is to be my fate, then don't envenom it further with your presence. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2
  SAY #24023 /* ~The shadows haven't the intelligence for such trickery. Their evil master is more direct. If that does not suffice, then I can only say that I have never broken my word.~ */
  IF ~~ THEN REPLY #24024 /* ~I suppose that will have to do. How did you come to be here?~ */ GOTO 4
  IF ~~ THEN REPLY #24025 /* ~I do not believe you, trickster!~ */ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #24026 /* ~I imply that you will become unwilling minions of the Shade Lord, just like my former companions.~ */
  IF ~~ THEN REPLY #24027 /* ~What happened to them?~ */ GOTO 11
  IF ~~ THEN REPLY #24028 /* ~You cannot trick me into freeing you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 5.0 10.0
  SAY #24029 /* ~It is here to dominate and to conquer. This Shade Lord seems to feed on the corruption of souls. If it is not stopped, it will continue to build its army of shadows. ~ */
  IF ~~ THEN REPLY #24030 /* ~We are here to get rid of the Shade Lord. Why don't you tell us of your attempt?~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 5.1
  SAY #24031 /* ~It is your right to be skeptical. You shall not cling to your disbelief for long.~ */
  IF ~~ THEN REPLY #24032 /* ~What information can you give us about this "Shade Lord"?~ */ GOTO 9
  IF ~~ THEN REPLY #24033 /* ~How did you come to be alone? What happened to your companions?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.0 9.0 10.1
  SAY #24034 /* ~We fought our way through this ruin to find the Shade Lord at his altar. My party confronted and attacked him to no avail, my dead companions turned into shades themselves.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #24035 /* ~I realized before long that the altar somehow fueled the Shade Lord's magic. I struggled towards it too late and was captured. It seems the Shade Lord had different plans for me.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 15.1
  SAY #24036 /* ~The Shade Lord and his altar must be destroyed. I am uninjured and ready to fight with you if you will have me.~ */
  IF ~~ THEN REPLY #24037 /* ~Perhaps it is best if we face it alone. We will free you and wish you well, however.~ */ GOTO 14
  IF ~~ THEN REPLY #24038 /* ~We could use a valiant sword arm, if you wish to join us.~ */ EXIT
  IF ~~ THEN REPLY #24039 /* ~I think not. You can stay in your cage where you belong.~ */ GOTO 6
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #24040 /* ~Thank you for your assistance. Should you ever need a brave companion, I reside in Trademeet with my family. Ask for me at the tavern. I am well known. Fare thee well.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #24041 /* ~Have you had a change of heart? Will you release me now?~ [MAZZY73] */
  IF ~~ THEN REPLY #24042 /* ~No. You are one halfling who will not roam free.~ */ GOTO 6
  IF ~~ THEN REPLY #24043 /* ~Yes, you are free to go.~ */ GOTO 13
END
