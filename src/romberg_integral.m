function result = romberg_integral(fun, a, b, max_level)
R = zeros(max_level, max_level);
for k = 1:max_level
    n = 2^(k - 1);
    x = linspace(a, b, n + 1);
    y = fun(x);
    R(k, 1) = composite_trapezoid(x, y);
    for j = 2:k
        R(k, j) = R(k, j - 1) + (R(k, j - 1) - R(k - 1, j - 1)) / (4^(j - 1) - 1);
    end
end
result = R(max_level, max_level);
end
