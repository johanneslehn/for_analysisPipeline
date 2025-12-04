% BIDS config script: Script to setup BIDS transformation
% Template by rasmus bruckner, edited by felkla - July 2025

% Identify parent directory of this config script
parentDirectory = fileparts(mfilename('fullpath'));
cd(parentDirectory)

% add all relevant scripts to path
addpath(genpath(fullfile('..','..','..','Scripts','Analysis','Modeling','for_analysisPipeline')))

% Data directory
% This is the folder where raw data should be saved. It should contain 
% subfolders that are named according to the subject IDs. The subfolders 
% should contain the data .csv files (for Predator task). 
% For example: dataDir/sub-001/behav/game-data_1.csv
%grandparentDir = fileparts(parentDirectory);
grandparentDir = "C:\Users\te65luf\Documents\Nextcloud\1_laufend_FOR_Statistical Learning (HH)\Auswertung\Predator_beh";
dataDir = strcat(grandparentDir, filesep, 'data');

% This is the (new) BIDS folder
bidsDir = strcat(grandparentDir, filesep, 'bids_data');

% Check if we need a new directory
if exist(bidsDir, 'dir') == false
    mkdir(bidsDir)
end

% Overwrite existing files?
force = false;

% Run BIDS transformation
forPredator_bidsMain(dataDir, bidsDir, force)
