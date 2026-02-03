clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (m+k)*0.0;
c2 = (m+k)*0.0;
c3 = (m+k)*0.0;
Fv = 30000;
Fh = 30000;
Ft = 30000;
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


figure(1)
hold on
[t1,y1] = ode45(@Statespace3dof2excited,[0:inc:20],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t2,y2] = ode45(@Statespace3dof2excited,[20:inc:30],[y1(end,1) y1(end,2) y1(end,3) y1(end,4) y1(end,5) y1(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t3,y3] = ode45(@Statespace3dof2excited,[30:inc:40],[y2(end,1) y2(end,2) y2(end,3) y2(end,4) y2(end,5) y2(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
t = [t1;t2;t3];
y = [y1;y2;y3];
l1 = plot(t,y(:,5))

[t1,y1] = ode113(@Statespace3dof2excited,[0:inc:20],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t2,y2] = ode113(@Statespace3dof2excited,[20:inc:30],[y1(end,1) y1(end,2) y1(end,3) y1(end,4) y1(end,5) y1(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t3,y3] = ode113(@Statespace3dof2excited,[30:inc:40],[y2(end,1) y2(end,2) y2(end,3) y2(end,4) y2(end,5) y2(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
T = [t1;t2;t3];
Y = [y1;y2;y3];
l2 = plot(T,Y(:,5))


[t1,y1] = ode23s(@Statespace3dof2excited,[0:inc:20],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t2,y2] = ode23s(@Statespace3dof2excited,[20:inc:30],[y1(end,1) y1(end,2) y1(end,3) y1(end,4) y1(end,5) y1(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t3,y3] = ode23s(@Statespace3dof2excited,[30:inc:40],[y2(end,1) y2(end,2) y2(end,3) y2(end,4) y2(end,5) y2(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
T = [t1;t2;t3];
Y = [y1;y2;y3];
l3 = plot(T,Y(:,5))

[t1,y1] = ode23(@Statespace3dof2excited,[0:inc:20],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t2,y2] = ode23(@Statespace3dof2excited,[20:inc:30],[y1(end,1) y1(end,2) y1(end,3) y1(end,4) y1(end,5) y1(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t3,y3] = ode23(@Statespace3dof2excited,[30:inc:40],[y2(end,1) y2(end,2) y2(end,3) y2(end,4) y2(end,5) y2(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
T = [t1;t2;t3];
Y = [y1;y2;y3];
l4 = plot(T,Y(:,5))


[t1,y1] = ode15s(@Statespace3dof2excited,[0:inc:20],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t2,y2] = ode15s(@Statespace3dof2excited,[20:inc:30],[y1(end,1) y1(end,2) y1(end,3) y1(end,4) y1(end,5) y1(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
[t3,y3] = ode15s(@Statespace3dof2excited,[30:inc:40],[y2(end,1) y2(end,2) y2(end,3) y2(end,4) y2(end,5) y2(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
T = [t1;t2;t3];
Y = [y1;y2;y3];
l5 = plot(T,Y(:,5))


[t1,y1] = ode45(@Statespace3dof2excited,[0:inc:40],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
l6 = plot(t1,y1(:,5))

[t1,y1] = ode113(@Statespace3dof2excited,[0:inc:40],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
l7 = plot(t1,y1(:,5))


[t1,y1] = ode23s(@Statespace3dof2excited,[0:inc:40],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
l8 = plot(t1,y1(:,5))


[t1,y1] = ode23(@Statespace3dof2excited,[0:inc:40],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
l9 = plot(t1,y1(:,5))


[t1,y1] = ode15s(@Statespace3dof2excited,[0:inc:40],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);
l10 = plot(t1,y1(:,5))
legend([l1 l2 l3 l4 l5 l6 l7 l8 l9 l10],'45 t','113 t','23s t','23 t','15s t','45','113','23s','23','15s');