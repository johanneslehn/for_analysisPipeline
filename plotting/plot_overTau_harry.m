function plot_overTau_harry(allSubBehavData, ID)
% plotCircularHistogramOverTau using circ_ksdensity
%   Plots circular density of a_t across binned tau_t values
%
% Inputs:
%   allSubBehavData: table with a_t (radians), tau_t, and ID
%   ID: optional subject ID to filter data

    nTauBins = 8; % Adjust if needed

    % Filter by ID if provided
    if nargin == 2
        idx = (allSubBehavData.ID == ID);
        if ~any(idx)
            warning('No data found for ID: %i', ID);
            return;
        end
        a_t = allSubBehavData.a_t(idx);
        tau_t = allSubBehavData.tau_t(idx);
        delta_t = allSubBehavData.delta_t(idx);
    else
        a_t = allSubBehavData.a_t;
        tau_t = allSubBehavData.tau_t;
        delta_t = allSubBehavData.delta_t;
    end

    % Clean NaNs
    valid_idx = ~isnan(a_t) & ~isnan(tau_t) & ~isnan(delta_t);
    a_t = a_t(valid_idx);
    tau_t = tau_t(valid_idx);
    delta_t = delta_t(valid_idx);
    deltaUP_t = a_t ./ delta_t;
    idx_low_0 = deltaUP_t < 0;
    idx_middle_0 = deltaUP_t >= 0 & deltaUP_t <= 1;
    idx_high_0 = deltaUP_t > 1;
    a_t_high_0 = a_t(idx_high_0);
    tau_t_high_0 = tau_t(idx_high_0);

    % disp(sum(valid_idx));
    % disp(sum(idx_low_0));
    % disp(sum(idx_middle_0));
    % disp(sum(idx_high_0));
    % disp(sum(idx_high_0)/sum(valid_idx));
    

    % % Normalize tau_t to [0,1]
    % tau_norm = (tau_t - min(tau_t)) / (max(tau_t) - min(tau_t));

    % Bin tau_t into groups needed
    tau_edges = linspace(0, 1, nTauBins + 1);
    labels = arrayfun(@(i) sprintf('%d-%d', round(tau_edges(i)*100), ...
                      round(tau_edges(i+1)*100)), 1:nTauBins, 'UniformOutput', false);

    % Colors
    cmap = parula(nTauBins);

    % Create polar plot
    figure;
    pax = polaraxes;
    rlim(pax, [0 1])
    hold(pax, 'on');
    

    % Angle grid for plotting
    theta_grid = linspace(-pi, pi, 200);

    for i = 1:nTauBins
        % Indices in current tau bin
        idx = tau_t_high_0 >= tau_edges(i) & tau_t_high_0 < tau_edges(i+1);
        theta_group = a_t_high_0(idx);


        if isempty(theta_group)
            continue;
        end

        % Use circular KDE
        % Angle grid for plotting
        theta_grid = linspace(-pi, pi, 200);

        % Use custom circular KDE
        f = circ_ksdensity(theta_group, theta_grid, 32);  % try kappa=4

        % Plot
        polarplot(pax, theta_grid, f, ...
            'LineWidth', 2, ...
            'Color', cmap(i,:), ...
            'DisplayName', labels{i});
    end

    legend(pax, 'show');
    graph_title = '';
    if nargin == 2
        graph_title = append('UP Density on RU for ID  ', mat2str(ID));
    else
        graph_title = 'UP Density on RU';
    end
    if inputname(1)== "o1SubBehavData"
        graph_title = append(graph_title,' (PE over 1)');
    elseif inputname(1)== "u1SubBehavData"
        graph_title = append(graph_title,' (PE under 1)');
        
    end
    
    title(pax, graph_title);


    % deltaUP_t(deltaUP_t > 5) = 5; % cap at 5 for better graph
    % deltaUP_t(deltaUP_t < -5) = -5; % cap at 5 for better graph
    % figure;
    % scatter(tau_t, deltaUP_t, 'filled', 'MarkerFaceColor', [0.6 0.6 0.6]); % Gray for 0–1
    % 
    % figure;
    % scatter(delta_t, a_t,  'filled', 'MarkerFaceColor', [0.6 0.6 0.6]);
    % % % plot UP/PE
    % % % Compute the UP/PE ratio
    % % deltaUP_t = a_t ./ delta_t;
    % % deltaUP_t(deltaUP_t > 5) = 5; % cap at 5 for better graph
    % % deltaUP_t(deltaUP_t < -5) = -5; % cap at 5 for better graph
    % % % Create index vectors
    % % idx_low = deltaUP_t < 0;
    % % idx_mid = deltaUP_t >= 0 & deltaUP_t <= 1;
    % % idx_high = deltaUP_t > 1;
    % % 
    % % % X-axis
    % % % x = 1:length(deltaUP_t);
    % % x = tau_t;
    % % 
    % % % Fit 2nd-degree polynomial (parabola)
    % % p = polyfit(x, deltaUP_t, 2);     % p(1)*x^2 + p(2)*x + p(3)
    % % y_fit = polyval(p, x);            % Evaluate the fitted polynomial
    % % 
    % % 
    % % % Plot
    % % figure;
    % % hold on;
    % % scatter(x(idx_mid), deltaUP_t(idx_mid), 'filled', 'MarkerFaceColor', [0.6 0.6 0.6]); % Gray for 0–1
    % % scatter(x(idx_low), deltaUP_t(idx_low), 'filled', 'MarkerFaceColor', 'r'); % Red for < 0
    % % scatter(x(idx_high), deltaUP_t(idx_high), 'filled', 'MarkerFaceColor', 'b'); % Blue for > 1
    % % 
    % % % Threshold lines
    % % yline(0, '--r', 'LineWidth', 1.5);
    % % yline(1, '--b', 'LineWidth', 1.5);
    % % 
    % % % Plot parabola
    % % plot(x, y_fit, 'k-', 'LineWidth', 2);
    % % 
    % % xlabel('Time Step');
    % % ylabel('UP/PE Ratio');
    % % title('UP/PE Scatter Plot with Threshold Highlighting');
    % % legend('0 ≤ UP/PE ≤ 1', 'UP/PE < 0', 'UP/PE > 1', 'Location', 'best');
    % % grid on;
    % % hold off;
    % % 
    % % 
    % % 
    % % % Count group sizes
    % % counts = [sum(idx_low), sum(idx_mid), sum(idx_high)];
    % % group_labels = {'< 0', '0–1', '> 1'};
    % % 
    % % % Plot bar graph
    % % figure;
    % % bar(counts, 'FaceColor', 'flat');
    % % set(gca, 'XTickLabel', group_labels);
    % % ylabel('Count');
    % % title('Distribution of UP/PE Ratio Groups');
    % % 
    % % % Optional: color the bars to match the scatter plot
    % % colormap([1 0 0; 0.6 0.6 0.6; 0 0 1]);  % red, gray, blue
    % % 
    % % disp(y_fit);
    % 
    % 
    % 

    function f = circ_ksdensity(theta_samples, theta_grid, kappa)
    % CIRC_KSDENSITY Circular KDE using von Mises kernel
    %   theta_samples: vector of angles (radians)
    %   theta_grid: vector of angles where to estimate the density (radians)
    %   kappa: concentration parameter (like 1 / bandwidth^2)
    
        if nargin < 3
            kappa = 4; % Default concentration if not specified
        end
    
        n = numel(theta_samples);
        theta_samples = theta_samples(:);
        theta_grid = theta_grid(:);
    
        % Compute kernel density estimate
        f = zeros(size(theta_grid));
        for j = 1:n
            f = f + exp(kappa * cos(theta_grid - theta_samples(j)));
        end
    
        % Normalize the density
        f = f / (n * 2 * pi * besseli(0, kappa));
    end

end