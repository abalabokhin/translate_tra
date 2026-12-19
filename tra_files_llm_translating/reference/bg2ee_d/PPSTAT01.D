// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPSTAT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPSTAT01~

IF ~GlobalLT("AllTwelve","AR1512",12)~ THEN BEGIN 0 // from:
  SAY #47565 /* ~Face a face and answer you. Exit with the answer that frees. Pain is the price of failure.~ */
  IF ~Global("FaceOne","AR1512",1)~ THEN GOTO 1
  IF ~Global("FaceTwo","AR1512",1)~ THEN GOTO 6
  IF ~Global("FaceThree","AR1512",1)~ THEN GOTO 9
  IF ~Global("FaceFour","AR1512",1)~ THEN GOTO 12
  IF ~Global("FaceFive","AR1512",1)~ THEN GOTO 15
  IF ~Global("FaceSix","AR1512",1)~ THEN GOTO 18
  IF ~Global("FaceSeven","AR1512",1)~ THEN GOTO 21
  IF ~Global("FaceEight","AR1512",1)~ THEN GOTO 24
  IF ~Global("FaceNine","AR1512",1)~ THEN GOTO 27
  IF ~Global("FaceTen","AR1512",1)~ THEN GOTO 30
  IF ~Global("FaceEleven","AR1512",1)~ THEN GOTO 33
  IF ~Global("FaceTwelve","AR1512",1)~ THEN GOTO 36
  IF ~!Global("FaceTwelve","AR1512",1)
!Global("FaceEleven","AR1512",1)
!Global("FaceTen","AR1512",1)
!Global("FaceNine","AR1512",1)
!Global("FaceEight","AR1512",1)
!Global("FaceSeven","AR1512",1)
!Global("FaceSix","AR1512",1)
!Global("FaceFive","AR1512",1)
!Global("FaceFour","AR1512",1)
!Global("FaceThree","AR1512",1)
!Global("FaceTwo","AR1512",1)
!Global("FaceOne","AR1512",1)~ THEN REPLY #61163 /* ~I wish to return to the corridor.~ */ DO ~ActionOverride(LastTalkedToBy,JumpToPoint([1266.318]))~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47566 /* ~Lighter than what I am made of, more of me is hidden than is seen. I am the bane of the mariner, a tooth within the sea. Speak my name.~ */
  IF ~~ THEN REPLY #47567 /* ~Sharks.~ */ GOTO 3
  IF ~~ THEN REPLY #47568 /* ~Whales.~ */ GOTO 3
  IF ~~ THEN REPLY #47569 /* ~Ice.~ */ GOTO 2
  IF ~~ THEN REPLY #47570 /* ~Pirates.~ */ GOTO 3
  IF ~~ THEN REPLY #47571 /* ~Sails.~ */ GOTO 3
  IF ~~ THEN REPLY #47572 /* ~Stone.~ */ GOTO 3
  IF ~~ THEN REPLY #47573 /* ~The stars.~ */ GOTO 3
  IF ~~ THEN REPLY #47574 /* ~The shore.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #47576 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceOne","AR1512",2)
TriggerActivation("Face1",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceOne","AR1512",2)
TriggerActivation("Face1",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1 1.3 1.4 1.5 1.6 1.7
  SAY #47577 /* ~Your answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",1)~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 7.0 10.0 13.0 16.0 19.0 22.0 25.0 28.0 31.0 34.0 37.0
  SAY #47579 /* ~You are freed. Return and face another if you dare.~ */
  IF ~~ THEN DO ~ActionOverride(LastTalkedToBy,JumpToPoint([1266.318]))~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1 7.1 10.1 13.1 16.1 19.1 22.1 25.1 28.1 31.1 34.1 37.1
  SAY #47580 /* ~You have answered true the twelve in stone. Rewarded are you for the wit of ages.~ */
  IF ~~ THEN DO ~ActionOverride(LastTalkedToBy,JumpToPoint([1266.318]))
AddXPObject(Player1,5000)
AddXPObject(Player2,5000)
AddXPObject(Player3,5000)
AddXPObject(Player4,5000)
AddXPObject(Player5,5000)
AddXPObject(Player6,5000)
Wait(1)
GiveItemCreate("ring31",LastTalkedToBy,1,1,1)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #47582 /* ~A spirited jig it dances bright, banishing all but darkest night. Give it food and it will live; give it water and it will die. ~ */
  IF ~~ THEN REPLY #47583 /* ~The fool.~ */ GOTO 8
  IF ~~ THEN REPLY #47584 /* ~The air.~ */ GOTO 8
  IF ~~ THEN REPLY #47585 /* ~Wheat.~ */ GOTO 8
  IF ~~ THEN REPLY #47586 /* ~The desert.~ */ GOTO 8
  IF ~~ THEN REPLY #47587 /* ~The gods.~ */ GOTO 8
  IF ~~ THEN REPLY #47588 /* ~Earth.~ */ GOTO 8
  IF ~~ THEN REPLY #47589 /* ~Laughter.~ */ GOTO 8
  IF ~~ THEN REPLY #47590 /* ~Fire.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.7
  SAY #47591 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceTwo","AR1512",2)
TriggerActivation("Face2",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceTwo","AR1512",2)
TriggerActivation("Face2",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1 6.2 6.3 6.4 6.5 6.6
  SAY #47592 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",2)~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.2
  SAY #47593 /* ~The man who invented it doesn't want it for himself. The man who bought it doesn't need it for himself. The man who needs it doesn't know it when he needs it.~ */
  IF ~~ THEN REPLY #47595 /* ~A chariot.~ */ GOTO 11
  IF ~~ THEN REPLY #47596 /* ~Fire.~ */ GOTO 11
  IF ~~ THEN REPLY #47597 /* ~A wife.~ */ GOTO 11
  IF ~~ THEN REPLY #47598 /* ~Food.~ */ GOTO 11
  IF ~~ THEN REPLY #47599 /* ~A coffin.~ */ GOTO 10
  IF ~~ THEN REPLY #47600 /* ~Good will.~ */ GOTO 11
  IF ~~ THEN REPLY #47601 /* ~Sanctuary.~ */ GOTO 11
  IF ~~ THEN REPLY #47602 /* ~The gods.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.4
  SAY #47594 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceThree","AR1512",2)
TriggerActivation("Face3",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceThree","AR1512",2)
TriggerActivation("Face3",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1 9.2 9.3 9.5 9.6 9.7
  SAY #47603 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",3)~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 0.3
  SAY #47604 /* ~The life I lead is mere hours or less; I serve all my time by being consumed. I am quickest when thin, slowest when fat, and wind is the bane of the gift that I bring.~ */
  IF ~~ THEN REPLY #47607 /* ~A candle.~ */ GOTO 13
  IF ~~ THEN REPLY #47608 /* ~A wisp.~ */ GOTO 14
  IF ~~ THEN REPLY #47609 /* ~A cloud.~ */ GOTO 14
  IF ~~ THEN REPLY #47610 /* ~A child.~ */ GOTO 14
  IF ~~ THEN REPLY #47611 /* ~Good intentions.~ */ GOTO 14
  IF ~~ THEN REPLY #47612 /* ~Time.~ */ GOTO 14
  IF ~~ THEN REPLY #47613 /* ~Speech.~ */ GOTO 14
  IF ~~ THEN REPLY #47614 /* ~Daybreak.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #47605 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceFour","AR1512",2)
TriggerActivation("Face4",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceFour","AR1512",2)
TriggerActivation("Face4",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 14 // from: 12.1 12.2 12.3 12.4 12.5 12.6 12.7
  SAY #47606 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",4)~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 0.4
  SAY #47615 /* ~The more that there is, the less that you see. Squint all you wish when surrounded by me.~ */
  IF ~~ THEN REPLY #47618 /* ~The gods.~ */ GOTO 17
  IF ~~ THEN REPLY #47619 /* ~The sun.~ */ GOTO 17
  IF ~~ THEN REPLY #47620 /* ~Bliss.~ */ GOTO 17
  IF ~~ THEN REPLY #47621 /* ~Drink.~ */ GOTO 17
  IF ~~ THEN REPLY #47622 /* ~Fire.~ */ GOTO 17
  IF ~~ THEN REPLY #47623 /* ~Breath.~ */ GOTO 17
  IF ~~ THEN REPLY #47624 /* ~Darkness.~ */ GOTO 16
  IF ~~ THEN REPLY #47625 /* ~Hope.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.6
  SAY #47616 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceFive","AR1512",2)
TriggerActivation("Face5",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceFive","AR1512",2)
TriggerActivation("Face5",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 17 // from: 15.0 15.1 15.2 15.3 15.4 15.5 15.7
  SAY #47617 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",5)~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 0.5
  SAY #47626 /* ~They come to witness the night without being called, a sailor's guide and a poet's tears. They are lost to sight each day without the hand of a thief. ~ */
  IF ~~ THEN REPLY #47629 /* ~Eyes.~ */ GOTO 20
  IF ~~ THEN REPLY #47630 /* ~Mourners.~ */ GOTO 20
  IF ~~ THEN REPLY #47631 /* ~Doves.~ */ GOTO 20
  IF ~~ THEN REPLY #47632 /* ~Stars.~ */ GOTO 19
  IF ~~ THEN REPLY #47633 /* ~Relatives.~ */ GOTO 20
  IF ~~ THEN REPLY #47634 /* ~The gods.~ */ GOTO 20
  IF ~~ THEN REPLY #47635 /* ~Good intentions.~ */ GOTO 20
  IF ~~ THEN REPLY #47636 /* ~Lovers.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.3
  SAY #47627 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceSix","AR1512",2)
TriggerActivation("Face6",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceSix","AR1512",2)
TriggerActivation("Face6",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 20 // from: 18.0 18.1 18.2 18.4 18.5 18.6 18.7
  SAY #47628 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",6)~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 0.6
  SAY #47637 /* ~They follow and lead, but only as you pass. Dress yourself in darkest black, and they are darker still. Always they flee the light, though without the sun there would be none. ~ */
  IF ~~ THEN REPLY #47640 /* ~Ravens.~ */ GOTO 23
  IF ~~ THEN REPLY #47641 /* ~Good intentions.~ */ GOTO 23
  IF ~~ THEN REPLY #47642 /* ~Ghosts.~ */ GOTO 23
  IF ~~ THEN REPLY #47643 /* ~Wheat.~ */ GOTO 23
  IF ~~ THEN REPLY #47644 /* ~Lovers.~ */ GOTO 23
  IF ~~ THEN REPLY #47645 /* ~Stars.~ */ GOTO 23
  IF ~~ THEN REPLY #47646 /* ~Shadows.~ */ GOTO 22
  IF ~~ THEN REPLY #47647 /* ~Willow.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.6
  SAY #47638 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceSeven","AR1512",2)
TriggerActivation("Face7",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceSeven","AR1512",2)
TriggerActivation("Face7",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 23 // from: 21.0 21.1 21.2 21.3 21.4 21.5 21.7
  SAY #47639 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",7)~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 0.7
  SAY #47648 /* ~I have holes throughout, from back to front and top to bottom to core. More nothing than something within, and yet I still hold water.~ */
  IF ~~ THEN REPLY #47652 /* ~A well.~ */ GOTO 26
  IF ~~ THEN REPLY #47653 /* ~A sponge.~ */ GOTO 25
  IF ~~ THEN REPLY #47654 /* ~Cupped hands.~ */ GOTO 26
  IF ~~ THEN REPLY #47655 /* ~A glass.~ */ GOTO 26
  IF ~~ THEN REPLY #47656 /* ~The ocean.~ */ GOTO 26
  IF ~~ THEN REPLY #47657 /* ~The sky.~ */ GOTO 26
  IF ~~ THEN REPLY #47658 /* ~Tears.~ */ GOTO 26
  IF ~~ THEN REPLY #47659 /* ~A stream.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #47649 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceEight","AR1512",2)
TriggerActivation("Face8",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceEight","AR1512",2)
TriggerActivation("Face8",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.2 24.3 24.4 24.5 24.6 24.7
  SAY #47650 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",8)~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 0.8
  SAY #47660 /* ~I am free for the taking through all of your life, though given but once at birth. I am less than nothing in weight, but will fell the strongest of you if held. ~ */
  IF ~~ THEN REPLY #47663 /* ~Good will.~ */ GOTO 29
  IF ~~ THEN REPLY #47664 /* ~A blade.~ */ GOTO 29
  IF ~~ THEN REPLY #47665 /* ~The sky.~ */ GOTO 29
  IF ~~ THEN REPLY #47666 /* ~Water.~ */ GOTO 29
  IF ~~ THEN REPLY #47667 /* ~Breath.~ */ GOTO 28
  IF ~~ THEN REPLY #47668 /* ~A hand.~ */ GOTO 29
  IF ~~ THEN REPLY #47669 /* ~Language.~ */ GOTO 29
  IF ~~ THEN REPLY #47670 /* ~Spirit.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 27.4
  SAY #47661 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceNine","AR1512",2)
TriggerActivation("Face9",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceNine","AR1512",2)
TriggerActivation("Face9",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 29 // from: 27.0 27.1 27.2 27.3 27.5 27.6 27.7
  SAY #47662 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",9)~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 0.9
  SAY #47671 /* ~Alive as you but without breath, as cold in my life as in my death; never a thirst though I always drink, dressed in a mail but never a clink. ~ */
  IF ~~ THEN REPLY #47674 /* ~Specter.~ */ GOTO 32
  IF ~~ THEN REPLY #47675 /* ~Fish.~ */ GOTO 31
  IF ~~ THEN REPLY #47676 /* ~Wealth.~ */ GOTO 32
  IF ~~ THEN REPLY #47677 /* ~Poetry.~ */ GOTO 32
  IF ~~ THEN REPLY #47678 /* ~Water.~ */ GOTO 32
  IF ~~ THEN REPLY #47679 /* ~Sails.~ */ GOTO 32
  IF ~~ THEN REPLY #47680 /* ~The plague.~ */ GOTO 32
  IF ~~ THEN REPLY #47681 /* ~Winter.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 30.1
  SAY #47672 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceTen","AR1512",2)
TriggerActivation("Face10",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceTen","AR1512",2)
TriggerActivation("Face10",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 32 // from: 30.0 30.2 30.3 30.4 30.5 30.6 30.7
  SAY #47673 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",10)~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 0.10
  SAY #47682 /* ~Of all your possessions, I am the hardest to guard. If you have me, you will want to share me. If you share me, you no longer have me.~ */
  IF ~~ THEN REPLY #47685 /* ~A secret.~ */ GOTO 34
  IF ~~ THEN REPLY #47686 /* ~Your life.~ */ GOTO 35
  IF ~~ THEN REPLY #47687 /* ~Good intentions.~ */ GOTO 35
  IF ~~ THEN REPLY #47688 /* ~Water.~ */ GOTO 35
  IF ~~ THEN REPLY #47689 /* ~The gods.~ */ GOTO 35
  IF ~~ THEN REPLY #47690 /* ~Air.~ */ GOTO 35
  IF ~~ THEN REPLY #47691 /* ~Music.~ */ GOTO 35
  IF ~~ THEN REPLY #47692 /* ~Hatred.~ */ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #47683 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceEleven","AR1512",2)
TriggerActivation("Face11",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceEleven","AR1512",2)
TriggerActivation("Face11",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 35 // from: 33.1 33.2 33.3 33.4 33.5 33.6 33.7
  SAY #47684 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",11)~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 0.11
  SAY #47693 /* ~I can have no color, though there may be darkness within. I have no weight and hold nothing, and if placed in a container, it becomes all the lighter.~ */
  IF ~~ THEN REPLY #47696 /* ~Air.~ */ GOTO 38
  IF ~~ THEN REPLY #47697 /* ~Faith.~ */ GOTO 38
  IF ~~ THEN REPLY #47698 /* ~Fellowship.~ */ GOTO 38
  IF ~~ THEN REPLY #47699 /* ~A rope.~ */ GOTO 38
  IF ~~ THEN REPLY #47700 /* ~A hole.~ */ GOTO 37
  IF ~~ THEN REPLY #47701 /* ~Love.~ */ GOTO 38
  IF ~~ THEN REPLY #47702 /* ~Water.~ */ GOTO 38
  IF ~~ THEN REPLY #47703 /* ~Poetry.~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 36.4
  SAY #47694 /* ~Your answer is satisfactory. The wit is matched for this round.~ */
  IF ~GlobalLT("AllTwelve","AR1512",11)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceTwelve","AR1512",2)
TriggerActivation("Face12",FALSE)~ GOTO 4
  IF ~GlobalGT("AllTwelve","AR1512",10)~ THEN DO ~IncrementGlobal("AllTwelve","AR1512",1)
SetGlobal("FaceOn","AR1512",1)
SetGlobal("FaceTwelve","AR1512",2)
TriggerActivation("Face12",FALSE)~ GOTO 5
END

IF ~~ THEN BEGIN 38 // from: 36.0 36.1 36.2 36.3 36.5 36.6 36.7
  SAY #47695 /* ~This answer is not satisfactory.~ */
  IF ~~ THEN DO ~SetGlobal("Damage","LOCALS",12)
~ EXIT
END

IF ~GlobalGT("AllTwelve","AR1512",11)~ THEN BEGIN 39 // from:
  SAY #62030 /* ~There is nothing more to say.~ */
  IF ~~ THEN DO ~ActionOverride(LastTalkedToBy,JumpToPoint([1266.318]))~ EXIT
END
