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
Ft = 1000;
Wh = 16*6.28;
Wv = 16*6.28;
Wt = 16*6.281*0;

Wtt = 16*6.28;
Ftt = 1000;
inc = 0.01;
SolverOptions = odeset('RelTol',1e-12,'AbsTol',1e-12);

figure(1)
for i = 8:10
    [t,y] = ode15s(@Statespace3dof2excitedtt,[0:inc:10],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,i*10000*0,i*10000*0,i*100,16*6.28,16*6.28,1.34*6.28,0,0);
    Y = y(:,3);
    Y_dot = y(:,4);
    theta = y(:,5);
    theta_dot = y(:,6);
    X = y(:,1);
    X_dot = y(:,2);
    Y = ButterF(inc,6,Y);
    X = ButterF(inc,6,X);
    Y_dot = ButterF(inc,6,Y_dot);
    X_dot = ButterF(inc,6,X_dot);
    [x_dotdot,y_dotdot,theta_dotdot] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);
    x_dotdot = x_dotdot';
    y_dotdot = y_dotdot';
    theta_dotdot = theta_dotdot';

    [A B] = ResultantACC(theta_dotdot,x_dotdot,y_dotdot,L,theta);


     %alpha and beta and stretched length of spring
%      ax = X-0.5*L*cos(theta);
%      ay = Y+0.138-0.5*L*sin(theta);
%      stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
%      bx = X+0.5*L*cos(theta);
%      by = Y+0.138+0.5*L*sin(theta);
%      subplot(1,2,1);
%      hold on
%      plot(ax,ay);
%      xlabel('m');
%      ylabel('m');
%      title('Motion Plot Spring A');
%      subplot(1,2,2);
%      hold on
%      plot(bx,by);
%      xlabel('m');
%      ylabel('m');
%      title('Motion Plot Spring B');
%      legend('N = 8','N = 9','N = 10')

%     subplot(4,1,1)
%     hold on
%     plot(t,X)
%     title('Displacement X');
%     xlabel('time in seconds');
%     ylabel('m');
%     subplot(4,1,2)
%     hold on
%     plot(t,x_dotdot)
%     title('Acceleration X');
%     xlabel('time in seconds');
%     ylabel('m/s^2');    
%     subplot(4,1,3)
%     hold on
%     plot(t,Y)
%     title('Displacement Y');
%     xlabel('time in seconds');
%     ylabel('m');
%     subplot(4,1,4)
%     hold on
%     plot(t,y_dotdot)
%     title('Acceleration Y');
%     xlabel('time in seconds');
%     ylabel('m/s^2');
%     legend('N = 8','N = 8','N = 10')


    subplot(2,1,1)
    hold on
    plot(t,X)
    title('Displacement Theta');
    xlabel('time in seconds');
    ylabel('rad');
    subplot(2,1,2)
    hold on
    plot(t,x_dotdot)
    title('Acceleration Theta');
    xlabel('time in seconds');
    ylabel('rad/s^2');    
legend('N = 8','N = 9','N = 10')


%     h = figure(i);
%     subplot(3,1,1)
%     plot(t,x_dotdot);
%     title('Acceleration X');
%     xlabel('time in seconds');
%     ylabel('m/s^2');
%     subplot(3,1,2)
%     plot(t,y_dotdot);
%     title('Acceleration Y');
%     xlabel('time in seconds');
%     ylabel('m/s^2');
%     subplot(3,1,3)
%     plot(t,theta_dotdot);
%     title('Acceleration Theta');
%     xlabel('time in seconds');
%     ylabel('rad/s^2');
%     txt = ['N = ',num2str(i)];
%     sgtitle(txt);
%     saveas(h,sprintf('A%d.jpeg',i)); 
% 
% 
%     h = figure(i+10)
%     subplot(3,1,1)
%     plot(t,X);
%     title('Displacement X');
%     xlabel('time in seconds');
%     ylabel('m');
%     subplot(3,1,2);
%     plot(t,Y);
%     title('Displacement Y');
%     xlabel('time in seconds');
%     ylabel('m');
%     subplot(3,1,3)
%     plot(t,theta);
%     title('Displacement Theta');
%     xlabel('time in seconds');
%     ylabel('rad');
%     sgtitle(txt);
%     saveas(h,sprintf('D%d.jpeg',i)); 
% 
%     h = figure(i+20)
%     hold on
%     subplot(2,1,1)
%     plot(t,A);
%     title('Resultant Acceleration for Spring A');
%     xlabel('time in seconds');
%     ylabel('m/s^2');
%     subplot(2,1,2)
%     plot(t,B)
%     title('Resultant Acceleration for Spring B');
%     xlabel('time in seconds');
%     ylabel('m/s^2');
%     sgtitle(txt);
%     saveas(h,sprintf('R%d.jpeg',i)); 
end
