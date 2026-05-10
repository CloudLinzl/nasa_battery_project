function fit = power_law_fit_linearized(x, y)
x = x(:);
y = y(:);
mask = x > 0 & y > 0 & isfinite(x) & isfinite(y);
x = x(mask);
y = y(mask);

linear_fit = fit_linear_basis_normal_eq([log(x), ones(size(x))], log(y));
b = linear_fit.coef(1);
loga = linear_fit.coef(2);
a = exp(loga);
yhat = a * (x .^ b);

fit.name = 'powerlaw';
fit.a = a;
fit.b = b;
fit.yhat = yhat;
fit.rmse = sqrt(mean((yhat - y).^2));
fit.max_abs = max(abs(yhat - y));
fit.relative_rmse = fit.rmse / mean(abs(y));
fit.linear_fit = linear_fit;
end
