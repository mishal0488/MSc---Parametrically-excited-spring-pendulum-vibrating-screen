function [x_dotdot,y_dotdot,theta_dotdot,FFx,FFy,AA,BB] = ACC(yy,L,k,m,r,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,t);
y = yy(:,3);
y_dot = yy(:,4);
theta = yy(:,5);
theta_dot = yy(:,6);
x = yy(:,1);
x_dot = yy(:,2);
for i = 1:size(yy(:,1));
    
    A = L^2/4+L*x(i)+x(i)^2+y(i)^2-0.5*L^2*cos(theta(i))-L*x(i)*cos(theta(i))+0.25*L^2*cos(theta(i))^2-L*y(i)*sin(theta(i))+0.25*L^2*sin(theta(i))^2;
    B = L^2/4-L*x(i)+x(i)^2+y(i)^2-0.5*L^2*cos(theta(i))+L*x(i)*cos(theta(i))+0.25*L^2*cos(theta(i))^2+L*y(i)*sin(theta(i))+0.25*L^2*sin(theta(i))^2;
    

    AA(i) = A;
    BB(i) = B;
    %theta(i)
    one_line1 = 0.5*k*L^2*sin(theta(i)) + 0.25*k*L^2*(-2*cos(theta(i))*sin(theta(i)))+0.25*k*L^2*(2*sin(theta(i))*cos(theta(i)));
    one_line2 = -k*r*(0.5*L^2*sin(theta(i)) + L*x(i)*sin(theta(i)) + 0.25*L^2*(-2*cos(theta(i))*sin(theta(i))) - L*y(i)*cos(theta(i)) + 0.25*L^2*(2*sin(theta(i))*cos(theta(i))))/(2*sqrt(A));
    one_line3 = -k*r*(0.5*L^2*sin(theta(i)) - L*x(i)*sin(theta(i)) + 0.25*L^2*(2*cos(theta(i))*sin(theta(i))) + L*y(i)*cos(theta(i)) + 0.25*L^2*(2*sin(theta(i))*cos(theta(i))))/(2*sqrt(B));
    one = one_line1+one_line2+one_line3;
    %theta_dotdot(i) = -4*one/(L^2*m);
   theta_dotdot(i) = 4*(-one-c3*theta_dot(i)+L/2*Ft*sin(Wt*t(i)))/(m*L^2);
    
    %X
    two = 2*k*x(i)-k*r*(L+2*x(i)-L*cos(theta(i)))/(2*sqrt(A))-k*r*(-L+2*x(i)+L*cos(theta(i)))/(2*sqrt(B));
    %x_dotdot(i) = (-two)/(m);
    x_dotdot(i) = (-two-c1*x_dot(i))/m+Fh*sin(Wh*t(i))/m+Ft*sin(Wt*t(i))*sin(theta(i))/(m);
    FFx(i) = Ft*sin(Wt*t(i))*sin(theta(i));
    %Y
    three = -9.81*m+2*k*y(i)-k*r*(2*y(i)-L*sin(theta(i)))/(2*sqrt(A))-k*r*(2*y(i)+L*sin(theta(i)))/(2*sqrt(B));
    %y_dotdot(i) = (-three)/(m);
    y_dotdot(i) = (-three-c2*y_dot(i))/m+Fv*sin(Wv*t(i))/m+Ft*sin(Wt*t(i))*cos(theta(i))/(m);
    FFy(i) = Ft*sin(Wt*t(i))*cos(theta(i));
end
end