
model_up = nan(n_subj, 1);
part_up = nan(n_subj, 1);

for i = 1:n_subj
    % Logical index for ID
    indices = (allSubBehavData.ID == i);
    
    % Extract subset for fields dynamically
    subBehavData = structfun(@(x) x(indices), allSubBehavData, 'UniformOutput', false);
    
    subModelData = structfun(@(x) x(indices), samples, 'UniformOutput', false);

    model_up(i,1) = mean(subBehavData.a_t);

    part_up(i, 1) = mean(subModelData.a_t);

end

% first fit the model

% extract estimated parameteres
% simulate data using estimated parameters
% extract predicted updates and compare

%%
%df_data = results.parameters;
df_model = table();
df_model.omikron_0 = results.parameters.omikron_0;
df_model.omikron_1 = results.parameters.omikron_1;
df_model.h = results.parameters.h;
df_model.s = results.parameters.s;
df_model.u = results.parameters.u;
df_model.sigma_H = results.parameters.sigma_H;

for_simulation(allSubBehavData, df_data, n_subj, true, true);