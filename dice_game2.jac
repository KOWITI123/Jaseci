"""A Dice Rolling Game with AI Commentary"""

import random;
import from byllm.llm { Model }

# glob llm = Model(model_name="gpt-4o",verbose=False);
 glob llm = Model(model_name="gpt-4o-mini", verbose=False);

"""Generate fun commentary about dice prediction outcome"""
def dice_commentary(prediction: int, actual_roll: int, is_win: bool) -> str by llm();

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