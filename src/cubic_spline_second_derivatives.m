function M = cubic_spline_second_derivatives(x, y)
x = x(:);
y = y(:);
n = length(x);
h = diff(x);

if n < 3
    M = zeros(size(x));
    return;
end

diag_main = 2 * (h(1:end - 1) + h(2:end));
upper = h(2:end - 1);
lower = h(2:end - 1);
rhs = 6 * ((y(3:end) - y(2:end - 1)) ./ h(2:end) - (y(2:end - 1) - y(1:end - 2)) ./ h(1:end - 1));

A = diag(diag_main) + diag(upper, 1) + diag(lower, -1);
M_inner = A \ rhs;
M = [0; M_inner; 0];
end
