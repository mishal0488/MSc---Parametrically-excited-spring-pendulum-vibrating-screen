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
Ft = 1000*0;
Wh = 1.34*6.28*0;
Wv = 1.34*2*6.28*0;
Wt = 1.34*6.281*0;

Wtt = 16*6.28*0;
Ftt = 100*0;
inc = 0.01;
 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 deg2rad(2) 0],SolverOptions,r,L,k,m,c1*0,c2*0,c3*0,Fh,Fv,Ft,Wh,Wv,Wt);
 [t1,y1] = ode45(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 deg2rad(2) 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 


[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,c1*0,c2*0,c3*0,Fh,Fv,Ft,Wh,Wv,Wt,t);
[x_dotdot1,y_dotdot1,theta_dotdot1,Fx,Fy,AA,BB] = ACC(y1,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t1);
 figure(1)
hold on
subplot(3,1,1)
hold on
L1 = plot(t,x_dotdot);
subplot(3,1,1);
L2 = plot(t1,x_dotdot1);
title('X Coordinate Acceleration');
xlabel('Time in Seconds');
ylabel('m/s^2');
xlim([0 12]);
legend([L1 L2],"Undamped","Damped");

subplot(3,1,2)
hold on
L1 = plot(t,y_dotdot);
subplot(3,1,2);
L2 = plot(t1,y_dotdot1);
title('Y Coordinate Acceleration');
xlabel('Time in Seconds');
ylabel('m/s^2');
xlim([0 12]);
legend([L1 L2],"Undamped","Damped");

subplot(3,1,3)
hold on
L1 = plot(t,theta_dotdot);
subplot(3,1,3);
L2 = plot(t1,theta_dotdot1);
title('Theta Coordinate Acceleration');
xlabel('Time in Seconds');
ylabel('m/s^2');
xlim([0 12]);
legend([L1 L2],"Undamped","Damped");

