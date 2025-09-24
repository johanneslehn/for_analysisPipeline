function plot_singleSubj (allSubBehavData, whichSub)
% This function plots the behavioral data for a single subject
% Plotting the latent variables for single subject
subsetIdx = allSubBehavData.subj_num == whichSub;

df_subj = structfun(@(x) x(subsetIdx, :), allSubBehavData, 'UniformOutput', false);
% xtrials = length(df_subj.x_t);
% figure();
% plot(1:length(df_subj.x_t), df_subj.x_t);
% hold on
% plot(1:length(df_subj.x_t), df_subj.mu_t);
% hold off
% legend({'current outcome', 'cannon aim'});
% 
% figure();
% hold on
% plot(1:length(df_subj.x_t), df_subj.delta_t);
% yline(0);
% hold off
% legend({'prediction error'});
% 
% figure();
% plot(1:length(df_subj.x_t), df_subj.tau_t);
% hold on
% plot(1:length(df_subj.x_t), df_subj.omega_t);
% plot(1:length(df_subj.x_t), df_subj.alpha_t);
% hold off
% legend({'RU', 'CPP','LR'});

%subplot test
figure;

% First subplot: Current outcome vs. Cannon aim
subplot(3,1,1);
plot(1:length(df_subj.x_t), rad2deg(df_subj.x_t), 'bo'); % Blue line for x_t
hold on;
plot(1:length(df_subj.x_t), rad2deg(df_subj.mu_t), 'r--', 'LineWidth', 1.5); % Red dashed line for mu_t
plot(1:length(df_subj.x_t), rad2deg(df_subj.b_t), 'm-');
hold off;
legend({'Outcome', 'Cannon Aim','Prediction'});
title('Task Behavior');
xlabel('Trial');
ylabel('Value');
grid on;

% Second subplot: Prediction error
subplot(3,1,2);
plot(1:length(df_subj.x_t), df_subj.delta_t, 'k', 'LineWidth', 1.5); % Black line for delta_t
hold on;
yline(0, 'r--', 'LineWidth', 1.5); % Red dashed horizontal line at 0
hold off;
legend({'Prediction Error'});
title('Prediction Error Over Trials');
xlabel('Trial');
ylabel('Prediction Error');
grid on;

% % Third subplot: RU, CPP, and LR
% subplot(3,1,3);
% plot(1:length(df_subj.x_t), df_subj.tau_t, 'g', 'LineWidth', 1.5); % Green line for RU
% hold on;
% plot(1:length(df_subj.x_t), df_subj.omega_t, 'm', 'LineWidth', 1.5); % Magenta line for CPP
% plot(1:length(df_subj.x_t), df_subj.alpha_t, 'c', 'LineWidth', 1.5); % Cyan line for LR
% hold off;
% legend({'RU', 'CPP', 'LR'});
% title('RU, CPP, and LR Over Trials');
% xlabel('Trial');
% ylabel('Value');
% grid on;

% Third subplot: RU, CPP, and LR
subplot(3,1,3);
hold on;
plot(1:length(df_subj.x_t), df_subj.alpha_t, 'g', 'LineWidth', 1.5); % Cyan line for LR
hold off;
title('Learning Rate Over Trials');
xlabel('Trial');
ylabel('Learning Rate');
grid on;


%close;
