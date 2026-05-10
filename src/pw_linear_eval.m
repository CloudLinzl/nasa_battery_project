function yq = pw_linear_eval(x, y, xq)
x = x(:)';
y = y(:)';
shape_q = size(xq);
xq = xq(:)';
yq = zeros(size(xq));
n = length(x);

for k = 1:length(xq)
    xx = xq(k);
    if xx <= x(1)
        i = 1;
    elseif xx >= x(n)
        i = n - 1;
    else
        i = find(x <= xx, 1, 'last');
        if i == n
            i = n - 1;
        end
    end
    t = (xx - x(i)) / (x(i + 1) - x(i));
    yq(k) = (1 - t) * y(i) + t * y(i + 1);
end

yq = reshape(yq, shape_q);
end
