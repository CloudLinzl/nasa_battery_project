function yq = lagrange_eval(x, y, xq)
x = x(:)';
y = y(:)';
shape_q = size(xq);
xq = xq(:)';
yq = zeros(size(xq));

n = length(x);
for k = 1:length(xq)
    xx = xq(k);
    p = 0;
    for i = 1:n
        Li = 1;
        for j = 1:n
            if j ~= i
                Li = Li * (xx - x(j)) / (x(i) - x(j));
            end
        end
        p = p + y(i) * Li;
    end
    yq(k) = p;
end

yq = reshape(yq, shape_q);
end
