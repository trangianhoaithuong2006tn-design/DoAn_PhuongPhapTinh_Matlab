function [nghiem, n] = lap(fx, fp, a, b, saiso)
x0 = (a + b) / 2;
n = 0;
maxIter = 1000;
while n < maxIter
    n = n + 1;
    x1 = fp(x0);
    if isnan(x1) || isinf(x1)
        error('Ham lap g(x) khong hoi tu tren khoang nay.');
    end
    if abs(x1 - x0) < saiso
        nghiem = x1;
        return;
    end
    x0 = x1;
end
error('Vuot qua 1000 lan lap, ham lap khong hoi tu.');
end