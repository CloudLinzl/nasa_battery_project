function metrics = compute_error_metrics(y_true, y_pred)
err = y_pred(:) - y_true(:);
metrics.mae = mean(abs(err), 'omitnan');
metrics.rmse = sqrt(mean(err.^2, 'omitnan'));
metrics.max_abs = max(abs(err), [], 'omitnan');
end
