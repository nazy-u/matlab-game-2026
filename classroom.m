
clear
clc
close all

% Create game engine
game = simpleGameEngine('retro_pack.png',16,16,3);

% Create classroom scene
scene = ones(12,16);

% Classroom walls
scene(1,:) = 555;
scene(12,:) = 555;
scene(:,1) = 555;
scene(:,16) = 555;

% Doorway
scene(12,8:9) = 1;

% Chalkboard
scene(2,6:11) = 520;

% Teacher and teacher's desk
scene(3,8) = 25;
scene(4,7:9) = 240;

% Student desks
for row = 6:2:10
    for col = 4:4:12
        scene(row,col) = 240;
        scene(row+1,col) = 300;
    end
end

% Add students
scene(7,4) = 57;
scene(7,8) = 58;
scene(9,12) = 59;

% Add main player
scene(9,8) = 243;

% Display classroom
drawScene(game,scene);
title('BLINK! - Classroom');
