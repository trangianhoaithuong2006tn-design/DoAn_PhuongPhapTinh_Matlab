function [kq, strDaThuc] = Lagrange(xa, ya, x)
n = length(xa);
kq = zeros(size(x));
for i = 1:n
    product = ones(size(x)) * ya(i);
    for j = 1:n
        if i ~= j
            product = product .* (x - xa(j)) / (xa(i) - xa(j));
        end
    end
    kq = kq + product;
end
if nargout > 1
    syms xs;
    P = 0;
    for i = 1:n
        L = ya(i);
        for j = 1:n
            if i ~= j
                L = L * (xs - xa(j)) / (xa(i) - xa(j));
            end
        end
        P = P + L;
    end
    strDaThuc = char(vpa(expand(P), 5));
end
end