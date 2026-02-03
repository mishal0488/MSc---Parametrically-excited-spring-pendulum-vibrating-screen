function [t,y] = ode_time_split(step_size,inc,T,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt,solver_type);
 SolverOptions = odeset('RelTol',1e-10,'AbsTol',1e-10);
step_inc = T/step_size; 
for l = 1:step_inc
    start_time = (l-1)*step_size;
    end_time = l*step_size;
    if l == 1
       if solver_type == 1 
        [T1,Y1] = ode15s(@Statespace3dof2excited,[start_time:inc:end_time],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end
       if solver_type == 2;
        [T1,Y1] = ode23s(@Statespace3dof2excited,[start_time:inc:end_time],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end
       if solver_type == 3;
        [T1,Y1] = ode23(@Statespace3dof2excited,[start_time:inc:end_time],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end   
       if solver_type == 4;
        [T1,Y1] = ode45(@Statespace3dof2excited,[start_time:inc:end_time],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end       
       if solver_type == 5;
        [T1,Y1] = ode113(@Statespace3dof2excited,[start_time:inc:end_time],[0 0 r 0 0 0],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end       
       t = T1;
       y = Y1;
    end
    if l > 1
       if solver_type == 1 
        [T1,Y1] = ode15s(@Statespace3dof2excited,[start_time:inc:end_time],[y(end,1) y(end,2) y(end,3) y(end,4) y(end,5) y(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt);  
       end
       if solver_type == 2;
        [T1,Y1] = ode23s(@Statespace3dof2excited,[start_time:inc:end_time],[y(end,1) y(end,2) y(end,3) y(end,4) y(end,5) y(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end
       if solver_type == 3;
        [T1,Y1] = ode23(@Statespace3dof2excited,[start_time:inc:end_time],[y(end,1) y(end,2) y(end,3) y(end,4) y(end,5) y(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); ; 
       end   
       if solver_type == 4;
         [T1,Y1] = ode45(@Statespace3dof2excited,[start_time:inc:end_time],[y(end,1) y(end,2) y(end,3) y(end,4) y(end,5) y(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); ; 
       end       
       if solver_type == 5;
        [T1,Y1] = ode113(@Statespace3dof2excited,[start_time:inc:end_time],[y(end,1) y(end,2) y(end,3) y(end,4) y(end,5) y(end,6)],SolverOptions,r,L,k,m,c1,c2,c3,Fh,Fv,Ft,Wh,Wv,Wt); 
       end    
       t = [t;T1];
       y = [y;Y1];
    end
end


      