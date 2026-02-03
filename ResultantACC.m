%A function to calculate the resultant acceleration for springs A and B
%The resultant acceleration takes into account the directions of the X and
%Y componenets developed by rotataion of the rigid bar
function [A B] = ResultantACC(t_dotdot,x_dotdot,y_dotdot,L,theta)

j =size(t_dotdot);
tangential_t = (t_dotdot).*L*0.5;

%Spring A
ax = tangential_t.*sin(abs(theta));
ay = tangential_t.*cos(abs(theta));
for i = 1:j(1,1)
    if tangential_t(i) > 0
        ax(i) = ax(i);
        ay(i) = ay(i);
    end
    if tangential_t(i) < 0
        ax(i) = -ax(i);
        ay(i) = ay(i);
    end
end
A = sqrt((ax+x_dotdot).^2+(ay+y_dotdot).^2);
%Spring B
bx = tangential_t.*sin(abs(theta));
by = tangential_t.*cos(abs(theta));
for i = 1:j(1,1)
    if tangential_t(i) > 0
        bx(i) = -bx(i);
        by(i) = -by(i);
    end
    if tangential_t(i) < 0
        bx(i) = bx(i);
        by(i) = -by(i);
    end
end
B = sqrt((bx+x_dotdot).^2+(by+y_dotdot).^2);
end