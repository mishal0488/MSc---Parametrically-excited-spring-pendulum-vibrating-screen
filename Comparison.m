clc;
clear;
r = 0.3;
L = 1.1;
k = 27549;
m = 23.64;
c1 = (r^2)*0.001;
c2 = (m+k)*0.001;
c3 = (r^2)*0.001;
Fv = 1000*0;
Fh = 1000*0;
Ft = 1000*0;
Wh = 1.34*6.28*0;
Wv = 1.34*2*6.28*0;
Wt = 1.34*6.28*0;
inc = 0.01;
SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);

     [t1,y1] = ode15s(@Statespace3dof2excited,[0:inc:7],[0 0 0.3 0 deg2rad(3.8) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
     [t2,y2] = ode23s(@Statespace3dof2excited,[0:inc:7],[0 0 0.3 0 deg2rad(3.8) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
     [t3,y3] = ode23(@Statespace3dof2excited,[0:inc:7],[0 0 0.3 0 deg2rad(3.8) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
     [t4,y4] = ode45(@Statespace3dof2excited,[0:inc:7],[0 0 0.3 0 deg2rad(3.8) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
     [t5,y5] = ode113(@Statespace3dof2excited,[0:inc:7],[0 0 0.3 0 deg2rad(3.8) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
 

figure(1)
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
title('Theta Component ');
xlabel('Time in Seconds');
ylabel('rad');
hold off
[x_dotdot1,y_dotdot1,theta_dotdot1] = ACC(y1,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t1);
figure(100)
hold on
subplot(3,1,1)
plot(t1,x_dotdot1);
subplot(3,1,2)
plot(t1,y_dotdot1);
subplot(3,1,3);
plot(t1,theta_dotdot1);

Fs = 1/0.001; %samping rate
Fc = 1/(Fs/2); %cut off frequency

% [b1 a1] = butter(6,Fc,'high');
% X1 = detrend(y1(:,1),1);
% X1 = filtfilt(b1,a1,X1);
% Y1 = detrend(y1(:,3),1);
% Y1 = filtfilt(b1,a1,Y1);
% theta1 = detrend(y1(:,5),1);
% theta1 = filtfilt(b1,a1,theta1);
% 
% 
% X2 = detrend(y2(:,1),1);
% X2 = filtfilt(b1,a1,X2);
% Y2 = detrend(y2(:,3),1);
% Y2 = filtfilt(b1,a1,Y2);
% theta2 = detrend(y2(:,5),1);
% theta2 = filtfilt(b1,a1,theta2);
% 
% X3 = detrend(y3(:,1),1);
% X3 = filtfilt(b1,a1,X3);
% Y3 = detrend(y3(:,3),1);
% Y3 = filtfilt(b1,a1,Y3);
% theta3 = detrend(y3(:,5),1);
% theta3 = filtfilt(b1,a1,theta3);
% 
% 
% X4 = detrend(y4(:,1),1);
% X4 = filtfilt(b1,a1,X4);
% Y4 = detrend(y4(:,3),1);
% Y4 = filtfilt(b1,a1,Y4);
% theta4 = detrend(y4(:,5),1);
% theta4 = filtfilt(b1,a1,theta4);
% 
% 
% X5 = detrend(y5(:,1),1);
% X5 = filtfilt(b1,a1,X5);
% Y5 = detrend(y5(:,3),1);
% Y5 = filtfilt(b1,a1,Y5);
% theta5 = detrend(y5(:,5),1);
% theta5 = filtfilt(b1,a1,theta5);
% 
% figure(9)
% hold on
% subplot(3,1,1)
% hold on
% L1 = plot(t1,X1);
% subplot(3,1,1)
% hold on
% L2 = plot(t1,X2);subplot(3,1,1)
% hold on
% L3 = plot(t1,X3);subplot(3,1,1)
% hold on
% L4 = plot(t1,X4);subplot(3,1,1)
% hold on
% L5 = plot(t1,X5);
% legend([L1 L2 L3 L4 L5],'ODE15s','ODE23s','ODE23','ODE45','ODE113')
% title('X Component (filtered results)');
% xlabel('Time in Seconds');
% ylabel('meters');
% hold on
% subplot(3,1,2)
% hold on
% L1 = plot(t1,Y1);
% subplot(3,1,2)
% hold on
% L2 = plot(t1,Y2);
% subplot(3,1,2)
% hold on
% L3 = plot(t1,Y3);
% subplot(3,1,2)
% hold on
% L4 = plot(t1,Y4);
% subplot(3,1,2)
% hold on
% L5 = plot(t1,Y5);
% legend([L1 L2 L3 L4 L5],'ODE15s','ODE23s','ODE23','ODE45','ODE113')
% title('Y Component (filtered results)');
% xlabel('Time in Seconds');
% ylabel('meters');
% hold on
% subplot(3,1,3)
% hold on
% L1 = plot(t1,theta1);
% subplot(3,1,3)
% hold on
% L2 = plot(t1,theta2);
% subplot(3,1,3)
% hold on
% L3 = plot(t1,theta3);
% subplot(3,1,3)
% hold on
% L4 = plot(t1,theta4);
% subplot(3,1,3)
% hold on
% L5 = plot(t1,theta5);
% legend([L1 L2 L3 L4 L5],'ODE15s','ODE23s','ODE23','ODE45','ODE113')
% title('Thera Component (filtered results)');
% xlabel('Time in Seconds');
% ylabel('meters');
% hold off