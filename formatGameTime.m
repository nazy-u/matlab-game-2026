function text = formatGameTime(minutes)
hour = mod(floor(minutes / 60), 24);
minute = mod(minutes, 60);

if hour < 12
    period = 'AM';
else
    period = 'PM';
end

hour = mod(hour, 12);
if hour == 0
    hour = 12;
end
text = sprintf('%d:%02d %s', hour, minute, period);
end
