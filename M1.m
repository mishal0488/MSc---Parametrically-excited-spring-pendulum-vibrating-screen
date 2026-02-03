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
Wtt = 16*6.28*0;
Ftt = 100*0;
inc = 0.01;
 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:15],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
 Y = y(:,3);
 Y_dot = y(:,4);
 theta = y(:,5);
 theta_dot = y(:,6);
 X = y(:,1);
 X_dot = y(:,2);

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
% Create figure
figure(6667); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 18, 9]); % Wide format
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters'); % Best for vector output

% Common settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% Plot Spring A
subplot(1,2,1);
plot(ax, ay, 'b-', 'LineWidth', lineWidth);
xlabel('x (m)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('y (m)', 'FontSize', fontSize, 'FontName', fontName);
title('Motion Plot Spring A', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
grid on;
axis equal;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Plot Spring B
subplot(1,2,2);
plot(bx, by, 'r-', 'LineWidth', lineWidth);
xlabel('x (m)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('y (m)', 'FontSize', fontSize, 'FontName', fontName);
title('Motion Plot Spring B', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
grid on;
axis equal;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to file
exportgraphics(gcf, 'motion_plot_springs.pdf', 'ContentType', 'vector');  % Best for papers


[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);



x_dotdot = x_dotdot';
y_dotdot = y_dotdot';
theta_dotdot = theta_dotdot';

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

[P1,freq1]=pwelch(stretch_a,hamming(1000),[],[],1/inc);
[P2,freq2]=pwelch(stretch_b,hamming(1000),[],[],1/inc);
[A B] = ResultantACC(theta_dotdot,x_dotdot,y_dotdot,L,theta);
%[freq,a] = FastFt(inc,t,stretch_a);


% Create figure
figure(567); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 12]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% --- Subplot 1: Resultant Acceleration ---
subplot(2,1,1); hold on;
L1 = plot(t, A, 'b-', 'LineWidth', lineWidth);       % Solid blue
L2 = plot(t, B, 'r-', 'LineWidth', lineWidth);       % Solid red
title('Resultant Acceleration', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Acceleration (m/s²)', 'FontSize', fontSize, 'FontName', fontName);
legend([L1 L2], {'Spring A', 'Spring B'}, 'FontSize', fontSize, 'Location', 'best');
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% --- Subplot 2: Angular Displacement ---
subplot(2,1,2); hold on;
L1 = plot(t, alpha, 'k-', 'LineWidth', lineWidth);    % Solid black
L2 = plot(t, beta,  'g-', 'LineWidth', lineWidth);    % Solid green
L3 = plot(t, theta, 'm-', 'LineWidth', lineWidth);    % Solid magenta
title('Angular Displacement of Each Spring and Rigid Bar', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Angle (rad)', 'FontSize', fontSize, 'FontName', fontName);
legend([L1 L2 L3], {'$\alpha$', '$\beta$', '$\theta$'}, ...
    'Interpreter', 'latex', 'FontSize', fontSize, 'Location', 'best');
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% --- Export to high-quality file ---
exportgraphics(gcf, 'spring_accel_angle_greek.pdf', 'ContentType', 'vector');

% Optional: PNG export
% print(gcf, 'spring_accel_angle_greek.png', '-dpng', '-r600');


figure(256)
hold on
L1 = plot(t,alpha);
L2 = plot(t,beta);
L3 = plot(t,theta)
title('Angular Displacement of Each Spring and the  Rigid Bar');
xlabel('Time in Seconds');
ylabel('Rad');
legend([L1 L2 L3],'Alpha','Beta','Theta')
hold off

%%A B and sin cos theta
j = size(t)
j = j(1,1);
for i = 1:j
    C(i) = L*sin(theta(i));
    D(i) = L*cos(theta(i));
    AA(i) = sqrt(AA(i));
    BB(i) = sqrt(BB(i));
    A_tot(i) = D(i)/(2*AA(i));
    B_tot(i) = C(i)/(2*BB(i));

    C1(i) = (r^2)*0.01*X_dot(i)/m;
    C3(i) = (r^2)*0.01*theta_dot(i)/m;
    C2(i) = (m+k)*0.01*Y_dot(i)/m;
    
end

C1d = max(abs(C1));
C1 = C1./C1d;

C2d = max(abs(C2));
C2 = C2./C2d;

C3d = max(abs(C3));
C3 = C3./C3d;
figure(771);
hold on
L1 = plot(t,C1);
L2 = plot(t,C2);
L3 = plot(t,C3);
xlabel('Time in Seconds');
legend([L1 L2 L3],'x','y','theta');
hold off

figure(7634)
hold on
L1 = plot(t,AA);
L2 = plot(t,BB);
L3 = plot(t,C);
L4 = plot(t,D);
xlim([0 10]);
xlabel('Time in Seconds');
legend([L1 L2 L3 L4],'Sqrt(A)','Sqrt(B)','Lsin(theta)','Lcos(theta)')


figure(56567);
hold on
L1 = plot(t,A_tot)
L2 = plot(t,B_tot);
xlim([0 10]);
xlabel('Time in Seconds');
legend([L1 L2],'Term A','Term B');

q = size(t);
q = q(1,1);
counter = 0;
for l = 1:q
    if t(l) >= 2.96 & t(l) <= 2.97
        counter = counter+1;
        t1(counter) = t(l);
        x1(counter) = X(l);
        y1(counter) = Y(l);
        theta1(counter) =  theta(l);
    end
end

figure(111)
plot(x1,y1)

figure(10)
hold on
plot(t,x_dotdot)
xlabel("Time in Seconds");
ylabel("m/s^2");
title("X Coordinate Acceleration");
hold off

figure(11)
hold on
plot(t,y_dotdot)
xlabel("Time in Seconds");
ylabel("m/s^2");
title("Y Coordinate Acceleration");
hold off

figure(12)
hold on
plot(t,theta_dotdot)
xlabel("Time in Seconds");
ylabel("rad/s^2");
title("Theta Coordinate Acceleration");
hold off


% figure(10)
% hold on
% plot(t,X_dot)
% xlabel("Time in Seconds");
% ylabel("m/s");
% title("X Coordinate Velocity");
% hold off
% 
% figure(11)
% hold on
% plot(t,Y_dot)
% xlabel("Time in Seconds");
% ylabel("m/s");
% title("Y Coordinate Velocity");
% hold off
% 
% figure(12)
% hold on
% plot(t,theta_dot)
% xlabel("Time in Seconds");
% ylabel("rad/s");
% title("Theta Coordinate Velocity");
% hold off

c = 0;
for i = 1:size(t)
    if t(i) <= 1.65
        ax1(i) = ax(i);
        ay1(i) = ay(i);
        bx1(i) = bx(i);
        by1(i) = by(i);
    end
    if t(i) > 1.65
        c = c+1;
        ax2(c) = ax(i);
        ay2(c) = ay(i);
        bx2(c) = bx(i);
        by2(c) = by(i);
    end
end 

  figure(1004);
 hold on
 subplot(1,3,1);
 L1 = plot(ax1,ay1);
 subplot(1,3,1);
 hold on
 L2 = plot(ax2,ay2);
 legend([L1 L2],"t <= 1.65","t >= 1.65");
 xlabel('m');
 ylabel('m');
 title('Motion Plot Spring A');
 hold on
 subplot(1,3,2);
L3 =  plot(bx1,by1);
 
  subplot(1,3,2);
  hold on
  L4 = plot(bx2,by2);
  
 legend([L1 L2],"t <= 1.65","t >= 1.65");
 xlabel('m');
 ylabel('m');
 title('Motion Plot Spring B');


   figure(1005)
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

AA = max(abs(A));
BB = max(abs(B));
A = A./AA;
B = B./BB;

Xtt = max(abs(x_dotdot));
Ytt = max(abs(y_dotdot));
thetatt = max(abs(theta_dotdot));

XttN = x_dotdot./Xtt;
YttN = y_dotdot./Ytt;
thetaN = theta_dotdot./thetatt;
X1 = max(abs(X));
Y1 = max(abs(Y));
theta1 = max(abs(theta));
XX1 = X./X1;
YY1 = Y./Y1;
TT1 = theta./theta1;
figure(123123);
subplot(3,1,1)
hold on 
L1 = plot(t,XX1);
subplot(3,1,1);
hold on
L2 = plot(t,XttN);

legend([L1 L2],'x','x_dotdot');

subplot(3,1,2);
hold on
L1 = plot(t,YY1);
subplot(3,1,2);
L2 = plot(t,YttN);


legend([L1 L2],'y','y_dotdot');

subplot(3,1,3);
hold on
L1 = plot(t,TT1);
subplot(3,1,3);
hold on
L2 = plot(t,thetaN);

legend([L1 L2],'theta','theta_dotdot');

hold off

