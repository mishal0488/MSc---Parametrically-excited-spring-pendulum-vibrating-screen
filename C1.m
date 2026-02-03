clc
clear all
syms theta x y r L k m g T
U = 0.5*k*(sqrt((x-0.5*L*cos(theta)+L*0.5)^2+(y-0.5*L*sin(theta))^2)-r)^2+0.5*k*(sqrt((x+0.5*L*cos(theta)-L*0.5)^2+(y+0.5*L*sin(theta))^2)-r)^2-m*g*y;
U = expand(U);
pretty(U)

K = 0.5*m*((x+L*0.5*T*sin(theta))^2+(y-L*0.5*T*cos(theta))^2)+0.5*m*((x-L*0.5*T*sin(theta))^2+(y+L*0.5*T*cos(theta))^2);
pretty(K)
K = simplify(K);
pretty(K)

