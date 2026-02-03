%Calculates the coordinates for the each mass and the stretch of the spring
function [ax,ay,bx,by,stretch_a,stretch_b] = AandB(theta,X,Y,L,r);

 ax = X-0.5*L*cos(theta);
 ay = Y-0.5*L*sin(theta);
 stretch_a = sqrt((ax+0.5*L).^2+(ay).^2)-r;
 
 bx = X+0.5*L*cos(theta);
 by = Y+0.5*L*sin(theta);
 stretch_b = sqrt((bx-0.5*L).^2+(by).^2)-r; 
end
