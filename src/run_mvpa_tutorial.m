%% run_mvpa_tutorial.m
% ========================================================================
% Simple tutorial: time-resolved MVPA on simulated EEG data
% Author: Mahdiyeh Khanbagi
% Description:
%   - Simulates EEG data for 4 object identities across time
%   - Runs time-resolved multiclass decoding (SVM)
%   - Computes a basic RDM from the average patterns
%   - Produces example plots for a README / paper figure
% ========================================================================

clc; clear; close all;

fprintf('=== EEG MVPA TUTORIAL STARTED ===\n');

%% 1. Simulation parameters
n_objects          = 4;     % number of object identities
n_channels         = 32;    % EEG channels
n_timepoints       = 200;   % time points (e.g., 0–800 ms in 4 ms steps)
n_trials_per_cond  = 40;    % trials per object

rng(1); % for reproducibility

%% 2. Simulate EEG data
fprintf('[SIM] Generating simulated EEG data...\n');
[data, labels, time] = simulate_eeg_viewpoint( ...
    n_objects, n_channels, n_timepoints, n_trials_per_cond);

% data:   [trials x channels x time]
% labels: [trials x 1] (1..n_objects)

%% 3. Time-resolved decoding
fprintf('[DECODING] Running time-resolved multiclass SVM...\n');
results = time_resolved_decoding(data, labels);

% results.acc: [1 x n_timepoints] decoding accuracy over time (0–1)

%% 4. Compute a simple RDM from mean patterns
fprintf('[RDM] Computing RDM from condition means...\n');
RDM = compute_rdm(data, labels);

%% 5. Plot decoding curve
figure('Color','w'); 
plot(time, results.acc * 100, 'LineWidth', 2);
xlabel('Time (a.u.)');
ylabel('Decoding accuracy (%)');
title('Time-resolved object identity decoding (simulated EEG)');
yline(100 / n_objects, '--', 'Chance','LabelHorizontalAlignment','left');
grid on;
set(gca, 'Box','off');
drawnow;

%% 6. Plot RDM
figure('Color','w');
imagesc(RDM);
colormap(parula); colorbar;
axis square;
xticks(1:n_objects); yticks(1:n_objects);
xlabel('Object identity'); ylabel('Object identity');
title('RDM (1 - Pearson correlation) of condition means');

fprintf('=== EEG MVPA TUTORIAL COMPLETED ===\n');
