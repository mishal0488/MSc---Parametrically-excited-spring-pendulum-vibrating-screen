data0 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Pendulum\0.CSV");
ax0 = data0(:,1)*9.81;
ay0 = data0(:,2)*9.81;
az0 = data0(:,3)*9.81;
gx0  = data0(:,4);
gy0 = data0(:,5);
gz0 = data0(:,6);
t0 = data0(:,7);

data1 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Pendulum\1.CSV");
ax1 = data1(:,1)*9.81;
ay1 = data1(:,2)*9.81;
az1 = data1(:,3)*9.81;
gx1  = data1(:,4);
gy1 = data1(:,5);
gz1 = data1(:,6);
t1 = data1(:,7);

data2 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Pendulum\2.CSV");
ax2 = data2(:,1)*9.81;
ay2 = data2(:,2)*9.81;
az2 = data2(:,3)*9.81;
gx2  = data2(:,4);
gy2 = data2(:,5);
gz2 = data2(:,6);
t2 = data2(:,7);

data3 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Pendulum\3.CSV");
ax3 = data3(:,1)*9.81;
ay3 = data3(:,2)*9.81;
az3 = data3(:,3)*9.81;
gx3  = data3(:,4);
gy3 = data3(:,5);
gz3 = data3(:,6);
t3 = data3(:,7);

data4 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Pendulum\4.CSV");
ax4 = data4(:,1)*9.81;
ay4 = data4(:,2)*9.81;
az4 = data4(:,3)*9.81;
gx4  = data4(:,4);
gy4 = data4(:,5);
gz4 = data4(:,6);
t4 = data4(:,7);



Fc = 60/1200; %cut off frequency
[b1 a1] = butter(6,Fc,'low');

ay0 = filtfilt(b1,a1,ay0);
ay0 = detrend(ay0);

ay1 = filtfilt(b1,a1,ay1);
ay1 = detrend(ay1);

ay2 = filtfilt(b1,a1,ay2);
ay2 = detrend(ay2);

ay3 = filtfilt(b1,a1,ay3);
ay3 = detrend(ay3);

ay4 = filtfilt(b1,a1,ay4);
ay4 = detrend(ay4);

az0 = filtfilt(b1,a1,az0);
az0 = detrend(az0);

az1 = filtfilt(b1,a1,az1);
az1 = detrend(az1);

az2 = filtfilt(b1,a1,az2);
az2 = detrend(az2);

az3 = filtfilt(b1,a1,az3);
az3 = detrend(az3);

az4 = filtfilt(b1,a1,az4);
az4 = detrend(az4);

figure(1)
hold on
subplot(5,1,1);
hold on
plot(t0,az0);
title("Recording 1 (AZ)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,2);
hold on
plot(t1,az1);
title("Recording 2 (AZ)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,3);
hold on
plot(t2,az2);
title("Recording 3 (AZ)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,4);
hold on
plot(t3,az3);
title("Recording 4 (AZ)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,5);
hold on
plot(t4,az4);
title("Recording 5 (AZ)")
xlabel("Time in seconds");
ylabel("m/s^2");
hold off



figure(2)
hold on
subplot(5,1,1);
hold on
plot(t0,ay0);
title("Recording 1 (AY)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,2);
hold on
plot(t1,ay1);
title("Recording 2 (AY)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,3);
hold on
plot(t2,ay2);
title("Recording 3 (AY)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,4);
hold on
plot(t3,ay3);
title("Recording 4 (AY)")
xlabel("Time in seconds");
ylabel("m/s^2");
subplot(5,1,5);
hold on
plot(t4,ay4);
title("Recording 5 (AY)")
xlabel("Time in seconds");
ylabel("m/s^2");
hold off



Fc = 60/1200; %cut off frequency
[b1 a1] = butter(6,Fc,'low');

gx0 = filtfilt(b1,a1,ay0);
gx0 = detrend(gx0);

gx1 = filtfilt(b1,a1,ay1);
gx1 = detrend(gx1);

gx2 = filtfilt(b1,a1,ay2);
gx2 = detrend(gx2);

gx3 = filtfilt(b1,a1,ay3);
gx3 = detrend(gx3);

gx4 = filtfilt(b1,a1,ax4);
gx4 = detrend(gx4);

figure(40)
hold on
subplot(5,1,1);
hold on
plot(t0,gx0);
title("Recording 1 (RX)")
xlabel("Time in seconds");
ylabel("Deg/s");
subplot(5,1,2);
hold on
plot(t1,gx1);
title("Recording 2 (RX)")
xlabel("Time in seconds");
ylabel("Deg/s");
subplot(5,1,3);
hold on
plot(t2,gx2);
title("Recording 3 (RX)")
xlabel("Time in seconds");
ylabel("Deg/s");
subplot(5,1,4);
hold on
plot(t3,gx3);
title("Recording 4 (RX)")
xlabel("Time in seconds");
ylabel("Deg/s");
subplot(5,1,5);
hold on
plot(t4,gx4);
title("Recording 5 (RX)")
xlabel("Time in seconds");
ylabel("Deg/s");
hold off

figure(99)
hold on
L1 = plot(t0,ay0);
L2 = plot(t1,ay1);
L3 = plot(t2,ay2);
L4 = plot(t3,ay3);
L5 = plot(t4,ay4);
title('Rotatinal Velocity (RX)')
xlabel('Time in seconds');
ylabel('Deg/s');
legend([L1 L2 L3 L4 L5],'Recording 1','Recording 1','Recording 3','Recording 4','Recording 5');
% figure(3)
% hold on
% subplot(5,1,1);
% hold on
% L1 = plot(t0,ax0);
% L2 = plot(t0,ay0);
% title("Recording 1 (AZ)")
% xlabel("Time in seconds");
% ylabel("m/s^2");
% subplot(5,1,2);
% hold on
% L1 = plot(t1,ax1);
% L2 = plot(t1,ay1);
% title("Recording 2 (AZ)")
% xlabel("Time in seconds");
% ylabel("m/s^2");
% subplot(5,1,3);
% hold on
% L1 = plot(t2,ax2);
% L2 = plot(t2,ay2);
% title("Recording 3 (AZ)")
% xlabel("Time in seconds");
% ylabel("m/s^2");
% subplot(5,1,4);
% hold on
% plot(t3,ax3);
% plot(t3,ay3);
% title("Recording 4 (AZ)")
% xlabel("Time in seconds");
% ylabel("m/s^2");
% subplot(5,1,5);
% hold on
% plot(t4,ax4);
% plot(t4,ay4);
% title("Recording 5 (AZ)")
% xlabel("Time in seconds");
% ylabel("m/s^2");
% hold off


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

inc = 0.001;
 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
[t,y] = ode45(@Statespace3dof2excited,[0:inc:2],[0.16 0 0.3-0.044 0 deg2rad(4)*0 0],SolverOptions,r,L,k,m,(m+k)*1/1000,(m+k)*1/1000,(m+k)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt); 
[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(m+k)*1/1000,(m+k)*1/1000,(m+k)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);


[FA,PA] = FastFt(1/inc,t,x_dotdot);
figure(4)
hold on
%axis([0 5 0 0.04])
%[P1 F1 P2 F2 P3 F3] = PSD(1200,ax0,ay0,az0);
[F2,P2] = FastFt(1/1200,t0,gx0);
L1 = plot(F2,P2);
%[P1 F1 P2 F2 P3 F3] = PSD(1200,ax1,ay1,az1);
[F2,P2] = FastFt(1/1200,t1,gx1);
L2 = plot(F2,P2);

%[P1 F1 P2 F2 P3 F3] = PSD(1200,ax2,ay2,az2);
[F2,P2] = FastFt(1/1200,t2,gx2);
L3 = plot(F2,P2);

%[P1 F1 P2 F2 P3 F3] = PSD(1200,ax3,ay3,az3);
[F2,P2] = FastFt(1/1200,t3,gx3);
L4 = plot(F2,P2);

%[P1 F1 P2 F2 P3 F3] = PSD(1200,ax4,ay4,az4);
[F2,P2] = FastFt(1/1200,t4,gx4);
L5 = plot(F2,P2);

L6 = plot(FA,PA);
title('Welch Power Spectral Density Estimate (AY)')
xlabel('Frequency in Hz');
ylabel('Power/Frequency');
% title('FFT (AZ)')
% xlabel('Frequency in Hz');
% ylabel('m/s^2');
 legend([L1 L2 L3 L4 L5 L6],'Recording 1','Recording 1','Recording 3','Recording 4','Recording 5','Numerical Simulation');

Fc = 60/1200; %cut off frequency
[b1 a1] = butter(6,Fc,'low');
E1 = filtfilt(b1,a1,az0);
E1 = detrend(E1);
M = max(abs(E1));
E1 = E1./M;

X1 = filtfilt(b1,a1,ay0);
X1 = detrend(X1);
M = max(abs(X1));
X1 = X1./M;

G1 = filtfilt(b1,a1,gx0);
G1 = detrend(G1);
M = max(abs(G1));
G1 = G1./M;

E2 = filtfilt(b1,a1,az1);
E2 = detrend(E2);
M = max(abs(E2));
E2 = E2./M;

X2 = filtfilt(b1,a1,ay1);
X2 = detrend(X2);
M = max(abs(X2));
X2 = X2./M;

G2 = filtfilt(b1,a1,gx1);
G2 = detrend(G2);
M = max(abs(G2));
G2 = G2./M;

E3 = filtfilt(b1,a1,az2);
E3 = detrend(E3);
M = max(abs(E3));
E3 = E3./M;

X3 = filtfilt(b1,a1,ay2);
X3 = detrend(X3);
M = max(abs(X3));
X3 = X3./M;

G3 = filtfilt(b1,a1,gx2);
G3 = detrend(G3);
M = max(abs(G3));
G3 = G3./M;

E4 = filtfilt(b1,a1,az3);
E4 = detrend(E4);
M = max(abs(E4));
E4 = E4./M;

X4 = filtfilt(b1,a1,ay3);
X4 = detrend(X4);
M = max(abs(X4));
X4 = X4./M;

G4 = filtfilt(b1,a1,gx3);
G4 = detrend(G4);
M = max(abs(G4));
G4 = G4./M;

E5 = filtfilt(b1,a1,az4);
E5 = detrend(E5);
M = max(abs(E5));
E5 = E5./M;

X5 = filtfilt(b1,a1,ay4);
X5 = detrend(X5);
M = max(abs(X5));
X5 = X5./M;

G5 = filtfilt(b1,a1,gx4);
G5 = detrend(G5);
M = max(abs(G5));
G5 = G5./M;





figure(5)
hold on
%[F3,P3] = FastFt(1/1200,t0,az0);
%[t0 ax0 ay0 gx0] = cut(t0,ax0,ay0,gx0,0,2);
[P1 F1 P2 F2 P3 F3] = PSD(1200,E1,X1,G1);
M = max(P3);
P3 = P3./M;
L1 = plot(F3,P3);
%[F3,P3] = FastFt(1/1200,t1,az1);
%[t1 ax1 ay1 gx1] = cut(t1,ax1,ay1,gx1,0,2);
[P1 F1 P2 F2 P3 F3] = PSD(1200,E2,X2,G2);
M = max(P3);
P3 = P3./M;
L2 = plot(F3,P3);

%[F3,P3] = FastFt(1/1200,t2,az2);
%[t2 ax2 ay2 gx2] = cut(t2,ax2,ay2,gx2,0,2);
[P1 F1 P2 F2 P3 F3] = PSD(1200,E3,X3,G3);
M = max(P3);
P3 = P3./M;
L3 = plot(F3,P3);

%[F3,P3] = FastFt(1/1200,t3,az3);
%[t3 ax3 ay3 gx3] = cut(t3,ax3,ay3,gx3,0,2);
[P1 F1 P2 F2 P3 F3] = PSD(1200,E4,X4,G4);
M = max(P3);
P3 = P3./M;
L4 = plot(F3,P3);
%[F3,P3] = FastFt(1/1200,t4,az4);
%[t4 ax4 ay4 gx4] = cut(t4,ax4,ay4,gx4,0,2);
[P1 F1 P2 F2 P3 F3] = PSD(1200,E5,X5,G5);
M = max(P3);
P3 = P3./M;
L5 = plot(F3,P3);

%[P1 F1 P2 F2 P3 F3] = PSD(1/inc,theta_dotdot,X5,G5);
[F1,P1] = FastFt(inc,t,theta_dotdot)
M = max(P1);
P1 = P1./M;
L6 = plot(F1,P1);

title('Welch Power Spectral Density Estimate (RX)')
xlabel('Frequency in Hz');
ylabel('Power/Frequency');
% title('FFT (AZ)')
% xlabel('Frequency in Hz');
% ylabel('m/s^2');
legend([L1 L2 L3 L4 L5 L6],'Recording 1','Recording 2','Recording 3','Recording 4','Recording 5','Numerical Simulation');


figure(6)
hold on
L1 = plot(F1,P1);
[F1,P1] = FastFt(inc,t,y_dotdot)
L2 = plot(F1,P1);
[F1,P1] = FastFt(inc,t,x_dotdot)
L2 = plot(F1,P1);

% figure(100)
% hold on
% for j = 4:6
% [dx0 dy0 dz0 ax_new0 ay_new0 az_new0] = ACDisp(t0,ax0,ay0,az0,1200,j);
% plot(t0,dz0)
% end 

[dx0 dy0 dz0 ax_new0 ay_new0 az_new0] = ACDisp(t0,ax0,ay0,az0,1200,6);
[dx1 dy1 dz1 ax_new1 ay_new1 az_new1] = ACDisp(t1,ax1,ay1,az1,1200,6);
[dx2 dy2 dz2 ax_new2 ay_new2 az_new2] = ACDisp(t2,ax2,ay2,az2,1200,6);
[dx3 dy3 dz3 ax_new3 ay_new3 az_new3] = ACDisp(t3,ax3,ay3,az3,1200,6);
[dx4 dy4 dz4 ax_new4 ay_new4 az_new4] = ACDisp(t4,ax4,ay4,az4,1200,6);

figure(100)
subplot(5,1,1)
hold on
plot(t0,dz0);
subplot(5,1,2);
hold on
plot(t1,dz1);
subplot(5,1,3);
hold on
plot(t2,dz2);
subplot(5,1,4);
hold on
plot(t3,dz3);
subplot(5,1,5);
hold on
plot(t4,dz4);

figure(55)
hold on
L1 = plot(t0,ax0);
L2 = plot(t0,ay0);
L3 = plot(t0,az0);
legend([L1 L2 L3],'x','y','z')



M = max(abs(az1));
A = az1./M;

M = max(abs(ay1));
B = ay1./M+2;

M = max(abs(gx1));
C = gx1./M+2;

T = t1;
figure(200)
hold on
L1 = plot(T,A);
L2 = plot(T,B);
L3 = plot(T,C);
legend([L1 L2 L3],'AZ','AY','RX');
title('Comparison of AZ, AY and RX (Recording 2)');
xlabel('Time in Seconds');
ylabel('m/s^2 or Deg/s');

