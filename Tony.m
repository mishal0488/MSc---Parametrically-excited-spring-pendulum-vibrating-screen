clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (r^2)*0.01*0;
c2 = (m+k)*0.01*0;
c3 = (r^2)*0.01*0;
Fv = 1000*0;
Fh = 1000*0;
Ft = 1000*0;
Wh = 1.34*6.28*0;
Wv = 1.34*2*6.28*0;
Wt = 1.34*6.281;

inc = 0.01;
SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
[t,y] = ode45(@Statespace3dof2excited,[0:inc:10],[0 0 0.138 0 deg2rad(2) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
Y = y(:,3);
Y_dot = y(:,4);
theta = y(:,5);
theta_dot = y(:,6);
X = y(:,1);
X_dot = y(:,2);

[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);

[freq1,P1] = FastFt(inc,t,theta_dotdot);
[freq2,P2] = FastFt(inc,t,x_dotdot);
[freq3,P3] = FastFt(inc,t,y_dotdot);

figure(1)
hold on
subplot(3,1,1)
plot(freq1,P1);
title('FFT (Theta Component)')
xlabel('Frequency in Hz');
ylabel('rad/s^2');
subplot(3,1,2)
plot(freq2,P2);
title('FFT (X Component)')
xlabel('Frequency in Hz');
ylabel('m/s^2');
subplot(3,1,3);
plot(freq3,P3);
title('Y dot');
title('FFT (Y Component)')
xlabel('Frequency in Hz');
ylabel('m/s^2');

[P1,freq1]=pwelch(theta,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(X,hamming(1000),[],[],1/inc);
[P3,freq3]=pwelch(Y,hamming(1000),[],[],1/inc);
figure(2)
hold on
subplot(3,1,1)
plot(freq1,P1);
title('FFT (Theta Component)')
xlabel('Frequency in Hz');
ylabel('rad/s^2');
subplot(3,1,2)
plot(freq2,P2);
title('FFT (X Component)')
xlabel('Frequency in Hz');
ylabel('m/s^2');
subplot(3,1,3);
plot(freq3,P3);
title('Y dot');
title('FFT (Y Component)')
xlabel('Frequency in Hz');
ylabel('m/s^2');