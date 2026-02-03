function xp = Statespace3dof(t,X,r,L,k,m)

x = X(1);
x_dot = X(2);
y = X(3);
y_dot = X(4);
theta = X(5);
theta_dot = X(6);



XA = (0.5*k*sqrt(L^2/4+L*x+x^2+y^2-0.5*L^2*cos(theta)-L*x*cos(theta)+0.25*L^2*cos(theta)-L*y*sin(theta)+0.25*L^2*sin(theta)^2));
XB = (0.5*k*sqrt(L^2/4-L*x+x^2+y^2-0.5*L^2*cos(theta)+L*x*cos(theta)+0.25*L^2*cos(theta)+L*y*sin(theta)+0.25*L^2*sin(theta)^2));

% XA = (0.5*k*sqrt((x^2+y^2-L*x*cos(theta)+0.25*L^2*cos(theta)^2-L*y*sin(theta)+0.25*L^2*sin(theta)^2))-r^2);
% XB = (0.5*k*sqrt((x^2+y^2+L*x*cos(theta)+0.25*L^2*cos(theta)^2+L*y*sin(theta)+0.25*L^2*sin(theta)^2))-r^2);
one = 0.5*k*(L+2*x-L*cos(theta))/(2*XA)+0.5*k*(-L+2*x+L*cos(theta))/(2*XB);
two = 0.5*k*(2*y-L*sin(theta))/(2*XA)+0.5*k*(2*y+L*sin(theta))/(2*XB)-m*9.81;
three = 0.5*k*(0.5*L^2*sin(theta)+L*x*sin(theta)-0.25*L^2*sin(theta)-L*y*cos(theta)+0.25*L^2*2*sin(theta)*cos(theta))/(2*XA)+0.5*k*(0.5*L^2*sin(theta)-L*x*sin(theta)-0.25*L^2*sin(theta)+L*y*cos(theta)+0.25*L^2*2*sin(theta)*cos(theta))/(2*XB);


x_dotdot = -one/(2*m);
y_dotdot = -two/(2*m);
theta_dotdot = -three/(0.5*L^2*m);

%%%
%%%
% XA = (0.5*k*sqrt((x^2+y^2-L*x*cos(theta)+0.25*L^2*cos(theta)^2-L*y*sin(theta)+0.25*L^2*sin(theta)^2))-r^2);
% XB = (0.5*k*sqrt((x^2+y^2+L*x*cos(theta)+0.25*L^2*cos(theta)^2+L*y*sin(theta)+0.25*L^2*sin(theta)^2))-r^2);
% 
% 
% one = (L*x*sin(theta)-0.25*2*L^2*cos(theta)*sin(theta)-L*y*cos(theta)+0.25*L^2*sin(theta)*cos(theta)*2)/(2*(XA)) + (-L*x*cos(theta)-0.25*2*L^2*cos(theta)*sin(theta)+L*y*cos(theta)+0.25*2*L^2*sin(theta)*cos(theta))/(2*(XB));
% 
% x_dotdot = -(0.5*k*(2*x-L*cos(theta))/(2*k/2*(XA)))+0.5*k*(2*x+L*cos(theta))/(2*(XB))/(2*m);
% y_dotdot = -(0.5*k*(2*y-L*sin(theta)/(2*k/2*(XA)))+0.5*k*(2*y+L*sin(theta))/(2*(XB))+9.81*m)/(2*m);
% theta_dotdot = -one*2/(m*L^2);



xp = [X(2)
      x_dotdot;
      X(4);
      y_dotdot;
      X(6);
      theta_dotdot;];
  
end