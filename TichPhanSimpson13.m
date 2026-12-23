function kq = TichPhanSimpson13(fx, a, b, N)
if N < 2 || floor(N) ~= N || mod(N, 2) ~= 0
    error('Phuong phap Simpson 1/3 yeu cau N la so nguyen duong chan.');
end
h = (b - a) / N;
tongLe = 0;
tongChan = 0;
for i = 1:N-1
    if mod(i, 2) == 1
        tongLe = tongLe + fx(a + i * h);
    else
        tongChan = tongChan + fx(a + i * h);
    end
end
kq = (h / 3) * (fx(a) + fx(b) + 4 * tongLe + 2 * tongChan);
end