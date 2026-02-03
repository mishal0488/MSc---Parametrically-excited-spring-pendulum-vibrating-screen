clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (r^2)*0.01;
c2 = (m+k)*0.01;
c3 = (r^2)*0.01;
Fv = 1000*0; 
Fh = 1000*0;
Ft = 100000;
Wh = 1.34*6.28*0;
Wv = 1.34*2*6.28*0;
Wt = 1.34*6.281;

Wtt = 16*6.28*0;
Ftt = 100*0;
inc = 0.01;
 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 [t1,y1] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(2)*0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
  [t2,y2] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 0.138 0 deg2rad(2)*0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt*2); 

  [x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y1,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t1);
  [x_dotdot2,y_dotdot2,theta_dotdot2,Fx,Fy,AA,BB] = ACC(y2,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt*2,t2);

figure(1)
subplot(3,1,1)
hold on
L1 = plot(t1,x_dotdot);
subplot(3,1,1);
hold on
L2 = plot(t2,x_dotdot2);
title('X Coordinate Acceleration');
xlabel('Time in Seconds');
ylabel('m/s^2');
legend([L1 L2],'1.34Hz','2.68Hz')

subplot(3,1,2)
hold on
L1 = plot(t1,y_dotdot);
subplot(3,1,2);
hold on 
L2 = plot(t1,y_dotdot2);
title('Y Coordinate Acceleration');
xlabel('Time in Seconds');
ylabel('m/s^2');
legend([L1 L2],'1.34Hz','2.68Hz')

subplot(3,1,3);
L1 = plot(t1,theta_dotdot);
subplot(3,1,3);
hold on
L2 = plot(t2,theta_dotdot2);
title('Theta Coordinate Acceleration');
xlabel('Time in Seconds');
ylabel('rad/s^2');
legend([L1 L2],'1.34Hz','2.68Hz')
hold off  


figure(2)
subplot(3,1,1)
hold on
L1 = plot(t1,y1(:,1));
subplot(3,1,1);
hold on
L2 = plot(t2,y2(:,1));
title('X Coordinate Displacment');
xlabel('Time in Seconds');
ylabel('m/s^2');
legend([L1 L2],'1.34Hz','2.68Hz')

subplot(3,1,2)
hold on
L1 = plot(t1,y1(:,3));
subplot(3,1,2);
hold on 
L2 = plot(t1,y2(:,3));
title('Y Coordinate Displacment');
xlabel('Time in Seconds');
ylabel('m/s^2');
legend([L1 L2],'1.34Hz','2.68Hz')

subplot(3,1,3);
L1 = plot(t1,y1(:,5));
subplot(3,1,3);
hold on
L2 = plot(t2,y2(:,5)) ;
title('Theta Coordinate Displacement');
xlabel('Time in Seconds');
ylabel('rad/s^2');
legend([L1 L2],'1.34Hz','2.68Hz')
hold off  