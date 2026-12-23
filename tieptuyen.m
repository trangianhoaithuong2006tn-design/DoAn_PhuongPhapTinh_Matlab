function [nghiem, n] = tieptuyen(fx, a, b, saiso)
syms x;
f_sym = fx(x);
df_sym = diff(f_sym, x);
d2f_sym = diff(df_sym, x);
df = matlabFunction(df_sym, 'Vars', x);
d2f = matlabFunction(d2f_sym, 'Vars', x);
if fx(a) * d2f(a) > 0
    x0 = a;
else
    x0 = b;
end

n = 0;
maxIter = 1000;
while n < maxIter
    n = n + 1;
    if df(x0) == 0
        error('Dao ham bang 0 tai x0, khong the chia.');
    end
    x1 = x0 - fx(x0) / df(x0);
    if abs(x1 - x0) < saiso
        nghiem = x1;
        return;
    end
    x0 = x1;
end
error('Vuot qua 1000 lan lap, phuong phap Newton khong hoi tu.');
end