function result = bisection_method(fun, a, b, tol, max_iter)
fa = fun(a);
fb = fun(b);
if fa * fb > 0
    error('二分法区间端点同号。');
end

for iter = 1:max_iter
    c = (a + b) / 2;
    fc = fun(c);
    if abs(fc) < tol || abs(b - a) / 2 < tol
        result.root = c;
        result.iterations = iter;
        result.value = fc;
        return;
    end
    if fa * fc < 0
        b = c;
        fb = fc;
    else
        a = c;
        fa = fc;
    end
end

result.root = c;
result.iterations = max_iter;
result.value = fc;
end
