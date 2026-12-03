function startGame = BlinkStart(game)
scene = ones(12, 16);
scene(1,:) = 555;
scene(12,:) = 555;
scene(6,8) = 243;

drawScene(game, scene);
title("BLINK!");
xlabel("Press 1 to start or 2 to exit");

choice = getKeyboardInput(game);
startGame = choice == '1';
end
