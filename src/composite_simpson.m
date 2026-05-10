function result = composite_simpson(x, y)
x = x(:);
y = y(:);
n = length(x) - 1;

if n < 1
    result = 0;
    return;
end

h = diff(x);
if max(abs(h - h(1))) > 1e-10
    error('Simpson 公式要求等距节点。');
end
h = h(1);

if n == 1
    result = composite_trapezoid(x, y);
    return;
end

if mod(n, 2) == 0
    result = h / 3 * (y(1) + y(end) + 4 * sum(y(2:2:end - 1)) + 2 * sum(y(3:2:end - 2)));
else
    result = h / 3 * (y(1) + y(end - 3) + 4 * sum(y(2:2:end - 4)) + 2 * sum(y(3:2:end - 5)));
    result = result + 3 * h / 8 * (y(end - 3) + 3 * y(end - 2) + 3 * y(end - 1) + y(end));
end
end
