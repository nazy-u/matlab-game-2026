
clear
clc
close all

% Create game engine
game = simpleGameEngine('retro_pack.png',16,16,3);

% Create hallway scene
scene = ones(12,16);

% Sprite variables
wall = 555;
locker = 334;
door = 293;
player = 243;

% Hallway walls
scene(1,:) = wall;
scene(12,:) = wall;

% Top row of lockers
scene(2,2:5) = locker;
scene(2,8:11) = locker;
scene(2,14:15) = locker;

% Bottom row of lockers
scene(11,2:5) = locker;
scene(11,8:11) = locker;
scene(11,14:15) = locker;

% Classroom doors
scene(1,6:7) = door;
scene(1,12:13) = door;
scene(12,6:7) = door;
scene(12,12:13) = door;

% Add main player
scene(6,8) = player;

% Display hallway
drawScene(game,Scene);
title('BLINK! - School Hallway');
