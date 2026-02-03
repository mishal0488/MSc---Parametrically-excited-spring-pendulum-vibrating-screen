clc;
clear;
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
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:10],[0.16*0 0 0.3 0 deg2rad(4) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 

[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);

% figure(1)
% plot(t,y_dotdot);


data0 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Theta\10.CSV");
ax0 = data0(:,1)*9.81;
ay0 = data0(:,2)*9.81;
az0 = data0(:,3)*9.81;
gx0  = data0(:,4);
gy0 = data0(:,5);
gz0 = data0(:,6);
t0 = data0(:,7);

data1 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Theta\11.CSV");
ax1 = data1(:,1)*9.81;
ay1 = data1(:,2)*9.81;
az1 = data1(:,3)*9.81;
gx1  = data1(:,4);
gy1 = data1(:,5);
gz1 = data1(:,6);
t1 = data1(:,7);

data2 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Theta\12.CSV");
ax2 = data2(:,1)*9.81;
ay2 = data2(:,2)*9.81;
az2 = data2(:,3)*9.81;
gx2  = data2(:,4);
gy2 = data2(:,5);
gz2 = data2(:,6);
t2 = data2(:,7);

data3 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Theta\13.CSV");
ax3 = data3(:,1)*9.81;
ay3 = data3(:,2)*9.81;
az3 = data3(:,3)*9.81;
gx3  = data3(:,4);
gy3 = data3(:,5);
gz3 = data3(:,6);
t3 = data3(:,7);

data4 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Theta\14.CSV");
ax4 = data4(:,1)*9.81;
ay4 = data4(:,2)*9.81;
az4 = data4(:,3)*9.81;
gx4  = data4(:,4);
gy4 = data4(:,5);
gz4 = data4(:,6);
t4 = data4(:,7);


%az4 = ButterF(1/1200,4,az4);
%[t3 ax3 ay3 az3] = cut(t3,ax3,ay3,az3,0.75,2);
%l = size(t3)
%l = l(1,2);
%t3 = linspace(0,2,l);
figure(1);
hold on
for i = 1:5
     [t,y] = ode45(@Statespace3dof2excited,[0:inc:2],[0 0 0.3 0 deg2rad(4) 0],SolverOptions,r,L,k,m,(m+k)*i/1000,(m+k)*i/1000,(m+k)*i/1000,Fh,Fv,Ft,Wh,Wv,Wt); 
     [x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(r^2)*i/1000,(m+k)*i/1000,(r^2)*i/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);
     subplot(5,1,i)
     hold on
     xlim([0 2]);
%        M = max(abs(y(:,6)))
%        y(:,6) = y(:,6)./M;
%        
%        M = max(abs(gx1));
%        gx1 = gx1./M;
     %y_dotdot = ButterF(inc,4,y_dotdot);
     %plot(t,y_dotdot);
     plot(t1,az1)
     xlabel("Time in seconds");
     ylabel("Deg/s");
     %title("Damping Ratio",i/1000);
end
[P1 F1 P2 F2 P3 F3] = PSD(1200,ax1,ay1,az1);

[t,y] = ode45(@Statespace3dof2excited,[0:inc:2],[0.16*0 0 0.3 0 deg2rad(4) 0],SolverOptions,r,L,k,m,(m+k)*1/1000,(m+k)*1/1000,(m+k)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt); 
[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(m+k)*1/1000,(m+k)*1/1000,(m+k)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);
[P11 F11 P22 F22 P33 F33] = PSD(1/inc,theta_dotdot,theta_dotdot,y(:,6));
%[F11,P11] = FastFt(inc,t,theta_dotdot);
 M = max(P11);
 P11 = P11./M;
figure(2)
hold on
%plot(F3,P3);
plot(F11,P11);
% title('Welch Power Spectral Density Estimate (Theta Coordinate)')
% xlabel('Frequency in Hz');
% ylabel('Power/Frequency');
title('FFT (Theta Coordinate)')
xlabel('Frequency in Hz');
ylabel('deg/s^2');
figure(2);
hold on
[P1 F1 P2 F2 P3 F3] = PSD(1200,ax1,ay1,az1);
    [F3,P3] = FastFt(1/0.001,t,y_dotdot);
for i = 1:5
     [t,y] = ode45(@Statespace3dof2excited,[0:inc:3],[0. 0 0.410 0 deg2rad(2)*0 0],SolverOptions,r,L,k,m,c1,(m+k)*i/1000,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
     [x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);
     %[PP1 FF1 PP2 FF2 PP3 FF3] = PSD(1200,x_dotdot,y_dotdot,theta_dotdot);
     [freq,amp] = FastFt(1/0.001,t,y_dotdot);
     subplot(5,1,i)
     hold on
     %xlim([0 1.5]);
     plot(freq,amp);
     plot(F3,P3)
end

[t1,y1] = ode45(@Statespace3dof2excited,[0:inc:1],[0 0 0.3 0 deg2rad(3.8) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[x_dotdot1,y_dotdot1,theta_dotdot1,Fx,Fy,AA,BB] = ACC(y1,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t1);

[t2,y2] = ode45(@Statespace3dof2excited,[0:inc:1],[0 0 0.3 0 deg2rad(4) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[x_dotdot2,y_dotdot2,theta_dotdot2,Fx,Fy,AA,BB] = ACC(y2,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t2);

[t3,y3] = ode45(@Statespace3dof2excited,[0:inc:1],[0 0 0.3 0 deg2rad(3.87) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[x_dotdot3,y_dotdot3,theta_dotdot3,Fx,Fy,AA,BB] = ACC(y3,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t3);

[t4,y4] = ode45(@Statespace3dof2excited,[0:inc:1],[0 0 0.3 0 deg2rad(3.7) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[x_dotdot4,y_dotdot4,theta_dotdot4,Fx,Fy,AA,BB] = ACC(y4,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t4);

[t5,y5] = ode45(@Statespace3dof2excited,[0:inc:1],[0 0 0.3 0 deg2rad(4.1) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[x_dotdot5,y_dotdot5,theta_dotdot5,Fx,Fy,AA,BB] = ACC(y5,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t5);

figure(1000)
subplot(3,1,1)
hold on
title("Theta Coordinate Acceleration Results");
xlabel("Time in seconds");
ylabel("rad/s^2");
L1 = plot(t1,theta_dotdot1);
subplot(3,1,1)
hold on
L2 = plot(t2,theta_dotdot2);
subplot(3,1,1)
hold on
L3 = plot(t3,theta_dotdot3);
subplot(3,1,1)
hold on
L4 = plot(t4,theta_dotdot4);
subplot(3,1,1)
hold on
L5 = plot(t5,theta_dotdot5);


subplot(3,1,2)
hold on
title("Y Coordinate Acceleration Results");
xlabel("Time in seconds");
ylabel("m/s^2");
L1 = plot(t1,y_dotdot1);
subplot(3,1,2)
hold on
L2 = plot(t2,y_dotdot2);
subplot(3,1,2)
hold on
L3 = plot(t3,y_dotdot3);
subplot(3,1,2)
hold on
L4 = plot(t4,y_dotdot4);
subplot(3,1,2)
hold on
L5 = plot(t5,y_dotdot5);

subplot(3,1,3);
hold on
title("X Coordinate Acceleration Results");
xlabel("Time in seconds");
ylabel("m/s^2");
L1 = plot(t1,x_dotdot1);
subplot(3,1,3);
hold on
L2 = plot(t2,x_dotdot2);
subplot(3,1,3);
hold on
L3 = plot(t3,x_dotdot3);
subplot(3,1,3);
hold on
L4 = plot(t4,x_dotdot4);
subplot(3,1,3);
hold on
L5 = plot(t5,x_dotdot5);

[t,y] = ode45(@Statespace3dof2excited,[0:inc:1],[0 0 0.3 0 deg2rad(4) 0],SolverOptions,r,L,k,m,(r^2)*1/1000,(m+k)*1/1000,(r^2)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt);
[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(r^2)*1/1000,(m+k)*1/1000,(r^2)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);
M = max(abs(y(:,6)));
A = y(:,6)./M+4;

M = max(abs(y_dotdot));
B = y_dotdot./M;

M = max(abs(x_dotdot));
C = x_dotdot./M+2;

figure(999);
hold on;
L1 = plot(t,B);
L2 = plot(t,C);
L3 = plot(t,A);

