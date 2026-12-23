function kq = TichPhanSimpson38(fx, a, b, N)
if N < 3 || floor(N) ~= N || mod(N, 3) ~= 0
    error('Phuong phap Simpson 3/8 yeu cau N la so nguyen duong chia het cho 3.');
end
h = (b - a) / N;
tongKhongChia3 = 0;
tongChia3 = 0;
for i = 1:N-1
    if mod(i, 3) == 0
        tongChia3 = tongChia3 + fx(a + i * h);
    else
        tongKhongChia3 = tongKhongChia3 + fx(a + i * h);
    end
end
kq = (3 * h / 8) * (fx(a) + fx(b) + 3 * tongKhongChia3 + 2 * tongChia3);
end