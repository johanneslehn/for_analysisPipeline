% Alternatvely use the "for_parameterSummary"

% Identify parent directory of this config script
parentDirectory = fileparts(mfilename('fullpath'));
cd(parentDirectory)
addpath(genpath(parentDirectory));

% This is the BIDS folder
bidsDir = strcat(parentDirectory, filesep, 'for_data', filesep, 'for_bids_data');

% ----------------
% 1. Preprocessing
% ----------------

% Run preprocessing to get all behavioral data
allSubBehavData = for_preprocessing(bidsDir);

% Number of subjects
n_subj = length(unique(allSubBehavData.ID));

%variable for estimation error
est_err = nan(n_subj, 1);
update = nan(n_subj, 1);
pred_err = nan(n_subj, 1);

% Cycle over subjects and fit circular regression model
for i = 1:n_subj

    % Logical index for ID
    indices = (allSubBehavData.ID == i);

    % Extract subset for fields dynamically
    subBehavData = structfun(@(x) x(indices), allSubBehavData, 'UniformOutput', false);

    est_err(i) = mean(subBehavData.e_t);

    update(i) = mean(subBehavData.a_t);

    pred_err(i) = mean(subBehavData.delta_t);

end

figure();
hist(est_err);
scatter(est_err);