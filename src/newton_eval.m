function yq = newton_eval(x, dd, xq)
x = x(:)';
dd = dd(:)';
shape_q = size(xq);
xq = xq(:)';
yq = zeros(size(xq));

n = length(dd);
for k = 1:length(xq)
    p = dd(n);
    for i = n - 1:-1:1
        p = p * (xq(k) - x(i)) + dd(i);
    end
    yq(k) = p;
end

yq = reshape(yq, shape_q);
end
