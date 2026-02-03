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
Ft = 1000;
Wh = 1.34*6.28;
Wv = 1.34*2*6.28*0;
Wt = 16*6.281;
inc = 0.01;

 SolverOptions = odeset('RelTol',1e-12,'AbsTol',1e-12);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(2)*0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
 Y = y(:,3);
 Y_dot = y(:,4);
 theta = y(:,5);
 theta_dot = y(:,6);
 X = y(:,1);
 X_dot = y(:,2);
 

 [x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);






  ax = X-0.5*L*cos(theta);
 ay = Y-0.5*L*sin(theta);
 stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
 bx = X+0.5*L*cos(theta);
 by = Y+0.5*L*sin(theta);
 stretch_b = sqrt((bx-0.5*L).^2+(by).^2)-r; 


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

  
 a1 = 1;
 a2 = 1500;
 b1 = 1;
 b2 = 1500;

    Y = Y(a1:a2);
 X = X(a1:a2);
 theta = theta(a1:a2);
 t1 = t(a1:a2);

  x_dotdot = x_dotdot(b1:b2);
 y_dotdot = y_dotdot(b1:b2);
 theta_dotdot = theta_dotdot(b1:b2);
 t2 = t(b1:b2);

 MaxaccX = max(x_dotdot)
 MinaccX = min(x_dotdot)
 MaxaccY = max(y_dotdot)
 MinaccY = min(y_dotdot)
 Maxacct = max(theta_dotdot)
 Minacct = min(theta_dotdot)

  MaxdispX = max(X)
 MindispX = min(X)
 MaxdispY = max(Y)
 MindispY = min(Y)
 Maxdispt = max(theta)
 Mindispt = min(theta)

 Y_dummy = max(abs(Y));
 Y_N = Y./Y_dummy;
 X_dummy = max(abs(X));
 X_N = X./X_dummy;
 theta_dummy = max(abs(theta));
 Theta_N = theta./theta_dummy;



 X_dummy = max(x_dotdot);
 X_dotdot_dummy = x_dotdot./X_dummy;
 Y_dummy = max(y_dotdot);
 Y_dotdot_dummy = y_dotdot./Y_dummy;
 theta_dummy = min(theta_dotdot);
 theta_dotdot_dummy = theta_dotdot./theta_dummy;

 figure(5435)
 hold on
 L4 = plot(t1,X_N);
 L5 = plot(t1,Y_N+2);
 L6 = plot(t1,Theta_N+4);
  legend([L4 L5 L6],'X Coordinate','Y Coordinate','Theta Coordinate');
   xlabel('Time in Seconds');
 ylabel('m and rad');
 title('Normalised Displacement of Each Coordinate')
 hold off


  figure(543575)
 hold on
 L4 = plot(t2,X_dotdot_dummy);
 L5 = plot(t2,Y_dotdot_dummy+2);
 L6 = plot(t2,theta_dotdot_dummy+4);
  legend([L4 L5 L6],'X Coordinate','Y Coordinate','Theta Coordinate');
   xlabel('Time in Seconds');
 ylabel('m/s^2 and rad/s^2');
 title('Normalised Acceleration Results of Each Coordinate')
 hold off

  figure(54356)
 hold on
 L1 = plot(t2,x_dotdot);
 L2 = plot(t2,y_dotdot);
 L3 = plot(t2,theta_dotdot);
 
  legend([L1 L2 L3],'X Coordinate','Y Coordinate','Theta Coordinate');
   xlabel('Time in Seconds');
 ylabel('m/s^2 and rad/s^2');
 title('Acceleration')
 hold off


