impl DiceGame.start {
    if not [root --> (`?game)] {
        next = root ++> game(random.randint(1, 6));
    } else {
        next = [root --> (`?game)];
    }
    visit next;
}

impl DiceGame.roll_dice {
    if [-->] {
        visit [-->];
    } else {
        print("You predicted:", self.prediction, "| Dice rolled:", here.dice_result);
        if self.prediction == here.dice_result {
            print("Perfect prediction! You win!");
            disengage;
        } elif abs(self.prediction - here.dice_result) == 1 {
            print("Close! Off by 1. Roll again!");
            here ++> game(here.dice_result);
        } else {
            print("Not quite! Try again!");
            here ++> game(here.dice_result);
        }
    }
}