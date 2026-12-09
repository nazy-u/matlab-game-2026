% Update stats in the side panel
function text = statsSummary(stats, currentDay, currentTime, showAllStats, previousStats)

% Show alt view
if showAllStats
    groupNames = {'Subjects:', 'Skills:'};
    groups = {{'Math', 'English', 'History', 'Science'}, ...
        {'Intelligence', 'Charisma', 'Popularity'}};
    lines = {};
else
    % Main view
    title = 'DAILY STATS';
    groupNames = {'Health & Needs:'};
    groups = {{'Health', 'Hunger', 'Fatigue', 'Stress'}};
    lines = {title; sprintf('Day %d: %s', currentDay, formatGameTime(currentTime)); ''};
end

% Show stats for alt view, including every subject
for group = 1:length(groups)
    if group > 1
        lines{end + 1, 1} = '';
    end

    if ~isempty(groupNames{group})
        lines{end + 1, 1} = groupNames{group};
    end

    fields = groups{group};
    for i = 1:length(fields)
        name = fields{i};
        valueText = sprintf('%s: %g', name, stats.(name));
        
        % Check if inputs >4, meaning previousStats need to be
        % displayed as pop-up
        if nargin > 4
            change = stats.(name) - previousStats.(name);

            isHiddenDecrease = ...
                (strcmp(name, 'Health') || strcmp(name, 'Hunger')) && change < 0;
            if change ~= 0 && ~isHiddenDecrease
                valueText = sprintf('%s: %g (%+g)', ...
                    name, stats.(name), change);
            end
        end

        lines{end + 1, 1} = valueText;
    end
end

% Add together line for switching stats
lines{end + 1, 1} = '';
lines{end + 1, 1} = 'Press 9 to switch stats';
text = strjoin(lines, sprintf('\n'));
end
