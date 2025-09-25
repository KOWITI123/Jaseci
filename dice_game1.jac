"""A Dice Rolling Game"""

import random;

walker DiceGame {
    has prediction: int;

    can start with `root entry;
    can roll_dice with game entry;
}

node game {
    has dice_result: int = random.randint(1, 6);
}

# Will run when in CLI mode (not in cloud)
 with entry:__main__ {
    root spawn DiceGame(1);
    root spawn DiceGame(3);
    root spawn DiceGame(5);
    root spawn DiceGame(6);
}