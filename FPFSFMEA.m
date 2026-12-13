%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Citation:
% Ceylan, B. O., Memiş, S., 2025. Fuzzy parameterized fuzzy soft matrices-based
% failure mode and effects analysis (FPFS-FMEA) with ship lubricating oil
% system risk assessment. Ocean Engineering 342, 123049.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Abbreviation of Journal Title: Ocean Eng.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% https://doi.org/10.1016/j.oceaneng.2025.123049
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% https://www.researchgate.net/profile/Samet_Memis2
% https://www.researchgate.net/profile/Bulut-Ozan-Ceylan
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Demo:
% clc;
% clear all;
% % A is an O-S-D matrix with size mx3n (columns O1 S1 D1 ... On Sn Dn)
% % B is the year-based experience matrix of n experts
% % S is a risk score matrix
% % RDM is a risk decision matrix
% % HRM is the highest risk matrix
% A=randi(10,18,15);
% B=randi(15,1,5);
% [S,RDM,HRM]=FPFSFMEA(A,B);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [S,RDM,HRM]=FPFSFMEA(A,B)
%% Step 1
C = FeatureFuzzy(A);
[m,n]=size(A);
%% Step 2
D=zeros(1,3*length(B));
for j=1:length(B)
    D(1,3*j-2:3*j)=repmat([B(1,j)],1,3);
end
%% Step 3
nD=D(1,:)/max(D(1,:));
W=nD;
%% Step 4
F=zeros(m+1,n);
F(1,:)=W;
F(2:end,:)=C;
%% Step 5
[m,n]=size(F);
S=zeros(m-1,1);
for i=2:m
    for j=1:n
        S(i-1,1)=S(i-1,1)+F(1,j)*F(i,j);
    end
    S(i-1,1)=S(i-1,1)/n;
end
%% Step 6
for i=1:m-1
    if max(S)~=0
        RDM(i,1)=S(i,1)/max(S);
    else
        RDM(i,1)=1;
    end
end
count=1;
for i=1:m-1
    if(RDM(i,1)==max(RDM))
        HRM(count)=i;
        count=count+1;
    end
end
end

function B = FeatureFuzzy(A)
[m,n]=size(A);
for i=1:m
    for j=1:n
        if max(A(:,j))~=0
            B(i,j)=A(i,j)/max(A(:,j));
        else
            B(i,j)=1;
        end
    end
end
end
