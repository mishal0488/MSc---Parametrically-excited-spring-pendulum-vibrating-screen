function xp = Statespace3dof2excited(t,X,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,Ftt,Wtt)

x = X(1);
x_dot = X(2);
y = X(3);
y_dot = X(4);
theta = X(5);
theta_dot = X(6);


A = L^2/4+L*x+x^2+y^2-0.5*L^2*cos(theta)-L*x*cos(theta)+0.25*L^2*cos(theta)^2-L*y*sin(theta)+0.25*L^2*sin(theta)^2;
B = L^2/4-L*x+x^2+y^2-0.5*L^2*cos(theta)+L*x*cos(theta)+0.25*L^2*cos(theta)^2+L*y*sin(theta)+0.25*L^2*sin(theta)^2;

%theta
one_line1 = 0.5*k*L^2*sin(theta) + 0.25*k*L^2*(-2*cos(theta)*sin(theta))+0.25*k*L^2*(2*sin(theta)*cos(theta));
one_line2 = -k*r*(0.5*L^2*sin(theta) + L*x*sin(theta) + 0.25*L^2*(-2*cos(theta)*sin(theta)) - L*y*cos(theta) + 0.25*L^2*(2*sin(theta)*cos(theta)))/(2*sqrt(A));
one_line3 = -k*r*(0.5*L^2*sin(theta) - L*x*sin(theta) + 0.25*L^2*(2*cos(theta)*sin(theta)) + L*y*cos(theta) + 0.25*L^2*(2*sin(theta)*cos(theta)))/(2*sqrt(B));
one = one_line1+one_line2+one_line3;
%theta_dotdot = -4*one/(L^4*m);
theta_dotdot = 4*(-one-c3*theta_dot+L/2*Ft*sin(Wt*t)+L/2*Ftt*sin(Wtt*t))/(m*L^2);
%X
two = 2*k*x-k*r*(L+2*x-L*cos(theta))/(2*sqrt(A))-k*r*(-L+2*x+L*cos(theta))/(2*sqrt(B));
%x_dotdot = (-two)/(m);
x_dotdot = (-two-c1*x_dot)/m+Fh*sin(Wh*t)/m+Ft*sin(Wt*t)*sin(theta)/m+Ftt*sin(Wtt*t)*sin(theta)/m;

%Y
three = -9.81*m+2*k*y-k*r*(2*y-L*sin(theta))/(2*sqrt(A))-k*r*(2*y+L*sin(theta))/(2*sqrt(B));
%y_dotdot = (-three)/(m);
y_dotdot = (-three-c2*y_dot)/m+Fv*sin(Wv*t)/m+Ft*sin(Wt*t)*cos(theta)/m+Ftt*sin(Wtt*t)*cos(theta)/m;

xp = [X(2)
      x_dotdot;
      X(4);
      y_dotdot;
      X(6);
      theta_dotdot;];
end