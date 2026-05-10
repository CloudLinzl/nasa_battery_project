function fit = polyfit_via_normal_eq(x, y, degree)
x = x(:);
y = y(:);
n = numel(x);
V = zeros(n, degree + 1);
for j = 0:degree
    V(:, degree + 1 - j) = x.^j;
end

A = V' * V;
b = V' * y;
coef = gaussian_elimination_pp(A, b);
yhat = V * coef;

fit.degree = degree;
fit.coef = coef.';
fit.yhat = yhat;
fit.rmse = sqrt(mean((yhat - y).^2));
fit.max_abs = max(abs(yhat - y));
fit.relative_rmse = fit.rmse / mean(abs(y));
fit.A = A;
fit.b = b;
fit.residual_norm = norm(A * coef - b);
end
