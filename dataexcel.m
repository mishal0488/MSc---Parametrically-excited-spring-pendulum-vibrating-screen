clc;
clear;
r = 0.138;
L = 2.7;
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
Wt = 1.34*6.281;

Wtt = 16*6.28*0;
Ftt = 100*0;
inc = 0.01;
 SolverOptions = odeset('RelTol',1e-12,'AbsTol',1e-12);
 [t,y] = ode45(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
 Y = y(:,3);
 Y_dot = y(:,4);
 theta = y(:,5);
 theta_dot = y(:,6);
 X = y(:,1);
 X_dot = y(:,2);

 Y = ButterF(inc,3,Y);
 Y_dot = ButterF(inc,3,Y_dot);
 X = ButterF(inc,3,X);
 X_dot = ButterF(inc,3,X_dot);
 theta = ButterF(inc,3,theta);
 theta_dot = ButterF(inc,3,theta_dot);



 figure(1)
 plot(t,Y)

n = 1;
counter = 0;
while t(n) < 15.4
   if t(n) > 2.17
       counter = counter+1;
       tt(counter) = t(n);
       if counter == 1
           t_new(counter) = 0;
       else
           t_new(counter) = t_new(counter-1)+inc;
       end
       xt_new(counter) = X_dot(n);
       yt_new(counter) = Y_dot(n);
       thetat_new(counter) = theta_dot(n);

       x_new(counter) = X(n);
       y_new(counter) = Y(n);
       theta_new(counter) = theta(n);
   end
   n = n+1;
end

t_new = t_new';
x_new = x_new';
y_new = y_new';
theta_new = theta_new';
xt_new = xt_new';
yt_new = yt_new';
thetat_new = thetat_new';

% t_new(counter);
% i = size(t_new);
% i = i(1,2);
% R = 0
% counter = 1;
% while R <= 5
%     for l = 1:i
%         Xt_new(counter) = xt_new(l);
%         Yt_new(counter) = yt_new(l);
%         Thetat_new(counter) = thetat_new(l);
% 
%         X_new(counter) = x_new(l);
%         Y_new(counter) = y_new(l);
%         Theta_new(counter) = theta_new(l);
% 
%         if counter == 1
%             T_new(counter) = 0;
%         else
%             T_new(counter) = T_new(counter-1)+inc;
%         end
%         counter = counter+1;
%     end
%     R=R+1;
% end

% figure(9990)
% hold on
% title('Velocity Data for Each Coordinate');
% L1 = plot(T_new,Xt_new);
% L2 = plot(T_new,Yt_new);
% L3 = plot(T_new,Thetat_new);
% 
% L4 = plot(T_new,X_new);
% L5 = plot(T_new,Y_new);
% L6 = plot(T_new,Theta_new);
% xlabel('Time in Seconds');
% ylabel('m/s and rad/s');
% legend([L1 L2 L3 L4 L5 L6],'x_dot','y_dot','theta_dot','X','Y','Theta');


% data = [t_new x_new xt_new y_new yt_new theta_new thetat_new];
% filename = '3DOF results for LIGGGHTS.xlsx';
% xlswrite(filename,data)

k = size(t_new);
k = k(1,1);
fileID = fopen('LIGGGHTS.txt','w');
for j = 1:k
    fprintf(fileID,'variable thetadot equal %d\n',thetat_new(j));
    fprintf(fileID,'the number %d and %d/n',x_new,y_new);

end

fclose(fileID);



   % Print #FileNumber, "fix M1 all move/mesh mesh deck rotate/variable origin 0 ", Y_revised, " ", X_revised, " axis 0. 0. 1.", "omega v_thetadot"
   % Print #FileNumber, "fix M2 all move/mesh mesh deck linear 0 ", Vy, " ", Vx





