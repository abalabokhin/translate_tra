# Balduran's Seatower: points for the final review

Wording to make consistent by hand after the whole mod is translated. These are not dictionary terms.

## "Level" of the Old Temple ruins

The same places are called «ярус», «уровень» and «этаж». Choose one word («ярус» is the most frequent) and check
the later files too. "Second floor" of the tower or the inn is correctly «этаж» and is not part of this.

| Word | Strings (windows 1-3) |
|---|---|
| ярус | `z_old_temple_island.tra` @155; `z_old_temple_island_sidequests.tra` @190, @344, @347, @356, @386, @462 |
| уровень | `z_old_temple_island_sidequests.tra` @208, @215, @218 |
| этаж | `z_old_temple_island_sidequests.tra` @359 ("on this floor") |

Mollager's dialogue (`BSITRNPR_dialogue_253.csv`) mixes «ярус» (@190) with «уровень» (@208, @215, @218).

## "Lacedon": «лацедон», not «ласедон»

BG2EE and `dict.csv` have «лацедон». Correct «ласедон» in: `bst_setup.tra` @3618;
`z_old_temple_island_sidequests.tra` @184, @334, @335, @347, @356, @359, @384, @388.
