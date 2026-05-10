function x = thomas_algorithm(a, b, c, d)
a = a(:);
b = b(:);
c = c(:);
d = d(:);
n = length(b);

for i = 2:n
    w = a(i - 1) / b(i - 1);
    b(i) = b(i) - w * c(i - 1);
    d(i) = d(i) - w * d(i - 1);
end

x = zeros(n, 1);
x(n) = d(n) / b(n);
for i = n - 1:-1:1
    x(i) = (d(i) - c(i) * x(i + 1)) / b(i);
end
end
