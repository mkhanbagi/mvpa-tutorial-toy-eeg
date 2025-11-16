function [data, labels, time] = simulate_eeg_viewpoint( ...
    n_objects, n_channels, n_timepoints, n_trials_per_cond)
%SIMULATE_EEG_VIEWPOINT
%   Generate simple simulated EEG data for multiple object identities.
%   Each object has a slightly different spatio-temporal pattern plus noise.
%
%   data   : [trials x channels x time]
%   labels : [trials x 1] integers (1..n_objects)
%   time   : [1 x time] vector of time points (arbitrary units)

    total_trials = n_objects * n_trials_per_cond;
    data         = zeros(total_trials, n_channels, n_timepoints);
    labels       = zeros(total_trials, 1);
    time         = linspace(-0.1, 0.6, n_timepoints); % e.g., -100 to 600 ms

    % Create a "base" response and object-specific deviations
    base_peak_time = round(n_timepoints * 0.35); % ~240 ms-ish
    width          = n_timepoints * 0.08;        % temporal spread
    base_wave      = exp(-((1:n_timepoints) - base_peak_time).^2 / (2*width^2));

    for obj = 1:n_objects
        obj_trials_idx = (obj-1)*n_trials_per_cond + (1:n_trials_per_cond);
        labels(obj_trials_idx) = obj;

        % object-specific spatial pattern
        spatial_pattern = randn(1, n_channels) * 0.4;
        spatial_pattern = spatial_pattern / norm(spatial_pattern);

        % small temporal shift per object
        time_shift = round((obj - (n_objects+1)/2) * 0.03 * n_timepoints);
        obj_wave   = circshift(base_wave, time_shift);

        % build trials
        for t_idx = obj_trials_idx
            % ideal signal
            signal = (spatial_pattern.' * obj_wave);  % [channels x time]

            % add noise
            noise  = 0.7 * randn(n_channels, n_timepoints);

            data(t_idx,:,:) = signal + noise;
        end
    end
end
