clear
clc
close all

%create the game engine

game = simpleGameEngine('retro_pack.png',16,16,3);

%Initialize player stats
health = 80;
stress = 30;
grade = 70;
fatigue = 20;
gameTime = 0;


% Create a 10 by 15 game screen
scene = ones(10,15);

% Add a brick wall and the player

scene(1,:) = 555;
scene(10,:) = 555;
scene(5,8) = 243;

%Display this scene 
drawScene(game,scene);

title('BLINK!')

xlabel("Press 1 to study or 2 to go outside")



choice = getKeyboardInput(game);

% Change the scene based on the choice the player makes

if choice == '1'
    grade = grade + 10;
    stress = stress + 5;
    fatigue = fatigue + 10;
    gameTime = gameTime + 2;
    scene(5,8) = 978;
    feedback = ('You chose to Study!')
elseif choice == '2'
    health = health + 5;
    stress = stress - 10;
    gameTime = gameTime + 1;
    scene(5,8) = 831;
    feedback = ('You chose to go outside!')
else 
    feedback = ('invalid choice')
end

% Update the game scene
drawScene(game,scene);
title(feedback)

xlabel("Health: " + health + " | Stress: " + stress + ...
    " | Grade: " + grade + " | Fatigue: " + fatigue + ...
    " | Hours: " + gameTime)