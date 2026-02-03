data0 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\10.CSV");
ax0 = data0(:,1)*9.81;
ay0 = data0(:,2)*9.81;
az0 = data0(:,3)*9.81;
gx0  = data0(:,4);
gy0 = data0(:,5);
gz0 = data0(:,6);
t0 = data0(:,7);

data1 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\11.CSV");
ax1 = data1(:,1)*9.81;
ay1 = data1(:,2)*9.81;
az1 = data1(:,3)*9.81;
gx1  = data1(:,4);
gy1 = data1(:,5);
gz1 = data1(:,6);
t1 = data1(:,7);

data2 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\12.CSV");
ax2 = data2(:,1)*9.81;
ay2 = data2(:,2)*9.81;
az2 = data2(:,3)*9.81;
gx2  = data2(:,4);
gy2 = data2(:,5);
gz2 = data2(:,6);
t2 = data2(:,7);

data3 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\13.CSV");
ax3 = data3(:,1)*9.81;
ay3 = data3(:,2)*9.81;
az3 = data3(:,3)*9.81;
gx3  = data3(:,4);
gy3 = data3(:,5);
gz3 = data3(:,6);
t3 = data3(:,7);

data4 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\14.CSV");
ax4 = data4(:,1)*9.81;
ay4 = data4(:,2)*9.81;
az4 = data4(:,3)*9.81;
gx4  = data4(:,4);
gy4 = data4(:,5);
gz4 = data4(:,6);
t4 = data4(:,7);;


r = 0.3;
L = 1.1;
k = 27.594*1000;
m = 23.64;
c1 = (r^2)*0.001;
c2 = (m+k)*0.001;
c3 = (r^2)*0.001;
Fv = 1000*0; 
Fh = 1000*0;
Ft = 1000*0;
Wh = 1.34*6.28*0;
Wv = 1.34*2*6.28*0;
Wt = 16*6.281*0;

Wtt = 16*6.28*0;
Ftt = 100*0;
inc = 0.001;
SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);


Fc = 60/1200; %cut off frequency
[b1 a1] = butter(6,Fc,'low');
A = filtfilt(b1,a1,gx0);
A = detrend(A);
Amax = max(abs(A));
A = A./Amax;

B = filtfilt(b1,a1,gx1);
B = detrend(B);
Amax = max(abs(B));
B = B./Amax;
[t1 B B2 B3] = cut(t1,B,B,B,0.2825,2,1/1200);

C = filtfilt(b1,a1,gx2);
C = detrend(C);
Amax = max(abs(C));
C = C./Amax;

D = filtfilt(b1,a1,gx3);
D = detrend(D);
Amax = max(abs(D));
D = D./Amax;

E = filtfilt(b1,a1,gx4);
E = detrend(E);
Amax = max(abs(E));
E = E./Amax;

CC = [0.252+0.02 0.342 0.488 1.06 0];
for i = 1:5
     [t,y] = ode45(@Statespace3dof2excited,[0:inc:2],[0 0 0.355 0 deg2rad(4)*0 0],SolverOptions,r,L,k,m,(m+k)*i/1000,(m+k)*i/1000,(m+k)*i/1000,Fh,Fv,Ft,Wh,Wv,Wt); 
     [x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(m+k)*i/1000,(m+k)*i/1000,(m+k)*i/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);
     theta_dot = y(:,6);
     [t x_dotdot y_dotdot theta_dot] = cut(t,x_dotdot,y_dotdot,theta_dotdot,CC(i),2,inc);
     subplot(5,1,i)
     hold on
     xlim([0 2]);
     
  
     F = filtfilt(b1,a1,theta_dot);
     F = detrend(F);
     
     Bmax = max(abs(F));
     F = F./Bmax;
     L1 = plot(t,F);
     L2 = plot(t4,E);
     legend([L1 L2],'Numerical Simulation','Recording 5');
     xlabel("Time in seconds");
     ylabel("deg/s");
     %title("Damping Ratio (%)",i/1000*100);
     
%      F = filtfilt(b1,a1,y_dotdot);
%      F = detrend(F)
%      Bmax = max(F);
%      F = F./Bmax;
%      figure(i)
%      hold on
%      xlim([0 2]);
%      L1 = plot(t,F);
%      l2 = plot(t0,A);
%      L3 = plot(t1,B);
%      L4 = plot(t2,C);
%      L5 = plot(t3,D);
%      L6 = plot(t4,E);
     %legend([L1 L2 L3 L4 L5 L6],'Numerical Simulation','Recording 1','Recording 2','Recording 3','Recording 4','Recording 5');
end


% Fc = 60/1200; %cut off frequency
% [b1 a1] = butter(4,Fc,'low');
% A = filtfilt(b1,a1,az1);
% 
% figure(2)
% hold on
%      xlim([0 2]);
% L1 = plot(t1,A)
% L2 = plot(t,y_dotdot)
% 
% legend([L1 L2],'Experimental','Numerical');

