%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Demo: risk assessment of a ship lubricating oil system
% (18 failure modes, 5 experts)
% Reproduces the results of RPN-FMEA (Table 4) and FPFS-FMEA with equal
% and fuzzy weights (Table 5) in
% Ceylan, B. O., Memiş, S., 2025. Ocean Engineering 342, 123049.
% https://doi.org/10.1016/j.oceaneng.2025.123049
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clc;
clear;
load('LO_data.mat');      % OSD: 18x15 O-S-D matrix, B: 1x5 experience matrix
m=size(OSD,1);

%% RPN-FMEA (geometric mean of the expert scores)
O=prod(OSD(:,1:3:end),2).^(1/5);
S=prod(OSD(:,2:3:end),2).^(1/5);
D=prod(OSD(:,3:3:end),2).^(1/5);
RPN=O.*S.*D;

%% FPFS-FMEA
[S1,RDM1]=FPFSFMEA(OSD,[1 1 1 1 1]);      % equal weights (EW)
[S2,RDM2,HRM]=FPFSFMEA(OSD,B);            % fuzzy weights (FW)

%% Ranking orders (1: the highest risk)
Rank=zeros(m,3);
X=[RPN RDM1 RDM2];
for j=1:3
    [~,idx]=sort(X(:,j),'descend');
    Rank(idx,j)=1:m;
end

fprintf('Code    RPN-FMEA         FPFS-FMEA (EW)           FPFS-FMEA (FW)\n');
fprintf('        Score    Rank    Score   Decision Rank    Score   Decision Rank\n');
for i=1:m
    fprintf('LO-%02d %8.4f  %4d    %.4f  %.4f  %4d    %.4f  %.4f  %4d\n', ...
        i,RPN(i),Rank(i,1),S1(i),RDM1(i),Rank(i,2),S2(i),RDM2(i),Rank(i,3));
end
fprintf('\nHighest risk by FPFS-FMEA (FW): LO-%02d\n',HRM(1));
