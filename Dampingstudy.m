clc;
clear;
r = 0.138;
L = 2;

k = 266*1000*2;
m = 3755;
c1 = (m+k);
c2 = (m+k);
c3 = (m+k);
inc = 0.01;
SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);

figure(1)
hold on
for j = 1:4
    [t,y] = ode45(@Statespace3dof2,[0:inc:15],[0.052293 0 r+0.1 0 deg2rad(5) 0],SolverOptions,r,L,k,m,c1*j/100,c2*j/100,c3*j/100);
    Y = y(:,3);
    Y_dot = y(:,4);
    theta = y(:,5);
    theta_dot = y(:,6);
    X = y(:,1);
    X_dot = y(:,2);
    %filtering data
    theta = ButterF(inc,6,theta);
    X = ButterF(inc,6,X);
    Y = ButterF(inc,6,Y);
    Y = Y+r;
    X_dot = ButterF(inc,6,X_dot);
    Y_dot = ButterF(inc,6,Y_dot);
    theta_dot = ButterF(inc,6,theta_dot);
    [x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3);
    
    ax = X-0.5*L*cos(theta);
    ay = Y-0.5*L*sin(theta);
    stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
    bx = X+0.5*L*cos(theta);
    by = Y+0.5*L*sin(theta);
    stretch_b = sqrt((bx-0.5*L).^2+(by).^2)-r;
    subplot(2,2,j);
    hold on
%     plot(X,Y);
    xlabel('m');
    ylabel('m');
    title('Damping = ',j/100);
    L1 = plot(t,stretch_a);
    L2 = plot(t,stretch_b);
    legend([L1 L2],'Spring A','spring B');
end
hold off 

