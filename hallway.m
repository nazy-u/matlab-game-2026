function scene = hallway()
scene = ones(12, 16);

wall = 555;
locker = 334;
door = 293;
player = 243;

scene(1,:) = wall;
scene(12,:) = wall;
scene(2,2:5) = locker;
scene(2,8:11) = locker;
scene(2,14:15) = locker;
scene(11,2:5) = locker;
scene(11,8:11) = locker;
scene(11,14:15) = locker;
scene(1,6:7) = door;
scene(1,12:13) = door;
scene(12,6:7) = door;
scene(12,12:13) = door;
scene(6,8) = player;
end
