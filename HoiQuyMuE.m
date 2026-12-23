function [a, b, r2] = HoiQuyMuE(x, y)
if any(y <= 0)
    error('Hoi quy mu e (y = a*e^(b*x)) yeu cau tat ca gia tri y > 0.');
end
X = x;
Y = log(y);
[A1, A0, r2] = HoiQuyTuyenTinh(X, Y);
a = exp(A0);
b = A1;
end