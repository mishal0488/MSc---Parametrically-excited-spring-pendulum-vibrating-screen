clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (m+k)*0.0;
c2 = (m+k)*0.0;
c3 = (m+k)*0.0;
Fv = 3000;
Fh = 3000;
Ft = 3000;
Wh = 1.34*6.28;
Wv = 2.66*6.28;
Wt = 2.66/2*6.28;
T = 30; 
step_size = 1;
inc = 0.01;
step_inc = T/step_size; %must always be a round number
steps_per_inc = step_size;
total_steps = T/inc;

 SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);
 [t,y] = ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
 step_size = 5;
 [t1,y2] = ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
 