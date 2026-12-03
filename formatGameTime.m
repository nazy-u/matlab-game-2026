function text = formatGameTime(minutes)
hour = floor(minutes / 60);
minute = mod(minutes, 60);

if hour < 12
    period = 'AM';
else
    period = 'PM';
end

hour = mod(hour - 1, 12) + 1;
text = sprintf('%d:%02d %s', hour, minute, period);
end
