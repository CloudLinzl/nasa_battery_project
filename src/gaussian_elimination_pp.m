function x = gaussian_elimination_pp(A, b)
A = double(A);
b = double(b(:));
n = size(A, 1);

for k = 1:n - 1
    [~, pivot_rel] = max(abs(A(k:n, k)));
    pivot = pivot_rel + k - 1;
    if pivot ~= k
        A([k, pivot], :) = A([pivot, k], :);
        b([k, pivot]) = b([pivot, k]);
    end
    if abs(A(k, k)) < eps
        error('高斯消元遇到近零主元。');
    end
    for i = k + 1:n
        factor = A(i, k) / A(k, k);
        A(i, k:n) = A(i, k:n) - factor * A(k, k:n);
        b(i) = b(i) - factor * b(k);
    end
end

x = zeros(n, 1);
for i = n:-1:1
    x(i) = (b(i) - A(i, i + 1:n) * x(i + 1:n)) / A(i, i);
end
end
