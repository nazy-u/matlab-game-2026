% Create ending screen
scene = ones(12,16);

% Add borders
scene(1,:) = 555;
scene(12,:) = 555;

% Display scene
drawScene(game,scene);
hold on

% Ending title
text(384,90,'GAME COMPLETE', ...
    'Color','cyan','FontSize',32, ...
    'FontWeight','bold', ...
    'HorizontalAlignment','center');

text(384,140,'You reached age 30!', ...
    'Color','white','FontSize',18, ...
    'HorizontalAlignment','center');

% Final stats title
text(384,200,'FINAL STATS', ...
    'Color','white','FontSize',22, ...
    'FontWeight','bold', ...
    'HorizontalAlignment','center');

% Display final player stats
text(180,250,"Health: " + health, ...
    'Color','green','FontSize',18);

text(180,290,"Stress: " + stress, ...
    'Color','yellow','FontSize',18);

text(180,330,"Grade: " + grade, ...
    'Color','cyan','FontSize',18);

text(180,370,"Fatigue: " + fatigue, ...
    'Color','magenta','FontSize',18);

% Final feedback
if health >= 70 && stress <= 40
    feedback = 'You maintained a healthy balance!';
else
    feedback = 'Try to develop healthier habits!';
end

text(384,420,feedback, ...
    'Color','white','FontSize',16, ...
    'HorizontalAlignment','center');

% Menu options
text(384,470,'[1] PLAY AGAIN', ...
    'Color','cyan','FontSize',18, ...
    'HorizontalAlignment','center');

text(384,510,'[2] EXIT GAME', ...
    'Color','white','FontSize',16, ...
    'HorizontalAlignment','center');

hold off

% Player input
choice = getKeyboardInput(game);

if choice == '1'
    close all
    startScreen
elseif choice == '2'
    close all
end