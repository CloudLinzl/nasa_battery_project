function result = secant_method(fun, x0, x1, tol, max_iter)
f0 = fun(x0);
f1 = fun(x1);
for iter = 1:max_iter
    if abs(f1 - f0) < 1e-12
        error('割线法分母过小。');
    end
    x2 = x1 - f1 * (x1 - x0) / (f1 - f0);
    f2 = fun(x2);
    if abs(x2 - x1) < tol || abs(f2) < tol
        result.root = x2;
        result.iterations = iter;
        result.value = f2;
        return;
    end
    x0 = x1;
    f0 = f1;
    x1 = x2;
    f1 = f2;
end

result.root = x1;
result.iterations = max_iter;
result.value = f1;
end
