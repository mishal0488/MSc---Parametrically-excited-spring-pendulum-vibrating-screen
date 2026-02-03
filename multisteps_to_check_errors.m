clc;
clear;
r = 0.5;
L = 2;
k = 266*1000/2;
m = 3755;
c1 = (m+k)*0.0;
c2 = (m+k)*0.0;
c3 = (m+k)*0.0;
Fv = 30000*0;
Fh = 30000*0;
Ft = 30000*0;
Wh = 1.34*6.28;
Wv = 2.66*6.28;
Wt = 2.66*6.28;
T = 20;
step_size = 0.01;
inc = 0.01;
step_inc = T/step_size; %must always be a round number
steps_per_inc = step_size;
total_steps = T/inc;

 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 

% 
%  [T1,Y1] =  ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,1);
%  [T2,Y2] =  ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,2);
%  [T3,Y3] =  ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,3);
%  [T4,Y4] =  ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,4);
%  [T5,Y5] =  ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,5);

     [T1,Y1] = ode15s(@Statespace3dof2excited,[0:inc:T],[0.05 0 r+0.1 0. deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
     [T2,Y2] = ode23s(@Statespace3dof2excited,[0:inc:T],[0.05 0 r+0.1 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
     [T3,Y3] = ode23(@Statespace3dof2excited,[0:inc:T],[0.05 0 r+0.1 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
     [T4,Y4] = ode45(@Statespace3dof2excited,[0:inc:T],[0.05 0 r+0.1 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
     [T5,Y5] = ode113(@Statespace3dof2excited,[0:inc:T],[0.05 0 r+0.1 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
 
 t1 = T1;
 y1 = Y1;
 
 t2 = T2;
 y2 = Y2;
 
 t3 = T3;
 y3 = Y3;
 
 t4 = T4;
 y4 = Y4;
 
 t5 = T5;
 y5 = Y5;

figure(99)
hold on
subplot(3,1,1)
hold on
L1 = plot(t1,y1(:,1));
subplot(3,1,1)
hold on
L2 = plot(t2,y2(:,1));
subplot(3,1,1)
hold on
L3 = plot(t3,y3(:,1));
subplot(3,1,1)
hold on
L4 = plot(t4,y4(:,1));
subplot(3,1,1)
hold on
L5 = plot(t5,y5(:,1));
subplot(3,1,1)
hold on
legend([L1 L2 L3 L4 L5],'ODE15s','ODE23s','ODE23','ODE45','ODE113')
title('X Component');
xlabel('Time in Seconds');
ylabel('meters');
subplot(3,1,2);
hold on
L1 = plot(t1,y1(:,3));
subplot(3,1,2);
hold on
L2 = plot(t2,y2(:,3));
subplot(3,1,2);
hold on
L3 = plot(t3,y3(:,3));
subplot(3,1,2);
hold on
L4 = plot(t4,y4(:,3));
subplot(3,1,2);
hold on
L5 = plot(t5,y5(:,3));
legend([L1 L2 L3 L4 L5],'ODE15s','ODE23s','ODE23','ODE45','ODE113')
title('Y Component');
xlabel('Time in Seconds');
ylabel('meters');
hold off
subplot(3,1,3)
hold on
L1 = plot(t1,y1(:,5));
subplot(3,1,3)
hold on
L2 = plot(t2,y2(:,5));
subplot(3,1,3)
hold on
L3 = plot(t3,y3(:,5));
subplot(3,1,3)
hold on
L4 = plot(t4,y4(:,5));
subplot(3,1,3)
hold on
L5 = plot(t5,y5(:,5));
legend([L1 L2 L3 L4 L5],'ODE15s','ODE23s','ODE23','ODE45','ODE113')
title('Theta Component');
xlabel('Time in Seconds');
ylabel('rad');
hold off
