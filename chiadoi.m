function [nghiem, n] = chiadoi(fx, a, b, saiso)
if fx(a) * fx(b) > 0
    error('Khoang [a, b] khong phai khoang phan ly nghiem (f(a)*f(b) > 0).');
end
n = 0;
maxIter = 1000;
c = (a + b) / 2;
while abs(b - a) >= saiso && n < maxIter
    n = n + 1;
    c = (a + b) / 2;
    if fx(c) == 0
        break;
    elseif fx(c) * fx(a) < 0
        b = c;
    else
        a = c;
    end
end
nghiem = c;
end