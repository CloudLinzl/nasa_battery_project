function result = composite_trapezoid(x, y)
x = x(:);
y = y(:);
result = sum((x(2:end) - x(1:end - 1)) .* (y(1:end - 1) + y(2:end)) / 2);
end
