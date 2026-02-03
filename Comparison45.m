clc;
clear;
r = 0.5;
L = 2;

k = 266*1000;
m = 3755;
c1 = (0.5*m+k)*0.01*0;
c2 = (0.5*m+k)*0.01*0;
c3 = (0.5*m+k)*0.01*0;
SolverOptions = odeset('RelTol',1e-10,'AbsTol',1e-10);
T = 30;

for j = 1:5
[t1,y1] = ode15s(@Statespace3dof2,[0:0.001:T],[0.052293 0 r+0.1 0 deg2rad(j) 0],SolverOptions,r,L,k,m,c1,c2,c3);
[t2,y2] = ode23s(@Statespace3dof2,[0:0.001:T],[0.052293 0 r+0.1 0 deg2rad(j) 0],SolverOptions,r,L,k,m,c1,c2,c3); 
[t3,y3] = ode23(@Statespace3dof2,[0:0.001:T],[0.052293 0 r+0.1 0 deg2rad(j) 0],SolverOptions,r,L,k,m,c1,c2,c3); 
[t4,y4] = ode45(@Statespace3dof2,[0:0.001:T],[0.052293 0 r+0.1 0 deg2rad(j) 0],SolverOptions,r,L,k,m,c1,c2,c3);
[t5,y5] = ode113(@Statespace3dof2,[0:0.001:T],[0.052293 0 r+0.1 0 deg2rad(j) 0],SolverOptions,r,L,k,m,c1,c2,c3);

ODE45_15s_x = y4(:,1)-y1(:,1);
ODE45_15s_y = y4(:,3)-y1(:,3);
ODE45_15s_theta = y4(:,5)-y1(:,5);


ODE45_23s_x = y4(:,1)-y2(:,1);
ODE45_23s_y = y4(:,3)-y2(:,3);
ODE45_23s_theta = y4(:,5)-y2(:,5);

ODE45_23_x = y4(:,1)-y3(:,1);
ODE45_23_y = y4(:,3)-y3(:,3);
ODE45_23_theta = y4(:,5)-y3(:,5);
 
ODE45_113_x = y4(:,1)-y5(:,1);
ODE45_113_y = y4(:,3)-y5(:,3);
ODE45_113_theta = y4(:,5)-y5(:,5);

figure(j)
txt = ['Initial Conditions with Theta = ',num2str(j)];
sgtitle(txt)
subplot(3,1,1)
hold on
L1 = plot(t1,ODE45_15s_x)
subplot(3,1,1)
hold on
L2 = plot(t1,ODE45_23s_x)
subplot(3,1,1)
hold on
L3 = plot(t1,ODE45_23_x)
subplot(3,1,1)
hold on
L4 = plot(t1,ODE45_113_x)
title('X Component');
xlabel('Time in Seconds');
ylabel('meters');


subplot(3,1,2)
hold on
L1 = plot(t1,ODE45_15s_y)
subplot(3,1,2)
hold on
L2 = plot(t1,ODE45_23s_y)
subplot(3,1,2)
hold on
L3 = plot(t1,ODE45_23_y)
subplot(3,1,2)
hold on
L4 = plot(t1,ODE45_113_y)
title('Y Component');
xlabel('Time in Seconds');
ylabel('meters');

subplot(3,1,3)
hold on
L1 = plot(t1,ODE45_15s_theta)
subplot(3,1,3)
hold on
L2 = plot(t1,ODE45_23s_theta)
subplot(3,1,3)
hold on
L3 = plot(t1,ODE45_23_theta)
subplot(3,1,3)
hold on
L4 = plot(t1,ODE45_113_theta)
title('Theta Component');
xlabel('Time in Seconds');
ylabel('rad');
legend([L1 L2 L3 L4],'ODE45-ODE15s','ODE45-ODE23s','ODE45-ODE23','ODE45-ODE113');
end