function scene = homeScene()

scene = ones(12, 16);

scene(1,:) = 555;
scene(12,:) = 555;

scene(:,1) = 555;
scene(:,16) = 555;

scene(12,8:9) = 293;
scene(3,3:6) = 334;
scene(6,4:6) = 240;
scene(7,5) = 300;
scene(6,11:13) = 240;
scene(7,12) = 300;
scene(5,9) = 243;


end
