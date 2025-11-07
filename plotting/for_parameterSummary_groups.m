function for_parameterSummary_groups(parameters_HC, parameters_AD, behavLabels, gridSize)
% FOR_PARAMETERSUMMARY This function creates a simple plot showing
% parameter values. Original script by RASMUS BRUCKNER, edited by ChatGPT
% and Johannes Lehnen
%
%   Input
%       parameters: All parameters
%       behavLabels: Labels for plot
%       gridSize: Plot grid
%
%   Output
%       None


% Convert tables to arrays
parameters_HC = table2array(parameters_HC);
parameters_AD = table2array(parameters_AD);

% Normalize coefficients for jittering
varNormCoeffs_HC = parameters_HC ./ repmat(std(parameters_HC), size(parameters_HC, 1), 1);
varNormCoeffs_AD = parameters_AD ./ repmat(std(parameters_AD), size(parameters_AD, 1), 1);

% Number of subjects per group
nSubj_HC = size(varNormCoeffs_HC, 1);
nSubj_AD = size(varNormCoeffs_AD, 1);

% Create figure
figure();

% Compute smart jitter separately for each group
xJit_HC = smartJitter(varNormCoeffs_HC, 0.01, 1);
xJit_AD = smartJitter(varNormCoeffs_AD, 0.01, 1);

% Marker size
markerSize = 2;

% Cycle over coefficients
for i = 1:size(varNormCoeffs_HC, 2)

    % Create subplot
    subplot(gridSize(1), gridSize(2), i);
    hold on

    % --- Bar plots (mean of each group) ---
    bar(i - 0.15, mean(parameters_HC(:, i)), 0.3, 'FaceColor', [0 0.447 0.741], 'FaceAlpha', 0.5); % Blue = HC
    bar(i + 0.15, mean(parameters_AD(:, i)), 0.3, 'FaceColor', [0.85 0.325 0.098], 'FaceAlpha', 0.5); % Orange = AD

    % --- Scatter individual points ---
    % HC
    plot(ones(nSubj_HC, 1) .* (i - 0.15) + xJit_HC(:, i), parameters_HC(:, i), 'o', ...
        'MarkerSize', markerSize, 'MarkerFaceColor', [0 0.447 0.741], ...
        'MarkerEdgeColor', 'k', 'LineWidth', 1);

    % AD
    plot(ones(nSubj_AD, 1) .* (i + 0.15) + xJit_AD(:, i), parameters_AD(:, i), 'o', ...
        'MarkerSize', markerSize, 'MarkerFaceColor', [0.85 0.325 0.098], ...
        'MarkerEdgeColor', 'k', 'LineWidth', 1);

    % Y-label
    ylabel(behavLabels{i});

    % Optional: Add legend only once
    if i == 1
        legend({'HC','AD'}, 'Location', 'best');
    end
end