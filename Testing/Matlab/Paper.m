
% for spring test 5,6 8
% theta 10, 12 14
clc;
 clear all;
data0 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Pendulum\0.CSV");
ax0 = data0(:,1)*9.81;
ay0 = data0(:,2)*9.81;
az0 = data0(:,3)*9.81;
gx0  = data0(:,4);
gy0 = data0(:,5);
gz0 = data0(:,6);
t0 = data0(:,7);

data1 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Pendulum\1.CSV");
ax1 = data1(:,1)*9.81;
ay1 = data1(:,2)*9.81;
az1 = data1(:,3)*9.81;
gx1  = data1(:,4);
gy1 = data1(:,5);
gz1 = data1(:,6);
t1 = data1(:,7);
%[t1 az1 ay1 gx1] = cut(t1,az1,ay1,gx1,0.7,6,1/1200);

data2 = dlmread("C:\Users\misha\Downloads\Testing-20250619T140117Z-1-001\Testing\Pendulum\3.CSV");
ax2 = data2(:,1)*9.81;
ay2 = data2(:,2)*9.81;
az2 = data2(:,3)*9.81;
gx2  =data2(:,4);
gy2 = data2(:,5);
gz2 = data2(:,6);
t2 = data2(:,7);
%[t2 az2 ay2 gx2] = cut(t2,az2,ay2,gx2,0.7,6,1/1200);


% Create figure
figure(99); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 10]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% Plot data
hold on;
plot(t0, az0, 'k-', 'LineWidth', lineWidth);  % Solid black line

% Labels and title
title('Y-Coordinate Acceleration', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Acceleration (m/s²)', 'FontSize', fontSize, 'FontName', fontName);
xlim([0 2]);
grid on;

% Axis font settings
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to vector file
exportgraphics(gcf, 'y_accel_single_test.pdf', 'ContentType', 'vector');

% Optional: PNG export
% print(gcf, 'y_accel_single_test.png', '-dpng', '-r600');


% PSD computation (already done)
[P11, F11, P22, F22, P33, F33] = PSD(1200, az0, az0, az0);  % Assuming PSD returns multiple outputs

% Create figure
figure(100); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 10]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% Plot PSD result
hold on;
plot(F11, P11, 'k-', 'LineWidth', lineWidth);  % Black solid line

% Formatting
title('Welch Power Spectral Density Estimate (Y-Coordinate)', ...
    'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Frequency (Hz)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Power / Frequency', 'FontSize', fontSize, 'FontName', fontName);
xlim([100 150]);
grid on;

% Apply font settings
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to vector file
exportgraphics(gcf, 'psd_y_coordinate.pdf', 'ContentType', 'vector');

% Optional: High-res image export
% print(gcf, 'psd_y_coordinate.png', '-dpng', '-r600');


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


[t,y] = ode45(@Statespace3dof2excited,[0:inc:2.5],[0.16 0 0.3-0.044 0 deg2rad(4)*0 0],SolverOptions,r,L,k,m,(r^2)*1/1000,(m+k)*1/1000,(r^2)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt); 
[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(r^2)*1/1000,(m+k)*1/1000,(r^2)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);
     
M = max(x_dotdot)
x_dotdot=x_dotdot./M

M = max(y_dotdot)
y_dotdot=y_dotdot./M

M = max(theta_dotdot)
theta_dotdot=theta_dotdot./M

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
% Create figure
figure(1); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 10]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% Plot test data and simulation
hold on;
L1 = plot(t0, E1, 'b-', 'LineWidth', lineWidth);       % Test 1 - blue
L2 = plot(t1, E2, 'r-', 'LineWidth', lineWidth);       % Test 2 - red
L3 = plot(t2, E3, 'g-', 'LineWidth', lineWidth);       % Test 3 - green
L4 = plot(t, y_dotdot, 'k-', 'LineWidth', lineWidth);  % Simulation - black

% Labels and title
title('Y-Coordinate Acceleration Results (Test Case B)', ...
    'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Acceleration (m/s²)', 'FontSize', fontSize, 'FontName', fontName);
xlim([0 2]);

% Legend with smaller size and no box
hLegend = legend([L1 L2 L3 L4], ...
    {'Test 1', 'Test 2', 'Test 3', 'Numerical Simulation'});
set(hLegend, ...
    'FontSize', fontSize - 2, ...           % Smaller legend font
    'Box', 'off', ...                       % No legend box
    'Interpreter', 'none', ...              % Prevent font inflation
    'Units', 'normalized', ...
    'Position', [0.6, 0.7, 0.3, 0.2]);       % Adjust as needed

% Axes formatting
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to vector format
exportgraphics(gcf, 'y_accel_all_tests_combined.pdf', 'ContentType', 'vector');

% Optional: PNG export
% print(gcf, 'y_accel_all_tests_combined.png', '-dpng', '-r600');



 [FA,PA] = FastFt(inc,t,x_dotdot);
% [FA,PA,A,AA,AAA,AAAA] = PSD(1/0.001,y_dotdot,E2,E3)
%[PA FA PB FB PC FC] = PSD(1200,x_dotdot,y(:,6),y(:,6));
% [P1 F1 P2 F2 P3 F3] = PSD(1200,X1,X2,X3);


 [F1,P1] = FastFt(1/1200,t0,X1);
 [F2,P2] = FastFt(1/1200,t1,X2);
 [F3,P3] = FastFt(1/1200,t2,X3);

 M = max(PA);
PA = PA./M;

M = max(P1);
P1 = P1./M;

M = max(P2);
P2 = P2./M;

M = max(P3);
P3 = P3./M;
 
% Create figure
figure(2); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 10]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% Plot all PSD curves
hold on;
L1 = plot(FA, PA, 'k-', 'LineWidth', lineWidth);    % Numerical Simulation - black
L2 = plot(F1, P1, 'b-', 'LineWidth', lineWidth);    % Test 1 - blue
L3 = plot(F2, P2, 'r-', 'LineWidth', lineWidth);    % Test 2 - red
L4 = plot(F3, P3, 'g-', 'LineWidth', lineWidth);    % Test 3 - green

% Labels and title
title('Welch Power Spectral Density Estimate (X -Coordinate, Test Case B)', ...
    'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Frequency (Hz)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Power / Frequency', 'FontSize', fontSize, 'FontName', fontName);
xlim([0 10]);

% Legend
legend([L1 L2 L3 L4], ...
    {'Numerical Simulation', 'Test 1', 'Test 2', 'Test 3'}, ...
    'FontSize', fontSize, 'Location', 'best');

% Axis formatting
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to high-quality vector file
exportgraphics(gcf, 'psd_x_coordinate_testcaseB.pdf', 'ContentType', 'vector');

% Optional: High-res PNG export
% print(gcf, 'psd_x_coordinate_testcaseB.png', '-dpng', '-r600');



M = max(abs(y_dotdot));
y_dotdot = y_dotdot./M;

M = max(abs(x_dotdot));
x_dotdot = x_dotdot./M;

M = max(abs(y(:,6)));
theta_dot = y(:,6)./M;
[t x_dotdot y_dotdot theta_dot] = cut(t,x_dotdot,y_dotdot,theta_dot,0.272,2,inc);


% Create figure
figure(333); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 12]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% --- Subplot 1: Y-Coordinate Acceleration ---
subplot(2,1,1); hold on;
L1 = plot(t0, E1, 'b-', 'LineWidth', lineWidth);        % Test 1
L2 = plot(t1, E2, 'r-', 'LineWidth', lineWidth);        % Test 2
L3 = plot(t2, E3, 'g-', 'LineWidth', lineWidth);        % Test 3
L4 = plot(t, y_dotdot, 'k-', 'LineWidth', lineWidth);   % Simulation
title('Y-Coordinate Acceleration', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Acceleration (m/s²)', 'FontSize', fontSize, 'FontName', fontName);
legend([L1 L2 L3 L4], {'Test 1', 'Test 2', 'Test 3', 'Numerical Simulation'}, ...
    'FontSize', fontSize, 'Location', 'best');
xlim([0 1.7]);
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% --- Subplot 2: X-Coordinate Acceleration ---
subplot(2,1,2); hold on;
L1 = plot(t0, X1, 'b-', 'LineWidth', lineWidth);        % Test 1
L2 = plot(t1, X2, 'r-', 'LineWidth', lineWidth);        % Test 2
L3 = plot(t2, X3, 'g-', 'LineWidth', lineWidth);        % Test 3
L4 = plot(t, x_dotdot, 'k-', 'LineWidth', lineWidth);   % Simulation
title('X-Coordinate Acceleration', 'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Acceleration (m/s²)', 'FontSize', fontSize, 'FontName', fontName);
% legend([L1 L2 L3 L4], {'Test 1', 'Test 2', 'Test 3', 'Numerical Simulation'}, ...
%     'FontSize', fontSize, 'Location', 'best');
xlim([0 1.7]);
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% --- Export to file ---
exportgraphics(gcf, 'xy_accel_tests_combined.pdf', 'ContentType', 'vector');

% Optional: PNG export
% print(gcf, 'xy_accel_tests_combined.png', '-dpng', '-r600');


% Create figure
figure(39); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 10]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';


M = max(abs(y(:,6)));
%theta_dot = y(:,6)./M;
% Plot test and simulation data
hold on;
L1 = plot(t0, G1, 'b-', 'LineWidth', lineWidth);       % Test 1 - blue
L2 = plot(t1, G2, 'r-', 'LineWidth', lineWidth);       % Test 2 - red
L3 = plot(t2, G3, 'g-', 'LineWidth', lineWidth);       % Test 3 - green
L4 = plot(t,theta_dot, 'k-', 'LineWidth', lineWidth); % Simulation - black

% Title and labels
title('\theta Coordinate Velocity', ...
    'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Velocity (°/s)', 'FontSize', fontSize, 'FontName', fontName);
xlim([0 1.7]);

% Legend
legend([L1 L2 L3 L4], ...
    {'Test 1', 'Test 2', 'Test 3', 'Numerical Simulation'}, ...
    'FontSize', fontSize, 'Location', 'best');

% Grid and axis settings
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to vector format
exportgraphics(gcf, 'theta_velocity_comparison.pdf', 'ContentType', 'vector');

% Optional: High-resolution PNG export
% print(gcf, 'theta_velocity_comparison.png', '-dpng', '-r600');



% Create figure
figure(40); clf;
set(gcf, 'Units', 'centimeters', 'Position', [2, 2, 16, 10]);
set(gcf, 'PaperPositionMode', 'auto');
set(gcf, 'Renderer', 'painters');

% Style settings
lineWidth = 1.5;
fontSize = 12;
fontName = 'Times New Roman';

% Plot all test cases and simulation in one plot
hold on;
L1 = plot(t0, -X1, 'b-', 'LineWidth', lineWidth);      % Test 1 - blue
L2 = plot(t1, -X2, 'r-', 'LineWidth', lineWidth);      % Test 2 - red
L3 = plot(t2, -X3, 'g-', 'LineWidth', lineWidth);      % Test 3 - green
L4 = plot(t, x_dotdot, 'k-', 'LineWidth', lineWidth); % Simulation - black

% Title and labels
title('X-Coordinate Acceleration Comparison (All Tests)', ...
    'FontSize', fontSize+1, 'FontWeight', 'normal', 'FontName', fontName);
xlabel('Time (s)', 'FontSize', fontSize, 'FontName', fontName);
ylabel('Acceleration (m/s²)', 'FontSize', fontSize, 'FontName', fontName);
xlim([0 2]);

% Legend
legend([L1 L2 L3 L4], ...
    {'Test 1', 'Test 2', 'Test 3', 'Numerical Simulation'}, ...
    'FontSize', fontSize, 'Location', 'best');

% Axis styling
grid on;
set(gca, 'FontSize', fontSize, 'FontName', fontName);

% Export to file
exportgraphics(gcf, 'x_accel_all_tests_combined.pdf', 'ContentType', 'vector');

% Optional: PNG export
% print(gcf, 'x_accel_all_tests_combined.png', '-dpng', '-r600');

[t,y] = ode45(@Statespace3dof2excited,[0:inc:2],[0.16*0 0 0.3 0 deg2rad(4) 0],SolverOptions,r,L,k,m,(r^2)*1/1000,(m+k)*1/1000,(r^2)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt); 
[x_dotdot,y_dotdot,theta_dotdot,Fx,Fy,AA,BB] = ACC(y,L,k,m,r,(r^2)*1/1000,(m+k)*1/1000,(r^2)*1/1000,Fh,Fv,Ft,Wh,Wv,Wt,t);

% [t xx tt theta_dot] = cut(t,y_dotdot,x_dotdot,theta_dotdot,0.272,2,inc);
% 
% figure(1234366666666666666);
% hold on
% subplot(4,1,1);
% hold on
% L1 = plot(t0,G1);
% L2 = plot(t0,E1);
% legend([L1 L2],'Theta','x');
% subplot(4,1,2);
% hold on
% L1 = plot(t1,G2);
% L2 = plot(t1,E2);
% 
% subplot(4,1,3);
% hold on
% L1 = plot(t2,G3);
% L2 = plot(t2,E3);
% 
% subplot(4,1,4);
% hold on
% L1 = plot(t,tt);
% L2 = plot(t,xx);