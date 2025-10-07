function plot_ADvsControl (allSubBehavData, ad_group)
% This function plots the behavioral data for a single subject
% Plotting the latent variables for single subject
% AD_group is a vector which contains IDs for anxiety group

allSubBehavData.group = [];
allSubBehavData.group = ismember(allSubBehavData.subj_num, ad_group);

%close;

%% sloppy plotting function by ChatGPT
% -----------------------
% Prepare data (table)
% -----------------------
if ~istable(allSubBehavData)
    T = struct2table(allSubBehavData);
else
    T = allSubBehavData;
end

% Extract and sanitize vectors
alpha = T.alpha_t;
if iscell(alpha)
    % if each cell contains a scalar
    alpha = cell2mat(alpha);
end
alpha = double(alpha(:));           % force column vector
block = double(T.block(:));
group = double(T.group(:));

% -----------------------
% Group combinations (block x group)
% -----------------------
% 'stable' keeps the first-appearance order (optional)
[grpComb, ~, grpIdx] = unique([block, group], 'rows', 'stable');
nGroups = size(grpComb, 1);

mean_alpha = NaN(nGroups,1);
std_alpha  = NaN(nGroups,1);
sem_alpha  = NaN(nGroups,1);
N          = zeros(nGroups,1);

for k = 1:nGroups
    idx = grpIdx == k;           % rows in this block×group cell
    vals = alpha(idx);
    vals = vals(~isnan(vals));   % remove NaNs
    
    n = numel(vals);
    N(k) = n;
    if n == 0
        mean_alpha(k) = NaN;
        std_alpha(k)  = NaN;
        sem_alpha(k)  = NaN;
    elseif n == 1
        mean_alpha(k) = vals(1);
        std_alpha(k)  = NaN;     % std undefined for single value (optionally 0)
        sem_alpha(k)  = NaN;     % SEM undefined for single value
    else
        mean_alpha(k) = mean(vals);
        std_alpha(k)  = std(vals);      % uses non-NaN vals
        sem_alpha(k)  = std_alpha(k) / sqrt(n);
    end
end

stats = table(grpComb(:,1), grpComb(:,2), mean_alpha, std_alpha, sem_alpha, N, ...
    'VariableNames', {'block','group','mean_alpha_t','std_alpha_t','sem_alpha_t','N'});

% -----------------------
% Publication-style plot
% -----------------------
blocksUnique = unique(stats.block);
groupsUnique = unique(stats.group);

figure; hold on; box off;
cControl = [0 0.45 0.74];
cAnxiety = [0.85 0.33 0.10];

for gi = 1:numel(groupsUnique)
    gval = groupsUnique(gi);
    idx = stats.group == gval;
    x = stats.block(idx);
    y = stats.mean_alpha_t(idx);
    e = stats.sem_alpha_t(idx);
    
    % sort by block for safe plotting
    [x, ord] = sort(x);
    y = y(ord); e = e(ord);
    
    if gval == 0
        clr = cControl; lbl = 'Control';
    else
        clr = cAnxiety; lbl = 'Anxiety';
    end
    
    errorbar(x, y, e, '-o', 'Color', clr, 'LineWidth', 1.5, ...
        'MarkerFaceColor', clr, 'MarkerSize', 6, 'DisplayName', lbl);
end

xlabel('Block', 'FontSize', 12);
ylabel('Mean learning rate (\alpha_t)', 'FontSize', 12);
legend('Location','best');
title('Mean learning rate per block by group', 'FontSize', 13);
set(gca, 'FontSize', 11, 'XTick', blocksUnique);
xlim([min(blocksUnique)-0.4, max(blocksUnique)+0.4]);

% Optional: annotate sample size per cell
% for r = 1:height(stats)
%     if ~isnan(stats.mean_alpha_t(r))
%         text(stats.block(r), stats.mean_alpha_t(r)+0.02, sprintf('N=%d', stats.N(r)), ...
%             'HorizontalAlignment','center','FontSize',8);
%     end
% end

%% same but for estimation error

% Extract and sanitize vectors
ee = T.e_t;

% convert to degrees
ee = rad2deg(ee);

% take the absolute
ee = abs(ee);

if iscell(ee)
    % if each cell contains a scalar
    ee = cell2mat(ee);
end
ee = double(ee(:));           % force column vector
block = double(T.block(:));
group = double(T.group(:));

% -----------------------
% Group combinations (block x group)
% -----------------------
% 'stable' keeps the first-appearance order (optional)
[grpComb, ~, grpIdx] = unique([block, group], 'rows', 'stable');
nGroups = size(grpComb, 1);

mean_ee = NaN(nGroups,1);
std_ee  = NaN(nGroups,1);
sem_ee  = NaN(nGroups,1);
N          = zeros(nGroups,1);

for k = 1:nGroups
    idx = grpIdx == k;           % rows in this block×group cell
    vals = ee(idx);
    vals = vals(~isnan(vals));   % remove NaNs
    
    n = numel(vals);
    N(k) = n;
    if n == 0
        mean_ee(k) = NaN;
        std_ee(k)  = NaN;
        sem_ee(k)  = NaN;
    elseif n == 1
        mean_ee(k) = vals(1);
        std_ee(k)  = NaN;     % std undefined for single value (optionally 0)
        sem_ee(k)  = NaN;     % SEM undefined for single value
    else
        mean_ee(k) = mean(vals);
        std_ee(k)  = std(vals);      % uses non-NaN vals
        sem_ee(k)  = std_ee(k) / sqrt(n);
    end
end

stats = table(grpComb(:,1), grpComb(:,2), mean_ee, std_ee, sem_ee, N, ...
    'VariableNames', {'block','group','mean_ee','std_ee','sem_ee','N'});

% -----------------------
% Publication-style plot
% -----------------------
blocksUnique = unique(stats.block);
groupsUnique = unique(stats.group);

figure; hold on; box off;
cControl = [0 0.45 0.74];
cAnxiety = [0.85 0.33 0.10];

for gi = 1:numel(groupsUnique)
    gval = groupsUnique(gi);
    idx = stats.group == gval;
    x = stats.block(idx);
    y = stats.mean_ee(idx);
    e = stats.sem_ee(idx);
    
    % sort by block for safe plotting
    [x, ord] = sort(x);
    y = y(ord); e = e(ord);
    
    if gval == 0
        clr = cControl; lbl = 'Control';
    else
        clr = cAnxiety; lbl = 'Anxiety';
    end
    
    errorbar(x, y, e, '-o', 'Color', clr, 'LineWidth', 1.5, ...
        'MarkerFaceColor', clr, 'MarkerSize', 6, 'DisplayName', lbl);
end

xlabel('Block', 'FontSize', 12);
ylabel('Mean estimation error', 'FontSize', 12);
legend('Location','best');
title('Mean estimation error per block by group', 'FontSize', 13);
set(gca, 'FontSize', 11, 'XTick', blocksUnique);
xlim([min(blocksUnique)-0.4, max(blocksUnique)+0.4]);

%% thing for leo
% -----------------------
% Prepare data
% -----------------------


if ~istable(controlData)
    T = struct2table(controlData);
else
    T = controlData;
end

alpha = T.alpha_t;
if iscell(alpha)
    alpha = cell2mat(alpha);
end
alpha = double(alpha(:));
block = double(T.block(:));

% -----------------------
% Compute mean and SEM per block
% -----------------------
blocksUnique = unique(block);
mean_alpha = NaN(size(blocksUnique));
sem_alpha  = NaN(size(blocksUnique));
N          = zeros(size(blocksUnique));

for bi = 1:numel(blocksUnique)
    idx = block == blocksUnique(bi);
    vals = alpha(idx);
    vals = vals(~isnan(vals));   % drop NaNs
    
    n = numel(vals);
    N(bi) = n;
    if n == 0
        mean_alpha(bi) = NaN;
        sem_alpha(bi) = NaN;
    elseif n == 1
        mean_alpha(bi) = vals(1);
        sem_alpha(bi) = NaN;
    else
        mean_alpha(bi) = mean(vals);
        sem_alpha(bi)  = std(vals) / sqrt(n);
    end
end

% -----------------------
% Plot mean ± SEM across blocks
% -----------------------
figure; hold on; box off;

errorbar(blocksUnique, mean_alpha, sem_alpha, '-o', ...
    'Color', [0 0.45 0.74], 'LineWidth', 1.5, ...
    'MarkerFaceColor', [0 0.45 0.74], 'MarkerSize', 6);

xlabel('Block', 'FontSize', 12);
ylabel('Learning rate (\alpha_t)', 'FontSize', 12);
title('Learning rate across blocks', 'FontSize', 13);
set(gca, 'FontSize', 11, 'XTick', blocksUnique);
xlim([min(blocksUnique)-0.4, max(blocksUnique)+0.4]);

% % Optional: annotate sample size per block
% for bi = 1:numel(blocksUnique)
%     if ~isnan(mean_alpha(bi))
%         text(blocksUnique(bi), mean_alpha(bi)+0.02, ...
%              sprintf('N=%d', N(bi)), ...
%              'HorizontalAlignment','center','FontSize',8);
%     end
% end

%-----------------------------------------
% estimaion errors

% -----------------------
% Prepare data
% -----------------------
if ~istable(controlData)
    T = struct2table(controlData);
else
    T = controlData;
end

err = T.e_t;

% convert to degrees
err = rad2deg(err);

% take the absolute
err = abs(err);

if iscell(err)
    err = cell2mat(err);
end
err = double(err(:));
block = double(T.block(:));

% -----------------------
% Compute mean and SEM per block
% -----------------------
blocksUnique = unique(block);
mean_err = NaN(size(blocksUnique));
sem_err  = NaN(size(blocksUnique));
N        = zeros(size(blocksUnique));

for bi = 1:numel(blocksUnique)
    idx = block == blocksUnique(bi);
    vals = err(idx);
    vals = vals(~isnan(vals));   % drop NaNs
    
    n = numel(vals);
    N(bi) = n;
    if n == 0
        mean_err(bi) = NaN;
        sem_err(bi) = NaN;
    elseif n == 1
        mean_err(bi) = vals(1);
        sem_err(bi) = NaN;
    else
        mean_err(bi) = mean(vals);
        sem_err(bi)  = std(vals) / sqrt(n);
    end
end

% -----------------------
% Plot mean ± SEM across blocks
% -----------------------
figure; hold on; box off;

errorbar(blocksUnique, mean_err, sem_err, '-o', ...
    'Color', [0 0.45 0.74], 'LineWidth', 1.5, ...
    'MarkerFaceColor', [0 0.45 0.74], 'MarkerSize', 6);

xlabel('Block', 'FontSize', 12);
ylabel('Estimation error', 'FontSize', 12);
title('Estimation error across blocks', 'FontSize', 13);
set(gca, 'FontSize', 11, 'XTick', blocksUnique);
xlim([min(blocksUnique)-0.4, max(blocksUnique)+0.4]);

% % Optional: annotate sample size per block
% for bi = 1:numel(blocksUnique)
%     if ~isnan(mean_err(bi))
%         text(blocksUnique(bi), mean_err(bi)+0.02, ...
%              sprintf('N=%d', N(bi)), ...
%              'HorizontalAlignment','center','FontSize',8);
%     end
% end
