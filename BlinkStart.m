% Create game engine
game = simpleGameEngine('retro_pack.png',16,16,3);

% Create starting screen
scene = ones(12,16);

% Add borders
scene(1,:) = 555;
scene(12,:) = 555;

% Add player sprite
scene(6,8) = 243;

% Display starting screen
drawScene(game,scene);
hold on

% Game title
text(384,110,'BLINK!', ...
    'Color','cyan','FontSize',36, ...
    'FontWeight','bold', ...
    'HorizontalAlignment','center');


text(384,160,'Your Life. Your Choices.', ...
    'Color','white','FontSize',14, ...
    'HorizontalAlignment','center');

% Start game option
text(384,365,'[1] START GAME', ...
    'Color','cyan','FontSize',18, ...
    'HorizontalAlignment','center');

% Exit game option
text(384,435,'[2] EXIT GAME', ...
    'Color','white','FontSize',16, ...
    'HorizontalAlignment','center');

hold off

% Get player input
choice = getKeyboardInput(game);

if choice == '1'
    close all
    BLINK

elseif choice == '2'
    close all
end