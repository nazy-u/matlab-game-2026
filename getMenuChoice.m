function [choice, showAllStats] = getMenuChoice( ...
    game, prompt, options, stats, day, currentTime, statsPanel, ...
    storyPanel, showAllStats)
menuLines = strings(1, length(options));


for i = 1:length(options)
    menuLines(i) = i + ". " + options(i);
end
set(storyPanel, 'String', prompt + newline + newline + strjoin(menuLines, newline));

choice = 0;

% while No Input from user, keep repeating
while choice == 0
    key = getKeyboardInput(game);

    % Switch stats to alternative panel when 9 pressed
    if key == '9'
        showAllStats = ~showAllStats;
        set(statsPanel, 'String', statsSummary(stats, day, currentTime, showAllStats));
    else

        enteredChoice = str2double(key);

        if ~isnan(enteredChoice) && enteredChoice == fix(enteredChoice) && ...
                enteredChoice >= 1 && enteredChoice <= length(options)
            choice = enteredChoice;

        end
    end
end
end
