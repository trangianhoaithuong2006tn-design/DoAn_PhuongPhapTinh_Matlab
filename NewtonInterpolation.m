function [kq, strDaThuc] = NewtonInterpolation(xa, ya, x)
da = DividedDifference(xa, ya);
kq = NewtonForm(xa, da, x);

if nargout > 1
    syms xs;
    P = NewtonForm(xa, da, xs);
    strDaThuc = char(vpa(expand(P), 5));
end
end