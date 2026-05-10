function [x_nodes, y_nodes] = sample_trace_nodes(x, y, num_nodes)
x = x(:);
y = y(:);
if num_nodes >= numel(x)
    x_nodes = x;
    y_nodes = y;
    return;
end

idx = unique(round(linspace(1, numel(x), num_nodes)));
if idx(end) ~= numel(x)
    idx(end) = numel(x);
end

x_nodes = x(idx);
y_nodes = y(idx);
end
