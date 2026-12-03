% Scene for classroom

function scene = classroom()

scene = ones(12, 16);

scene(1,:) = 555;
scene(12,:) = 555;
scene(:,1) = 555;
scene(:,16) = 555;

scene(12,8:9) = 1;
scene(2,6:11) = 520;
scene(3,8) = 25;
scene(4,7:9) = 240;

for row = 6:2:10

    for col = 4:4:12

        scene(row,col) = 240;
        scene(row+1,col) = 300;

    end
end

scene(7,4) = 57;
scene(7,8) = 58;
scene(9,12) = 59;
scene(9,8) = 243;

end
