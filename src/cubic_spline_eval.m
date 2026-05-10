function yq = cubic_spline_eval(x, y, M, xq)
x = x(:);
y = y(:);
M = M(:);
shape_q = size(xq);
xq = xq(:);
yq = zeros(size(xq));
n = length(x);

for k = 1:length(xq)
    xx = xq(k);
    if xx <= x(1)
        i = 1;
    elseif xx >= x(end)
        i = n - 1;
    else
        i = find(x <= xx, 1, 'last');
        if i == n
            i = n - 1;
        end
    end
    h = x(i + 1) - x(i);
    A = (x(i + 1) - xx) / h;
    B = (xx - x(i)) / h;
    yq(k) = A * y(i) + B * y(i + 1) ...
        + ((A^3 - A) * M(i) + (B^3 - B) * M(i + 1)) * h^2 / 6;
end

yq = reshape(yq, shape_q);
end
