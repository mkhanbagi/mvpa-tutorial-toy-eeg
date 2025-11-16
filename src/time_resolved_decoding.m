function results = time_resolved_decoding(data, labels)
%TIME_RESOLVED_DECODING
%   Simple time-resolved multiclass decoding using linear SVM.
%
%   data   : [trials x channels x time]
%   labels : [trials x 1]
%
%   results.acc : [1 x time] accuracy (0–1)

    [n_trials, n_channels, n_timepoints] = size(data);
    results.acc = nan(1, n_timepoints);

    % 5-fold stratified CV
    cv = cvpartition(labels, 'KFold', 5);

    for ti = 1:n_timepoints
        % feature matrix: trials x channels at time ti
        X = squeeze(data(:, :, ti));  % [trials x channels]
        y = labels;

        fold_acc = nan(cv.NumTestSets, 1);

        for k = 1:cv.NumTestSets
            train_idx = training(cv, k);
            test_idx  = test(cv, k);

            Xtrain = X(train_idx, :);
            ytrain = y(train_idx);
            Xtest  = X(test_idx, :);
            ytest  = y(test_idx);

            % z-score features based on training data
            mu = mean(Xtrain, 1);
            sd = std(Xtrain, [], 1) + eps;
            Xtrain = (Xtrain - mu) ./ sd;
            Xtest  = (Xtest - mu) ./ sd;

            % linear SVM ECOC for multiclass
            t = templateSVM('KernelFunction','linear','Standardize',false);
            Mdl = fitcecoc(Xtrain, ytrain, 'Learners', t, ...
                           'Coding','onevsall', 'Verbose', 0);

            ypred = predict(Mdl, Xtest);
            fold_acc(k) = mean(ypred == ytest);
        end

        results.acc(ti) = mean(fold_acc);
    end
end
