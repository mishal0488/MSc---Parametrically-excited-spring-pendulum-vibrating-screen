clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (m+k)*0.01;
c2 = (m+k)*0.01;
c3 = (m+k)*0.01;
Fv = 10000;
Fh = 10000;
Ft = 10000;
Wh = 2.66/2*6.28;
Wv = 2.66*6.28;
Wt = 2.66*6.28;
T = 30; 
inc = 0.01;

%  SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:10],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
 Y = y(:,3);
 Y_dot = y(:,4);
 theta = y(:,5);
 theta_dot = y(:,6);
 X = y(:,1);
 X_dot = y(:,2);
 
 figure(1)
 hold on
 L1 = plot(t,Y);
 L2 = plot(t,X);
 L3 = plot(t,theta);
 legend([L1 L2 L3],'Y','X','theta');
 hold off
 
 ax = X-0.5*L*cos(theta);
 ay = Y-0.5*L*sin(theta);
 figure(2)
 plot(ax,ay);
 
 figure(3)
 hold on
 plot(t,X);
 plot(t,Y);
 
 X = ButterF(inc,6,X);
 Y = ButterF(inc,6,Y);
 theta = ButterF(inc,6,theta);
 figure(4)
 hold on
 L1 = plot(t,X);
 L2 = plot(t,Y);
 legend([L1 L2],'X','Y');
 hold off
 
  [x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3);
  figure(65)
  hold on
  L1 = plot(t,x_dotdot);
  L2 = plot(t,y_dotdot);
  L3 = plot(t,theta_dotdot);
  legend([L1 L2 L3],'xdotdot','ydotdot','thetadotdot');
  hold off
 %[freqX,ampX] = FastFt(inc,t,X);
 %[freqY,ampY] = FastFt(inc,t,Y);
 [P1,freq1]=pwelch(Y,hamming(1000),[],[],1/inc);
 [P2,freq2]=pwelch(X,hamming(1000),[],[],1/inc);
 figure(5);
 hold on
 L1 = plot(freq1,P1);
 L2 = plot(freq2,P2);
 legend([L1 L2],'X','Y');
 hold off
%  
[t1,y1] = ode15s(@Statespace3dof2excited,[0:0.01:T],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t2,y2] = ode23s(@Statespace3dof2excited,[0:0.01:T],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
[t3,y3] = ode23(@Statespace3dof2excited,[0:0.01:T],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
[t4,y4] = ode45(@Statespace3dof2excited,[0:0.01:T],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t5,y5] = ode113(@Statespace3dof2excited,[0:0.01:T],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);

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
plot([0 30],[0 0]);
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