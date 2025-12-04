function metadataBehav = forPredator_bidsEventsDescr()
%FOR_BIDSEVENTSDESCR This function describes the variables of the BIDS events file
%
%   Input
%       None
%
%   Output
%       metadataBehav: Meta data for behavioral variables

% Create structure
metadataBehav = struct();

% ID
metadataBehav.ID.LongName = 'subject ID';
metadataBehav.ID.Description = 'Numbers start from 1 to maximum number of subjects';
metadataBehav.ID.Units = 'integers';

% trialnr
metadataBehav.trial.LongName = 'trial number';
metadataBehav.trial.Description = 'Numbers start from 1 to max. 60 per block';
metadataBehav.trial.Units = 'integers';

% block
metadataBehav.block.LongName = 'block number';
metadataBehav.block.Description = 'Numbers start from 1 to max 4';
metadataBehav.block.Units = 'integers';

% new_block
metadataBehav.new_block.LongName = 'new block';
metadataBehav.new_block.Description = 'Indicates when new block begins';
metadataBehav.new_block.levels = {'0: Same block', '1: New block'};

% x_t (PredatorAngle)
metadataBehav.x_t.LongName = 'predator angle';
metadataBehav.x_t.Description = 'Current outcome (predator angle in degrees)';
metadataBehav.x_t.Units = 'integers';

% b_t (playerAngle)
metadataBehav.b_t.LongName = 'player angle';
metadataBehav.b_t.Description = 'Current prediction (player angle in degrees)';
metadataBehav.b_t.Units = 'float';

% delta_t (PredictionError)
metadataBehav.delta_t.LongName = 'prediction error';
metadataBehav.delta_t.Description = 'Difference between outcome and prediction (in degrees)';
metadataBehav.delta_t.Units = 'float';

% a_t (update)
metadataBehav.a_t.LongName = 'update';
metadataBehav.a_t.Description = 'Difference between current prediction and previous prediction (in degrees)';
metadataBehav.a_t.Units = 'float';

% e_t (estimation error)
metadataBehav.e_t.LongName = 'estimation error';
metadataBehav.e_t.Description = 'Absolute difference between current prediction and predator mean (in degrees)';
metadataBehav.e_t.Units = 'float';

% mu_t (PredatorMean)
metadataBehav.PredatorMean.LongName = 'predator mean ';
metadataBehav.PredatorMean.Description = 'Mean of the outcome generating distribution (angle in degrees)';
metadataBehav.PredatorMean.Units = 'integers';

% c_t (ChangePoint)
metadataBehav.ChangePoint.LongName = 'change point';
metadataBehav.ChangePoint.Description = 'Indicates if changepoint occurred';
metadataBehav.ChangePoint.levels = {'0: No changepoint', '1: Changepoint'};

% tac
metadataBehav.tac.LongName = 'trials after change point';
metadataBehav.tac.Description = 'Counts the number of outcomes after last change point';
metadataBehav.tac.Units = 'integers';

% r_t (HitMiss)
metadataBehav.HitMiss.LongName = 'hit';
metadataBehav.HitMiss.Description = 'Indicates if the predator was caught or missed';
metadataBehav.HitMiss.levels = {'0: Miss', '1: Hit'};

% kappa_t
metadataBehav.kappa_t.LongName = 'concentration';
metadataBehav.kappa_t.Description = 'Concentration of cannon distribution (in radians!)';
metadataBehav.kappa_t.Units = 'float';

% sigma_t (PredatorStd)
metadataBehav.sigma_t.LongName = 'predator standard deviation';
metadataBehav.sigma_t.Description = 'Standard deviation of gaussian outcome-generating distribution (in degrees). Note that concentration (kappa_t) = 1 over (deg2rad(sigma))^2';
metadataBehav.sigma_t.Units = 'float';

% noiseLevel
metadataBehav.noiseLevel.LongName = 'predator noise level';
metadataBehav.noiseLevel.Description = 'Indicates the noise level of the outcome-generating distribution (factorized version of sigma)';
metadataBehav.noiseLevel.levels = {'0: low', '1: high'};

% v_t
metadataBehav.v_t.LongName = 'catch trials';
metadataBehav.v_t.Description = 'Indicates if cannon was visible or not (not used for predator task)';
metadataBehav.v_t.levels = {'0: No catch trial', '1: Catch trial'};

% torchON
metadataBehav.torchON.LongName = 'torch on';
metadataBehav.torchON.Description = 'Indicates if the torch was turned ON or not';
metadataBehav.torchON.levels = {'0: OFF', '1: ON'};

% RT
metadataBehav.RT.LongName = 'reaction time';
metadataBehav.RT.Description = 'Indicates the time to torch ON (start torch movement). Note that we also recorded confirmation RTs, indicating time to torch confirmation';
metadataBehav.RT.Units = 'float';

% confirmRT
metadataBehav.confirmRT.LongName = 'reaction time confirmation';
metadataBehav.confirmRT.Description = 'Indicates the time to confirmation of torch location. Note that we also recorded initiation RTs, indicating time until torch ON (torch movement)';
metadataBehav.confirmRT.Units = 'float';

% predAttackTime
metadataBehav.predAttackTime.LongName = 'predator attack time';
metadataBehav.predAttackTime.Description = 'Indicates duration (in ms) of the prediction window';
metadataBehav.predAttackTime.Units = 'integers';

% PredatorType
metadataBehav.PredatorType.LongName = 'predator type';
metadataBehav.PredatorType.Description = 'Indicates fast, moderate, or slow predator (factorized version of PredatorAttackTime)';
metadataBehav.PredatorType.levels = {'1: fast', '2: moderate', '3: slow'};

% gameScore
metadataBehav.gameScore.LongName = 'game score';
metadataBehav.gameScore.Description = 'Indicates total game score (points accumulated) so far within the block';
metadataBehav.gameScore.Units = 'integers';

% timeTrialStart
metadataBehav.timeTrialStart.LongName = 'timestamp trial start';
metadataBehav.timeTrialStart.Description = 'Indicates the time stamp for start of the trial';
metadataBehav.timeTrialStart.Units = 'float';

% timePredWarning
metadataBehav.timePredWarning.LongName = 'timestamp predator warning';
metadataBehav.timePredWarning.Description = 'Indicates the time stamp for predator warning';
metadataBehav.timePredWarning.Units = 'float';

% timeJitter
metadataBehav.timeJitter.LongName = 'timestamp jitter';
metadataBehav.timeJitter.Description = 'Indicates the time stamp for the jitter window';
metadataBehav.timeJitter.Units = 'float';

% timeOutcome
metadataBehav.timeOutcome.LongName = 'timestamp outcome';
metadataBehav.timeOutcome.Description = 'Indicates the time stamp for the outcome window';
metadataBehav.timeOutcome.Units = 'float';

% timeMiss
metadataBehav.timeMiss.LongName = 'timestamp miss';
metadataBehav.timeMiss.Description = 'Indicates the time stamp for misses (predator-player collision)';
metadataBehav.timeMiss.Units = 'float';

% timeHit
metadataBehav.timeHit.LongName = 'timestamp hit';
metadataBehav.timeHit.Description = 'Indicates the time stamp for hits (predator-torch collision)';
metadataBehav.timeHit.Units = 'float';

% durJitter
metadataBehav.durJitter.LongName = 'duration jitter';
metadataBehav.durJitter.Description = 'Indicates the duration of the jitter window (in ms)';
metadataBehav.durJitter.Units = 'integers';

% durITI
metadataBehav.durITI.LongName = 'duration ITI';
metadataBehav.durITI.Description = 'Indicates the duration of the intertrial interval (in ms)';
metadataBehav.durITI.Units = 'integers';

end
