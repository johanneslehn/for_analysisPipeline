function [emp_LR] = calc_empiricalLR (allSubBehavData, subj_num)
% this function calculates the empirial LR and (#TODO) adjusts it to reduce bias
% from small prediction errors

if ~exist('subj_num', 'var') || isempty(subj_num)
    emp_LR = abs(allSubBehavData.a_t) ./ abs(allSubBehavData.delta_t);
else
    emp_LR = allSubBehavData.a_t(allSubBehavData.subj_num == subj_num) ./ allSubBehavData.delta_t(allSubBehavData.subj_num == subj_num);
end

