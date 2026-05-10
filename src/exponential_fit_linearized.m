function fit = exponential_fit_linearized(x, y)
x = x(:);
y = y(:);
mask = y > 0 & isfinite(y) & isfinite(x);
x = x(mask);
y = y(mask);

linear_fit = fit_linear_basis_normal_eq([x, ones(size(x))], log(y));
b = linear_fit.coef(1);
loga = linear_fit.coef(2);
a = exp(loga);
yhat = a * exp(b * x);

fit.name = 'exponential';
fit.a = a;
fit.b = b;
fit.yhat = yhat;
fit.rmse = sqrt(mean((yhat - y).^2));
fit.max_abs = max(abs(yhat - y));
fit.relative_rmse = fit.rmse / mean(abs(y));
fit.linear_fit = linear_fit;
end
