%02/12/2022
%Mishal Mohanlal 
% takes out specific time interval from a data set

function [tt axx ayy azz] = cut(t,ax,ay,az,C1,C2,deltaT)

n=0;
s = size(t);
s = s(1,1);
for k = 1:size(t(:,1))
  if (t(k) >= C1) && (t(k) < C2)
    n = n+1;
    tt(n) = deltaT*(n-1);

    axx(n) = ax(k);
    ayy(n) = ay(k);
    azz(n) = az(k);  
  end
  end
end 
