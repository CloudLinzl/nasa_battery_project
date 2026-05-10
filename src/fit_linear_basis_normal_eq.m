function fit = fit_linear_basis_normal_eq(Phi, y)
Phi = double(Phi);
y = double(y(:));

A = Phi' * Phi;
b = Phi' * y;
coef = gaussian_elimination_pp(A, b);
yhat = Phi * coef;

fit.coef = coef;
fit.yhat = yhat;
fit.rmse = sqrt(mean((yhat - y).^2));
fit.max_abs = max(abs(yhat - y));
fit.relative_rmse = fit.rmse / mean(abs(y));
fit.A = A;
fit.b = b;
fit.residual_norm = norm(A * coef - b);
end
