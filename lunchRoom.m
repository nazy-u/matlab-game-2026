function scene = lunchRoom()
scene = ones(12, 16);
scene(1,:) = 555;
scene(12,:) = 555;
scene(:,1) = 555;
scene(:,16) = 555;
scene(12,8:9) = 293;

scene(3,3:5) = 240;
scene(4,3) = 300;
scene(4,4) = 57;
scene(4,5) = 300;
scene(4,6) = 58;

scene(3,11:13) = 240;
scene(4,11) = 300;
scene(4,12) = 59;
scene(4,13) = 300;
scene(4,14) = 57;

scene(8,3:5) = 240;
scene(9,3) = 300;
scene(9,4) = 58;
scene(9,5) = 300;
scene(9,6) = 59;

scene(8,11:13) = 240;
scene(9,11) = 300;
scene(9,12) = 57;
scene(9,13) = 300;
scene(9,14) = 58;

scene(7,8) = 243;
end
