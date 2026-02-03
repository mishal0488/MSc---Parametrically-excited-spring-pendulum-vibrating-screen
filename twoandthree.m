clc;
clear;
r = 0.5;
L = 0.1;
k = 266*1000;
m = 3755;
c1 = (r^2)*0.01*0;
c2 = (m+k)*0.01*0;
c3 = (r^2)*0.01*0;
Fv = 10000*0;
Fh = 1000*0;
Ft = 1000*0;
Wh = 1.34*6.28;
Wv = 1.34*2*6.28*0;
Wt = 1.34*2*6.281;
inc = 0.01;

 SolverOptions = odeset('RelTol',1e-12,'AbsTol',1e-12);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:30],[0.052293 0 0.6 0 deg2rad(2)*0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);


 m = 3755;%mass in kg
k = 266*1000*2; %stiffness in N/m
r = 0.5; %spring length in m
Fv = 3000*0;%N
Fh = 3000*0;
F = 0;
w = 1.36*6.28*0%1.34*6.28; % pendulum rotational rad/s
w2 = 2.67*6.28*0%2.67*6.28; %spring
w3 = 16.67*6.28*0;
cv = (m+k)*0.01*0;
ch = (r^2)*0.01*0;
inc = 0.001;
[t1,y1] = ode45(@Statespace1,[0:inc:30],[0.1 0 deg2rad(5) 0],SolverOptions,m,k,cv,ch,r,Fv,Fh,F,w,w2,w3);
xx = (y1(:,1)+r).*sin(y1(:,3));
yy = (y1(:,1)+r).*cos(y1(:,3));

for j = 1:size(y1(:,1))
    x_ddot(j) = (m*y1(j,4)^2*(r+y1(j,1))-k*y1(j,1)+m*9.81*cos(y1(j,3))+F*sin(w3*t1(j))+Fv*sin(w2*t1(j))+Fh*sin(w*t1(j))*sin(y1(j,3))-cv*y1(j,2))/m;
    theta_ddot1(j) = (-2*m*y1(j,2)*y1(j,4)*(r+y1(j,1))-m*9.81*(r+y1(j,1))*sin(y1(j,3))+(y1(j,1))*Fh*sin(w*t1(j))*cos(y1(j,3))-ch*y1(j,4))/(m*(r+y1(j,1))^2);
    at(j) = theta_ddot1(j)^2*(r+y1(j,1));
    H_dotdot(j) = at(j)*sin(y1(j,3))+x_ddot(j)*sin(y1(j,3));
    vt(j) = y1(j,2)*(r+y1(j,1));
    H_dot(j) = vt(j)*sin(y1(j,3));
end
figure(1)
hold on
L1  = plot(xx,yy);
L2 = plot(y(:,1),y(:,3))
title('Motion Plot');
xlabel('m');
ylabel('m');

figure(2)
subplot(2,1,1);
hold on
L1 = plot(t1,xx);
subplot(2,1,1);
hold on
L2 = plot(t,y(:,1))
title('Horizontal Displacement ');
xlabel('time in seconds');
ylabel('m');
legend([L1 L2],'2DOF','3DOF');
subplot(2,1,2);
hold on
plot(t1,yy);
subplot(2,1,2);
hold on
plot(t,y(:,3));
title('Vertical Displacement ');
xlabel('time in seconds');
ylabel('m');
legend([L1 L2],'2DOF','3DOF');
% subplot(2,1,3)
% hold on
% L1 = plot(t1,x_ddot);
% subplot(3,1,3);
% hold on
% L2 = plot(t,y_dotdot);
% title('Vertical Acceleration');
% xlabel('time in seconds');
% ylabel('m/s^2');




figure(3)
hold on
plot(t,y(:,2));
plot(t1,H_dot);
title('Angular Displacement of the Rigid Bar');
xlabel('time in seconds');
ylabel('rad');