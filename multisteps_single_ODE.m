clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (m+k)*0.0;
c2 = (m+k)*0.0;
c3 = (m+k)*0.0;
Fv = 3000;
Fh = 3000;
Ft = 3000;
Wh = 1.34*6.28;
Wv = 2.66*6.28*0;
Wt = 2.66/2*6.28*0;
T = 30; 
step_size = 1;
inc = 0.01;
step_inc = T/step_size; %must always be a round number
steps_per_inc = step_size;
total_steps = T/inc;

 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 [t,y] = ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,4);

Y = y(:,3);
Y_dot = y(:,4);
theta = y(:,5);
theta_dot = y(:,6);
X = y(:,1);
X_dot = y(:,2);

theta = ButterF(inc,6,theta);
X = ButterF(inc,6,X);
Y = ButterF(inc,6,Y);
Y = Y+r;
X_dot = ButterF(inc,6,X_dot);
Y_dot = ButterF(inc,6,Y_dot);
theta_dot = ButterF(inc,6,theta_dot);
[x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);

figure(1)
hold on
subplot(4,1,1)
plot(t,X);
title('Displacement X')
xlabel('Time in seconds');
ylabel('m');
subplot(4,1,2)
plot(t,x_dotdot);
title('Acceleration X')
xlabel('Time in seconds');
ylabel('m/s^2');
subplot(4,1,3)
plot(t,Y)
title('Displacement Y')
xlabel('Time in seconds');
ylabel('m');
subplot(4,1,4)
plot(t,y_dotdot)
title('Acceleration Y')
xlabel('Time in seconds');
ylabel('m/s^2');
hold off

%alpha and beta and stretched length of spring
ax = X-0.5*L*cos(theta);
ay = Y-0.5*L*sin(theta);
stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
bx = X+0.5*L*cos(theta);
by = Y+0.5*L*sin(theta);
stretch_b = sqrt((bx-0.5*L).^2+(by).^2)-r;
figure(2);
hold on
subplot(1,2,1);
plot(ax,ay);
xlabel('m');
ylabel('m');
title('Motion Plot Spring A');
subplot(1,2,2);
plot(bx,by);
xlabel('m');
ylabel('m');
title('Motion Plot Spring B');

figure(3)
subplot(3,1,1)
plot(t,x_dotdot);
subplot(3,1,2)
plot(t,y_dotdot);
subplot(3,1,3);
plot(t,theta_dotdot);

[P1,freq1]=pwelch(X,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(Y,hamming(1000),[],[],1/inc);
figure(4)
hold on
L1 = plot(freq1,P1);
L2 = plot(freq2,P2);
legend([L1 L2],'X','Y');
hold off