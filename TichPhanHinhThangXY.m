function kq = TichPhanHinhThangXY(x, y)
n = length(x);
if n < 2 || length(y) ~= n
    error('Mang x va y phai cung chieu dai va co it nhat 2 diem.');
end
kq = 0;
for i = 1:n-1
    kq = kq + (x(i+1) - x(i)) * (y(i) + y(i+1)) / 2;
end
end