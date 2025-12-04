function forPredator_bidsMain(dataDir, bidsDir, force)
% FOR_BIDSMAIN This function converts predator data to BIDS format
%
%   Input
%       dataDir: Directory with raw data
%       bidsDir: Directory for BIDS data
%       force: Boolean flagging whether to overwrite existing files /FK
%
%   Output
%       None
%
% edited by felkla - July 2025
% further edited by JML - December 2025

% Overwrite existing files?
if ~exist('force','var')
    force = false;
end

% Add data directory and jsonlab library
addpath(genpath(dataDir));
addpath(genpath('JSONLAB'));

% Extract folders and data filnenames
whichFolders = dir(fullfile(dataDir));

% allFilenames = whichFolders(contains({whichFolders.name}, {'sub'}));
% changed to my folder structure
allFilenames = whichFolders(~ismember({whichFolders.name}, {'.','..', '.DS_Store'}));

% Cycle over filenames
for j = 1:length(allFilenames)

    % Go into subject/behav folder and extract data files
    % whichFiles = dir(fullfile(dataDir, allFilenames(j).name,'behav'));
    whichFiles = dir(fullfile(dataDir, allFilenames(j).name));
    subjFilenames = whichFiles(contains({whichFiles.name},{'.csv'}));

    subjName = allFilenames(j).name;
    subjNum = str2double(subjName(4:end));

    % Cycle over subject filenames
    for i = 1:length(subjFilenames)

        % Select current subject
        currentFilename = subjFilenames(i).name;

        % Load data
        predatorData = readtable(currentFilename);

    end

    % Check for -and remove- duplicates
    duplicates = [];
    for t = 2:size(predatorData,1)
        if predatorData.trialNumber(t) == predatorData.trialNumber(t-1)
            duplicates = [duplicates; t];
        end
    end
    if ~isempty(duplicates)
        predatorData(duplicates,:) = [];
    end

    % Run BIDS conversion for current subject
    % ---------------------------------------

    % Data directory with variable subject string
    if subjNum < 10
        sub_string = 'sub-00';
    elseif subjNum < 100
        sub_string = 'sub-0';
    else
        sub_string = 'sub-';
    end

    % Full data directory
    data_dir = fullfile(bidsDir, [sub_string num2str(subjNum)]);

    % Check if we need a new directory
    if exist(data_dir, 'dir') == false
        mkdir(data_dir)
    end

    % account for too-slow responses?
    % predatorData.playerAngle(~predatorData.torchON) = NaN;
    
    % Compute additional variables of interest
    predatorData.ChangePoint(1) = 1; % set first trial as a change point
    predatorData.new_block = [true; diff(predatorData.BlockNumber)]; % new-block indicator
    predatorData.concentration = 1./(deg2rad(predatorData.PredatorStd).^2); % concentration (inverse noise) in radians
    predatorData.catchTrials = zeros(size(predatorData,1),1);
    [predatorData.update,predatorData.estimationError,predatorData.trialsAfterCP] = deal(NaN([size(predatorData,1),1]));
    for t = 1:size(predatorData,1)
        % update (in degrees)
        if t > 1
            predatorData.update(t) = rad2deg(circ_dist(deg2rad(predatorData.playerAngle(t)), deg2rad(predatorData.playerAngle(t-1))));
        end

        % estimation error (in degrees)
        predatorData.estimationError(t) = abs(rad2deg(circ_dist(deg2rad(predatorData.playerAngle(t)), deg2rad(predatorData.PredatorMean(t)))));

        % trials after CP
        predatorData.trialsAfterCP(t) = t - find(predatorData.ChangePoint(1:t),1,'last');

    end

    % check if noiselevel variable is in the data, if not add it in
    if exist('predatorData.StochasticityLevel','var') == 0
        for t = 1:size(predatorData,1)
           
            if predatorData.PredatorStd(t) == 20
                predatorData.StochasticityLevel(t) = 0;
            elseif predatorData.PredatorStd(t) == 30
                predatorData.StochasticityLevel(t) = 1;
            else
                error(strcat("error in stochasticity levels of subj",subjNum));
            end

        end
    end

    % Create events file from raw predator data
    events_t = table(predatorData.subjectID, predatorData.trialNumber, ...
        predatorData.BlockNumber, predatorData.new_block, predatorData.PredatorAngle, ...
        predatorData.playerAngle, predatorData.PredictionError, predatorData.update, ...
        predatorData.estimationError, predatorData.PredatorMean, predatorData.ChangePoint, ...
        predatorData.trialsAfterCP, predatorData.HitMiss, predatorData.concentration, ...
        predatorData.PredatorStd, predatorData.StochasticityLevel, predatorData.catchTrials, ...
        predatorData.torchON, predatorData.RTInitiation, predatorData.RTConfirmation, ...
        predatorData.PredatorAttackTime, predatorData.PredatorType, predatorData.Totalscore, ...
        predatorData.HazardRate, predatorData.EndQuizAnswers, ...
        'VariableNames', ...
        {'ID','trialnr','block','new_block','x_t','b_t','delta_t','a_t','e_t','mu_t','c_t','tac','r_t','kappa_t','sigma_t', ...
        'stochasticityLevel','v_t','torchON','RT','confirmRT','predAttackTime','predatorType','gameScore','hazard_rate', ...
        'EndQuizAnswers', ...
        });
    
    % Events.csv and .tsv filenames
    events_csv = fullfile(data_dir, [[sub_string, num2str(subjNum)] '_task-predator_behav.csv']);
    events_tsv = fullfile(data_dir, [[sub_string, num2str(subjNum)] '_task-predator_behav.tsv']);

    % Check if files exists
    if exist(events_tsv, 'file') && ~force

        % If so, load file for comparison
        existingBidsFile = readtable(events_tsv, 'FileType', 'text', 'Delimiter', '\t');
        createNewFile = false;

        % Check if current and new file are equal
        isEqual = safeSave(existingBidsFile, events_t);

    else
        createNewFile = true;
    end


    if createNewFile

        % Create new file
        writetable(events_t, events_csv,'Delimiter', '\t'); % as .csv
        copyfile(events_csv, events_tsv); % as .tsv
        delete(events_csv); % delete .csv
        
        if force
            % Inform user that existing file is being overwritten
            fprintf('%s%i: BIDS file exists but variable force == true. Overwriting BIDS file now.\n', sub_string, subjNum);
        else
            % Inform user that new file is being created
            fprintf('%s%i: BIDS file did not exist. Creating it now.\n', sub_string, subjNum);
        end

    elseif isEqual == false

        % Create file with different name to avoid accidental overwriting
        events_csv = fullfile(data_dir, [[sub_string, num2str(subjNum)] '_task-predator_behav.csv']);
        events_tsv = fullfile(data_dir, [[sub_string, num2str(subjNum)] '_task-predator_behav.tsv']);
        writetable(events_t, events_csv,'Delimiter', '\t'); % as .csv
        copyfile(events_csv, events_tsv); % as .tsv
        delete(events_csv); % delete .csv

        % Inform user that new file with new name is being created
        fprintf('%s%i: BIDS file exists but incompatible with new one! Saving with suffix "_new".\n', sub_string, subjNum)

    else

        % Inform user that nothing was updated
        fprintf('%s%i: BIDS file exists and is consistent. No need to update.\n', sub_string, subjNum);

    end

    % Add metadata
    % ------------

    % Events description
    metadata_beh = forPredator_bidsEventsDescr();

    % Save .json metadata file
    savejson('', metadata_beh, 'FileName', ...
    fullfile(data_dir, [sub_string, num2str(subjNum), '_task-predator_behav.json']));


end

% Add supplementary information function later
% for_bidsSupplnf(bidsDir)

    function isEqual = safeSave(existingTable, newTable)
        %SAFESAVE This function compares two tables to ensure that the
        % new table is saved safely
        %
        %   The function compares an existing and new structure and checks
        %   if they are equal.
        %
        %   Input
        %       existingTable: Current structure
        %       newTable: New structure
        %
        %   Output
        %       isEqual: Binary variable indicating equality


        % Define a tolerance
        tolerance = 1e-6;

        % First, check if tables have the same size and variable names
        if isequal(size(existingTable), size(newTable)) && isequal(existingTable.Properties.VariableNames, newTable.Properties.VariableNames)

            % Assume tables contain only numeric data; handle non-numeric columns separately if needed
            numericColumns = varfun(@isnumeric, existingTable, 'OutputFormat', 'uniform');
            isEqual = true;

            % Loop through each numeric column to compare within tolerance
            for c = find(numericColumns)

                % Get the data from the corresponding columns
                col1 = existingTable{:, c};
                col2 = newTable{:, c};

                % Compare the columns element-wise, accounting for NaNs and tolerance
                isEqualColumn = isequaln(col1, col2) || all(abs(col1 - col2) < tolerance | (isnan(col1) & isnan(col2)));

                if ~isEqualColumn
                    isEqual = false;
                    break;
                end
            end
        else
            isEqual = false;
        end
    end
end
