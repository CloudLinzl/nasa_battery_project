function result = newton_method(fun, dfun, x0, tol, max_iter)
x = x0;
for iter = 1:max_iter
    fx = fun(x);
    dfx = dfun(x);
    if abs(dfx) < 1e-12
        error('Newton 法导数过小。');
    end
    x_new = x - fx / dfx;
    if abs(x_new - x) < tol || abs(fun(x_new)) < tol
        result.root = x_new;
        result.iterations = iter;
        result.value = fun(x_new);
        return;
    end
    x = x_new;
end

result.root = x;
result.iterations = max_iter;
result.value = fun(x);
end
