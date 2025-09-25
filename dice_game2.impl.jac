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
            print(dice_commentary(self.prediction, here.dice_result, True));
            disengage;
        } else {
            print(dice_commentary(self.prediction, here.dice_result, False));
            here ++> game(here.dice_result);
        }
    }
}