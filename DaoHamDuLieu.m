function kq = DaoHamDuLieu(x, y, x0, pp, saiso)
n = length(x);
if n < 2 || length(y) ~= n
    error('Mang x va y phai cung chieu dai va co it nhat 2 diem.');
end

k = find(abs(x - x0) < 1e-9, 1);
if isempty(k)
    error('Gia tri x0 phai nam trong mang du lieu x.');
end

h = x(2) - x(1);
if h <= 0
    error('Mang x phai tang dan.');
end

switch pp
    case 'tien'
        if strcmp(saiso, 'Oh')
            if k + 1 > n, error('Khong du diem phia sau de tinh xap xi tien O(h).'); end
            kq = (y(k+1) - y(k)) / h;
        else
            if k + 2 > n, error('Khong du diem phia sau de tinh xap xi tien O(h^2).'); end
            kq = (-3*y(k) + 4*y(k+1) - y(k+2)) / (2*h);
        end

    case 'lui'
        if strcmp(saiso, 'Oh')
            if k - 1 < 1, error('Khong du diem phia truoc de tinh xap xi lui O(h).'); end
            kq = (y(k) - y(k-1)) / h;
        else
            if k - 2 < 1, error('Khong du diem phia truoc de tinh xap xi lui O(h^2).'); end
            kq = (3*y(k) - 4*y(k-1) + y(k-2)) / (2*h);
        end

    case 'trungtam'
        if k - 1 < 1 || k + 1 > n
            error('Can it nhat 1 diem ben trai va 1 diem ben phai de tinh trung tam.');
        end
        kq = (y(k+1) - y(k-1)) / (2*h);

    otherwise
        error('Phuong phap dao ham khong hop le.');
end
end