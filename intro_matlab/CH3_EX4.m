% Chapter 3, Exercise # 4
f = 0:pi/10:2*pi;
Y = [];
for i = 1:length(f)
    y = cos(2*pi*f(i));
    Y = [Y y];
end
disp(Y);

%%
function dB = w_to_db(P)
    dB = 10 * log10(P / 1) + 30;
end
disp(w_to_db(100))