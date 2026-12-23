function kq = DaoHamHamSo(fx, x0, h, pp, saiso)
if h <= 0
    error('Buoc nhay h phai lon hon 0.');
end

switch pp
    case 'tien'
        if strcmp(saiso, 'Oh')
            kq = (fx(x0 + h) - fx(x0)) / h;
        else
            kq = (-3*fx(x0) + 4*fx(x0 + h) - fx(x0 + 2*h)) / (2*h);
        end

    case 'lui'
        if strcmp(saiso, 'Oh')
            kq = (fx(x0) - fx(x0 - h)) / h;
        else
            kq = (3*fx(x0) - 4*fx(x0 - h) + fx(x0 - 2*h)) / (2*h);
        end

    case 'trungtam'
        kq = (fx(x0 + h) - fx(x0 - h)) / (2*h);

    otherwise
        error('Phuong phap dao ham khong hop le.');
end
end