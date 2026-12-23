function kq = TichPhanHinhThang(fx, a, b, N)
if N < 1 || floor(N) ~= N
    error('N phai la so nguyen duong.');
end
h = (b - a) / N;
tong = 0;
for i = 1:N-1
    tong = tong + fx(a + i * h);
end
kq = (h / 2) * (fx(a) + fx(b) + 2 * tong);
end