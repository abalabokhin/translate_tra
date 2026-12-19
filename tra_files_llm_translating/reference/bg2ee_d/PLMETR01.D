// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLMETR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLMETR01~

IF ~~ THEN BEGIN 0 // from:
  SAY #37594 /* ~Calm yourself, Lanka. They are the dedicated knights of the Radiant Heart, and they... er... you look a bit less "ornamented" than I had pictured.~ */
  IF ~~ THEN REPLY #37595 /* ~The Order has sent me in response to your call. I am to assist in this matter.~ */ DO ~SetGlobal("TalkedToBaronMetrich","GLOBAL",1)~ GOTO 1
  IF ~~ THEN REPLY #37596 /* ~Despite your notions of how I should look, I am from the Order.~ */ DO ~SetGlobal("TalkedToBaronMetrich","GLOBAL",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #37597 /* ~Good, good, good, I thank you for coming. Now I can have my lands cleared with authority, since OTHERS in my employ are not capable of the task.~ */
  IF ~~ THEN EXTERN ~PLMETG01~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #37599 /* ~Try not to speak unless spoken to, young man. You are now expendable. Now that the Order is involved, I am sure these pesky squatters will leave quickly.~ */
  IF ~~ THEN REPLY #37600 /* ~As you would have it, Baron Metrich. Tell me what has been your trouble.~ */ GOTO 3
  IF ~~ THEN REPLY #37601 /* ~I will do what is right once I have heard the circumstances.~ */ GOTO 3
  IF ~~ THEN REPLY #37602 /* ~You will not dictate to me. I will determine the proper action.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #37603 /* ~Yes, it is a simple matter now that you are here. I require some squatters removed from my lands. They will respect the word of the Order and go. ~ */
  IF ~!Dead("plfarm04")
!Dead("plfarm05")
!Dead("plfarm06")~ THEN GOTO 4
  IF ~OR(3)
Dead("plfarm04")
Dead("plfarm05")
Dead("plfarm06")~ THEN GOTO 16
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #37604 /* ~My own people have received nothing but scorn, and recently they have even been attacked. It has been a difficult time, and I would like this matter closed.~ */
  IF ~!Global("BaronExposed","GLOBAL",1)
!Global("BaronExposed","GLOBAL",2)~ THEN REPLY #37605 /* ~Then these people have simply shown up and taken portions of your land?~ */ GOTO 5
  IF ~~ THEN REPLY #37606 /* ~The Order was insistent that I support you, and that is what I intend to do, whatever the details.~ */ GOTO 12
  IF ~Global("BaronExposed","GLOBAL",1)~ THEN REPLY #37607 /* ~I have a small problem. One of the farmers claimed the land was theirs, not yours. ~ */ GOTO 20
  IF ~Global("BaronExposed","GLOBAL",2)~ THEN REPLY #37608 /* ~More than one source told me that you are trying to take land that is rightfully theirs.~ */ GOTO 20
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #37609 /* ~Why quibble about who came first? I am here now, and I carry some weight in business circles within Athkatla. The Order is always looking for patrons, are they not?~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #37610 /* ~You would not wish to disappoint a potential friend of the Order, would you? These louts have assaulted my men. Deal with them in the proper fashion.~ */
  IF ~~ THEN REPLY #37611 /* ~I should really speak with someone from their side to get a balanced idea of the situation.~ */ GOTO 7
  IF ~~ THEN REPLY #37612 /* ~Then I will do what you will, and no questions asked. I will move these squatters.~ */ GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #37613 /* ~Then speak with Lanka. She was a member of the "community" they built and has served as my voice to them. Once I made my position clear, she was very cooperative.~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #37619 /* ~You have spoken with everyone that you need to. I would have you state your intent with no more delays! ~ */
  IF ~~ THEN REPLY #37620 /* ~I will oust these squatters from your land. It's the best choice for all concerned.~ */ GOTO 12
  IF ~~ THEN REPLY #37622 /* ~I will not aid you. Despite their attacks, these people may have a legitimate claim here.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #37623 /* ~Then I shall tell the Order you failed me. My men have been attacked, and you do nothing! I asked you to come here and act.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #37624 /* ~I will have my men continue without your aid. Your authority could have made the expulsion more diplomatic, but my men will do what they must. Leave here! ~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",9)~ UNSOLVED_JOURNAL #55563 /* ~Paladin stronghold duties: I cannot help the baron

The evidence and his manner both suggest that the baron is not what he has made himself out to be. I will not aid him. I may even have to take steps to prevent him continuing as he has.~ */ EXIT
END

IF ~Global("PaladinPlot","GLOBAL",9)~ THEN BEGIN 11 // from:
  SAY #37633 /* ~No, I will deal with you no more. You have made your intentions known. Go, report to your supervisors. I'm sure they will be "delighted" about your stand.~ */
  IF ~True()~ THEN EXIT
  IF ~OR(2)
Global("BaronExposed","GLOBAL",1)
Global("BaronExposed","GLOBAL",2)
!Dead("plfarm01")
!Dead("plfarm02")
!Allegiance("plfarm01",ENEMY)
!Allegiance("plfarm02",ENEMY)~ THEN REPLY #62167 /* ~It is not so simple. I have new information that suggests this land that is in dispute may not even be yours to begin with.~ */ GOTO 20
END

IF ~~ THEN BEGIN 12 // from: 4.1 6.1 8.0 20.0 22.0
  SAY #37634 /* ~Of course you will. Since you have declared it here, the farmers will not oppose a member of the Order as they have opposed me.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #55564 /* ~Paladin stronghold duties: Baron will have his way

I have informed the baron that I will oust the squatters just as he suggests. Still, his manner has raised questions that I am uncomfortable with. My duty is to help him, but he may not be in the right.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #37635 /* ~Lanka? Have they assembled outside? I was told they might. ~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 4
END

IF ~~ THEN BEGIN 14 // from:
  SAY #37637 /* ~There will be neither now that the Order has stated its position. Go, knight, and tell them to get off my land.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",10)~ EXIT
END

IF ~Global("PaladinPlot","GLOBAL",10)~ THEN BEGIN 15 // from:
  SAY #37638 /* ~Your help has been appreciated, but I no longer have cause to speak with you. Lanka and I must set about building my regulated hunting range. ~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 5
END

IF ~~ THEN BEGIN 16 // from: 3.1
  SAY #37641 /* ~But why do we need to continue this discussion? You have already begun cleansing the area. One dead? Two? No matter. It will put fear into them. ~ */
  IF ~~ THEN REPLY #37643 /* ~It was a regrettable thing, but I had a duty to fulfill.~ */ GOTO 17
  IF ~~ THEN REPLY #37644 /* ~I had little choice in the matter, though I will take pleasure in a job well done. ~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #37642 /* ~Regardless, you have earned my gratitude. With this simple, brutal act you have solved my problem. Go now, and tell your masters that I am pleased. ~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 6
END

IF ~~ THEN BEGIN 18 // from:
  SAY #37646 /* ~Do not quibble over details. All is well. ~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",11)
ActionOverride("plfarm01",DestroySelf())
ActionOverride("plfarm02",DestroySelf())
ActionOverride("plfarm03",DestroySelf())~ EXIT
END

IF ~Global("PaladinPlot","GLOBAL",11)~ THEN BEGIN 19 // from:
  SAY #37647 /* ~Your simpleminded brutality was just what we needed here. The farmers will be gone in short order. All is well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 4.2 4.3 11.1
  SAY #37654 /* ~Who have you spoken to? Moreno? Pardo? Hooligans! Mere bandits! They have attacked my men and harassed me!~ */
  IF ~~ THEN REPLY #37655 /* ~Then I will add my voice to yours and have them ousted. All the squatters will be gone.~ */ GOTO 12
  IF ~~ THEN REPLY #37656 /* ~They make claim that they were here first and that you have been burning their crops.~ */ EXTERN ~PLFARM01~ 1
END

IF ~~ THEN BEGIN 21 // from:
  SAY #37659 /* ~What would be your concern? Your hands are far from clean in this matter, my dear. Your precious animals and environment have made you a turncoat. ~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 8
END

IF ~~ THEN BEGIN 22 // from:
  SAY #37662 /* ~This is not open for discussion! What matters is the land I want and the people that must get off it! ~ */
  IF ~~ THEN REPLY #37663 /* ~And I will help you, despite what I have learned. It is my duty.~ */ GOTO 12
  IF ~~ THEN REPLY #37664 /* ~I think this is a matter of you trying to pirate this land away from its rightful owners.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #37665 /* ~You are not here to think! Leave the thinking to your betters! ~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 9
END

IF ~~ THEN BEGIN 24 // from:
  SAY #37667 /* ~Are all of you imbeciles thinking now?! Who asked what you think?! I've bought and sold better than you at market! No, this will go no further!~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",12)~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #37668 /* ~I tried to play the caring figurehead, but you just kept pushing! Fine! We'll do it the old-fashioned way! I claim this land because I'm bloody rich and you're not!~ */
  IF ~~ THEN REPLY #37669 /* ~Now just calm down, and we'll straighten this all out.~ */ GOTO 26
  IF ~~ THEN REPLY #37670 /* ~You will not threaten anyone else in my presence!~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1
  SAY #37671 /* ~You will respect my authority!~ */
  IF ~~ THEN DO ~Enemy()
ActionOverride("plmetw01",Enemy())
ActionOverride("plmetg01",Enemy())
ActionOverride("plmetg02",Enemy())
ActionOverride("plfarm01",EscapeArea())
ActionOverride("plfarm02",EscapeArea())~ UNSOLVED_JOURNAL #55565 /* ~Paladin stronghold duties: The tyrant is to die

The baron has proven himself unstable and more of a land tyrant than these simple farmers could ever be. My duty was to aid him, but he was not in the right. I regret the violence, but justice is well served, I think.~ */ EXIT
END
