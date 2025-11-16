function RDM = compute_rdm(data, labels)
%COMPUTE_RDM
%   Computes a simple RDM (1 - Pearson correlation) between
%   condition-mean patterns averaged over time.
%
%   data   : [trials x channels x time]
%   labels : [trials x 1]
%
%   RDM    : [n_conditions x n_conditions]

    objects = unique(labels);
    n_objects = numel(objects);

    % average over trials and time per object
    n_channels = size(data, 2);
    mean_patterns = zeros(n_objects, n_channels);

    for i = 1:n_objects
        idx = labels == objects(i);
        x   = squeeze(mean(data(idx, :, :), [1 3]));  % [1 x channels]
        mean_patterns(i, :) = x;
    end

    % correlation distance
    C = corrcoef(mean_patterns.');   % corr between rows
    RDM = 1 - C;
end
