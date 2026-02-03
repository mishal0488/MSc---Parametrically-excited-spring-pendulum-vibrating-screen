clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m =3755;
c1 = (r^2)*0.01;
c2 = (m+k)*0.01;
c3 = (r^2)*0.01;
Fv = 1000*0;
Fh = 1000*0;
Ft = 1000
Wh = 1.34*6.28;
Wv = 1.34*2*6.28;
Wt = 1.34*6.28;
inc = 0.001;

 SolverOptions = odeset('RelTol',1e-12,'AbsTol',1e-12);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 r 0 deg2rad(2)*0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
 Y = y(:,3);
 Y_dot = y(:,4);
 theta = y(:,5);
 theta_dot = y(:,6);
 X = y(:,1);
 X_dot = y(:,2);
 
 %filtering data
%  theta = ButterF(inc,6,theta);
%  X = ButterF(inc,6,X);
%  Y = ButterF(inc,6,Y);
%  %Y = Y+r;
%  X_dot = ButterF(inc,6,X_dot);
%  Y_dot = ButterF(inc,6,Y_dot);
%  theta_dot = ButterF(inc,6,theta_dot);
  [x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);

 figure(35)
 plot(X,Y)
 title('Motion Plot at the Centre of the Rigid Bar');
 xlabel('m');
 ylabel('m')
 
 figure(4001)
 hold on
  L1 = plot(t,theta);
 L2 = plot(t,theta_dotdot);
 L3 = plot(t,X);
 L4 = plot(t,x_dotdot);
 L5 = plot(t,Y);
 L6 = plot(t,y_dotdot);
 legend([L1 L2 L3 L4 L5 L6],'theta','theta_dotdot','X','X_dotdot','Y','Y_dotdot');
 hold off
 figure(4002);
 hold on
 L4 = plot(t,x_dotdot);
 L6 = plot(t,y_dotdot,'y');
 L3 = plot(t,theta_dotdot);
 legend([L4 L6 L3],'X Coordinate','Y Coordinate','Theta Coordinate');
 xlabel('Time in Seconds');
 ylabel('m/s^2 and rad/s^2');
 title('Acceleration Results');
 hold off
 %alpha and beta and stretched length of spring
 ax = X-0.5*L*cos(theta);
 ay = Y-0.5*L*sin(theta);
 stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
 bx = X+0.5*L*cos(theta);
 by = Y+0.5*L*sin(theta);
 stretch_b = sqrt((bx-0.5*L).^2+(by).^2)-r; 
[P1,freq1]=pwelch(stretch_a,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(stretch_b,hamming(1000),[],[],1/inc);
[freq,amp] = FastFt(inc,t,stretch_a);

 hold on
 figure(1000)
hold on
% subplot(2,1,1)
hold on
L1 = plot(t,stretch_a);
% subplot(2,1,1)
hold on
L2 = plot(t,stretch_b);
title('Time Vs Stretch in Springs');
xlabel('Time in Seconds');
ylabel('m');
legend([L1 L2],'Spring A','Spring B');
% subplot(2,1,2)
% hold on
% plot(freq,amp);
% xlabel('Hz');
% ylabel('m');
% title('FFT (Stretch in Sping)');
hold off
 figure(1002);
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

 %Alpha, Beta and length
 ax = X-0.5*L*cos(theta);
 ay = Y-0.5*L*sin(theta);
 bx = X+0.5*L*cos(theta);
 by = Y+0.5*L*sin(theta);
 for i = 1:size(ax)
     A = [-0.5*L;0]-[ax(i);ay(i)];
     U = [-0.5*L;0]-[15;0];
     A_dot = dot(A,U);
     R = sqrt(dot(A,A))*sqrt(dot(U,U));
     alpha(i) = (acos(A_dot/R))-pi/2;
     
     B = [0.5*L;0]-[bx(i);by(i)];
     U = [0.5*L;0]-[15;0];
     B_dot = dot(B,U);
     R = sqrt(dot(B,B))*sqrt(dot(U,U));
     beta(i) = (acos(B_dot/R))-pi/2;
     Length(i) = sqrt((ax(i)-bx(i))^2+(ay(i)-by(i))^2);


    Fay(i) = k/2*stretch_a(i)*sin(alpha(i))/1000;
    Fax(i) = k/2*stretch_a(i)*cos(alpha(i))/1000;
    Fby(i) = k/2*stretch_b(i)*sin(beta(i))/1000;
    Fbx(i) = k/2*stretch_b(i)*cos(beta(i))/1000;
 end

 figure(666)
 hold on
%  L1 = plot(t,Fax);
%  L2 = plot(t,Fay);
%  L3 = plot(t,Fbx);
%  L4 = plot(t,Fby);
%  legend([L1 L2 L3 L4],'Fax','Fay','Fbx','Fby')
subplot(2,1,1)
hold on
plot(t,Fax)
subplot(2,1,1)
plot(t,Fbx)
xlabel('Time in seconds');
ylabel('Dynamic Load (kN)');
title('Horizontal Dynamic Loads')
subplot(2,1,2)
hold on
plot(t,Fay)
subplot(2,1,2)
plot(t,Fby)
xlabel('Time in seconds');
ylabel('Dynamic Load (kN)');
title('Vertical Dynamic Loads')

hold off
 figure(101)
 plot(t,Length);
 title('distance between a and b');
 figure(2000)
 hold on
  figure(1)
 hold on
%  L1 = plot(t,theta);
%  L2 = plot(t,theta_dot);
%  L3 = plot(t,X);
%  L4 = plot(t,X_dot);
%  L5 = plot(t,Y);
%  L6 = plot(t,Y_dot);
%  legend([L1 L2 L3 L4 L5 L6],'theta','theta_dot','X','X_dot','Y','Y_dot');
   subplot(4,1,1);
   plot(t,X);
    title('Displacement X');
   xlabel('time in seconds');
   ylabel('m');
   subplot(4,1,2);
   plot(t,x_dotdot);
   title('Acceleration X');
   xlabel('time in seconds');
   ylabel('m/s^2');
   subplot(4,1,3);
   plot(t,Y);
   title('Dispalcement Y');
   xlabel('time in seconds');
   ylabel('m');
   subplot(4,1,4);
   plot(t,y_dotdot);
   title('Acceleration Y');
   xlabel('time in seconds');
   ylabel('m/s^2');
   figure(454);
   hold on
   subplot(2,1,1)
   plot(t,theta);
   title('Angular Displacement of Rigid Bar');
   xlabel('time in seconds');
   ylabel('rad');
   subplot(2,1,2);
   plot(t,theta_dotdot);
   title('Angular Acceleration of Rigid Bar');
   xlabel('Time in Seconds');
   ylabel('rad/s^2');  
   hold off

 
[P1,freq1]=pwelch(Y,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(stretch_a,hamming(1000),[],[],1/inc);
[P3,freq3]=pwelch(stretch_b,hamming(1000),[],[],1/inc);
 figure(1001)
 hold on
 subplot(3,1,1)
 plot(freq1,P1);
 title('Y')
 subplot(3,1,2)
 plot(freq2,P2)
 title('Stretch A');
 subplot(3,1,3)
 plot(freq3,P3)
 title('stretch B');
 
 %frequency domain
[P1,freq1]=pwelch(theta_dotdot,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(x_dotdot,hamming(1000),[],[],1/inc);
[P3,freq3]=pwelch(y_dotdot,hamming(1000),[],[],1/inc);

%[freq1,P1] = FastFt(inc,t,theta_dotdot);
%[freq2,P2] = FastFt(inc,t,x_dotdot);
%[freq3,P3] = FastFt(inc,t,y_dotdot);
figure(100)
hold on
subplot(3,1,1)
plot(freq1,P1);
xlim([0 5]);
title('Welch Power Spectral Density Estimate (Theta Component)')
xlabel('Frequency in Hz');
 ylabel('Power/Frequency');
subplot(3,1,2)
plot(freq2,P2);
xlim([0 5]);
title('Welch Power Spectral Density Estimate (X Component)')
xlabel('Frequency in Hz');
 ylabel('Power/Frequency');
subplot(3,1,3);
plot(freq3,P3);
xlim([0 5]);
title('Y dot');
title('Welch Power Spectral Density Estimate (Y Component)')
xlabel('Frequency in Hz');
 ylabel('Power/Frequency');
 


 figure(4564342)
 plot(freq1,P1);
 title('Welch Power Spectral Density Estimate (Theta Component)')
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');

  figure(45643422)
 plot(freq2,P2);
 title('Welch Power Spectral Density Estimate (X Component)')
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');

  figure(456434223)
 plot(freq3,P3);
 title('Welch Power Spectral Density Estimate (Y Component)')
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');


 figure(456434223)
 plot(freq3,P3);
 title('Welch Power Spectral Density Estimate (Y Component)')
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');


 P1 = P1./max(P1);
 P2 = P2./max(P2);
 P3 = P3./max(P3);
  figure(12333)
 hold on
 L1 = plot(freq1,P1);
 L2 = plot(freq2,P2);
 L3 = plot(freq3,P3);
 title('Welch Power Spectral Density Estimate')
 legend([L1 L2 L3],'Theta','X','Y');  
hold off


[P1,freq1]=pwelch(alpha,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(beta,hamming(1000),[],[],1/inc);
 hold off
 figure(2)
 subplot(2,1,1)
 plot(freq1,P1);
 title('Welch Power Spectral Density Estimate (Alpha)')
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');
 subplot(2,1,2);
 plot(freq2,P2);
  title('Welch Power Spectral Density Estimate (Beta)')
 xlabel('Frequency in Hz');
 ylabel('Power/Frequency');

 
% [A B] = ResultantACC(theta_dotdot,x_dotdot,y_dotdot,L,theta);
% 
% [P1,freq1]=pwelch(stretch_a,hamming(1000),[],[],1/inc);
% [P2,freq2]=pwelch(stretch_b,hamming(1000),[],[],1/inc);
% %[freq,a] = FastFt(inc,t,stretch_a);
% figure(567)
% subplot(2,1,1)
% L1 = plot(freq1,P1);
% hold on
% L2 = plot(freq2,P2);
%  title('Welch Power Spectral Density Estimate (Stretch in Spring)')
% xlabel('Frequency (Hz)');
% ylabel('Power/Frequency');
% legend([L1 L2],'Spring A','Spring B')
% hold on
% subplot(2,1,2)
% L1 = plot(t,A')
% subplot(2,1,2)
% hold on
% L2 = plot(t,B');
% title('Angular Displacement of Each Spring');
% xlabel('Time in Seconds');
% ylabel('Rad');
% legend([L1 L2],'Alpha','Beta')


%detrend testing
% T1 = detrend(theta);
% T2 = detrend(theta,4);
% T3 = detrend(theta,8);
% T4 = detrend(theta,12);
% figure(4324324)
% hold on
% plot(t,T1);
% plot(t,T2);
% plot(t,T3);
% plot(t,T4);
% plot([0 30],[0 0])

% X1 = ButterF(inc,6,X);
% Y1 = ButterF(inc,6,Y);
% Y1 = Y1+r;
% theta1 = ButterF(inc,6,theta);
% figure(54332)
% subplot(3,1,1);
% hold on
% L1 = plot(t,X);
% L2 = plot(t,X1);
% legend([L1 L2],'Original','Filtered');
% xlabel('Time in Seconds');
% ylabel('m');
% title('X Component');
% subplot(3,1,2);
% hold on
% L1 = plot(t,Y);
% L2 = plot(t,Y1);
% legend([L1 L2],'Original','Filtered')
% xlabel('Time in Seconds');
% ylabel('m');
% title('Y Component');
% subplot(3,1,3);
% hold on
% L1 = plot(t,theta);
% L2 = plot(t,theta1);
% legend([L1 L2],'Original','Filtered');
% xlabel('Time in Seconds');
% ylabel('rad');
% title('Theta Component');

% figure(666)
% hold on
% for i = 1:4
%     c1 = (r^2)*i/100;
%     c2 = (m+k)*i/100;
%     c3 = (r^2)*i/100;
%     [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
%      Y = y(:,3);
%  Y_dot = y(:,4);
%  theta = y(:,5);
%  theta_dot = y(:,6);
%  X = y(:,1);
%  X_dot = y(:,2);
%   ax = X-0.5*L*cos(theta);
%  ay = Y-0.5*L*sin(theta);
%  stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
%  bx = X+0.5*L*cos(theta);
%  by = Y+0.5*L*sin(theta);
% %     subplot(2,2,i)
% %     %plot(y(:,1),y(:,3))
% %     plot(ax,ay)
% %     title("Damping Ratio: ",i/100)
% %     xlabel("m");
% %     ylabel("m");
% end

figure(3200)
hold on
%     c1 = (r^2)*1/100;
%     c2 = (m+k)*1/100;
%     c3 = (r^2)*1/100;
%     [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
%     X = y(:,1);
%     Y = y(:,3);
%     theta = y(:,5); 
%     ax = X-0.5*L*cos(theta);
%     ay = Y-0.5*L*sin(theta);
%     L1 = plot(y(:,1),y(:,3))%plot(ax,ay);
% 
%         c1 = (r^2)*2/100;
%     c2 = (m+k)*2/100;
%     c3 = (r^2)*2/100;
%     [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
%     X = y(:,1);
%     Y = y(:,3);
%     theta = y(:,5); 
%     ax = X-0.5*L*cos(theta);
%     ay = Y-0.5*L*sin(theta);
%     L2 = plot(y(:,1),y(:,3))%plot(ax,ay);
% 
%             c1 = (r^2)*3/100;
%     c2 = (m+k)*3/100;
%     c3 = (r^2)*3/100;
%     [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
%     X = y(:,1);
%     Y = y(:,3);
%     theta = y(:,5); 
%     ax = X-0.5*L*cos(theta);
%     ay = Y-0.5*L*sin(theta);
%     L3 = plot(y(:,1),y(:,3))%plot(ax,ay);
% 
%             c1 = (r^2)*4/100;
%     c2 = (m+k)*4/100;
%     c3 = (r^2)*4/100;
%     [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
%     X = y(:,1);
%     Y = y(:,3);
%     theta = y(:,5); 
%     ax = X-0.5*L*cos(theta);
%     ay = Y-0.5*L*sin(theta);
%     L4 = plot(y(:,1),y(:,3))%plot(ax,ay);
%     title("Motion Plot at the Center of the Rigid Bar with Damping")
%     xlabel("m");
%     ylabel("m");
%     legend([L1 L2 L3 L4],'0.01','0.02','0.03','0.04')

% 
% [x_dotdot1,y_dotdot1,theta_dotdot1] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);
% figure(10)
% hold on
% subplot(3,1,1)
% plot(t,x_dotdot1);
% subplot(3,1,2)
% plot(t,y_dotdot1);
% subplot(3,1,3);
% plot(t,theta_dotdot1);
% 
% figure(11)
% hold on
% subplot(3,1,1)
% plot(t,x_dotdot);
% subplot(3,1,2)
% plot(t,y_dotdot);
% subplot(3,1,3);
% plot(t,theta_dotdot);

%normalise results

%  Y = y(:,3);
%  Y_dot = y(:,4);
%  theta = y(:,5);
%  theta_dot = y(:,6);
%  X = y(:,1);
%  X_dot = y(:,2);
 %[x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);

%  Y = Y(1:1000);
%  X = X(1:1000);
%  theta = theta(1:1000);
%  t1 = t(1:1000);

 Y_dummy = max(abs(Y));
 Y_N = Y./Y_dummy;
 X_dummy = max(abs(X));
 X_N = X./X_dummy;
 theta_dummy = max(abs(theta));
 Theta_N = theta./theta_dummy;

 x_dotdot = x_dotdot(1000:1200);
 y_dotdot = y_dotdot(1000:1200);
 theta_dotdot = theta_dotdot(1000:1200);
 t1 = t(1000:1200);

 X_dummy = max(x_dotdot);
 X_dotdot_dummy = x_dotdot./X_dummy;
 Y_dummy = max(y_dotdot);
 Y_dotdot_dummy = y_dotdot./Y_dummy;
 theta_dummy = min(theta_dotdot);
 theta_dotdot_dummy = theta_dotdot./theta_dummy;

 figure(5435)
 hold on
 L4 = plot(t,X_N);
 L5 = plot(t,Y_N+2);
 L6 = plot(t,Theta_N+4);
 %xline(7.28);
 %xline(9.74);
 %xline(14.1);
 %xline(20.52);
%  xline(22.92);
%  xline(26.06);
  legend([L4 L5 L6],'X Coordinate','Y Coordinate','Theta Coordinate');
   xlabel('Time in Seconds');
 ylabel('m and rad');
 title('Normalised Displacement of Each Coordinate')
 hold off

% X_dotdot_dummy = X_dotdot_dummy(1000:1500);
% Y_dotdot_dummy = Y_dotdot_dummy(1000:1500);
% theta_dotdot_dummy = theta_dotdot_dummy(1000:1500);
% t1 = t(1000:1500);
  figure(543575)
 hold on
 L4 = plot(t1,X_dotdot_dummy);
 L5 = plot(t1,Y_dotdot_dummy+2);
 L6 = plot(t1,theta_dotdot_dummy+4);
  legend([L4 L5 L6],'X Coordinate','Y Coordinate','Theta Coordinate');
   xlabel('Time in Seconds');
 ylabel('m/s^2 and rad/s^2');
 title('Normalised Acceleration Results of Each Coordinate')
 hold off

  figure(54356)
 hold on
 L1 = plot(t1,X_dotdot_dummy);
 L2 = plot(t1,Y_dotdot_dummy);
 L3 = plot(t1,theta_dotdot_dummy);
 
  legend([L1 L2 L3],'X Coordinate','Y Coordinate','Theta Coordinate');
   xlabel('Time in Seconds');
 ylabel('m/s^2 and rad/s^2');
 title('Acceleration')
 hold off

 
