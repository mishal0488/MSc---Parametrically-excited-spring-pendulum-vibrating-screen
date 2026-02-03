clc;
clear;
r = 0.138;
L = 2;
k = 266*1000*2;
m = 3755;
c1 = (r^2)*0.01;
c2 = (m+k)*0.01;
c3 = (r^2)*0.01;
Fv = 1000*0;
Fh = 1000*0;
Ft = 1000;
Wh = 1.34*6.28*0;
Wv = 16*6.28*0;
Wt = 16*6.281;
inc = 0.01;
SolverOptions = odeset('RelTol',1e-8,'AbsTol',1e-8);

figure(1)
hold on
for i = 1:10
    Wt = 0.3*i*6.28;
    i
     [t1,y1] = ode15s(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,0,Ft,Wh,Wv,Wt);
     [t2,y2] = ode23s(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,0,Ft,Wh,Wv,Wt);
     [t3,y3] = ode23(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,0,Ft,Wh,Wv,Wt);
     [t4,y4] = ode45(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,0,Ft,Wh,Wv,Wt);
     [t5,y5] = ode113(@Statespace3dof2excited,[0:inc:30],[0 0 0.138 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,0,Ft,Wh,Wv,Wt);
     hold on
     subplot(10,1,i)
     plot(t1,y1(:,5));
     hold on
     subplot(10,1,i)
     plot(t2,y2(:,5))
     hold on
     subplot(10,1,i)
     plot(t3,y3(:,5))     
     hold on
     subplot(10,1,i)
     plot(t4,y4(:,5))
     hold on
     subplot(10,1,i)
     plot(t5,y5(:,5))  

end