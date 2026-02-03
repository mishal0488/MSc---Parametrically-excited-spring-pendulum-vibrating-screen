function [dx dy dz ax_new ay_new az_new] = ACDisp(t,ax,ay,az,srate,order)
  
Fc = 1/(srate/2); %cut off frequency

[b1 a1] = butter(order,Fc,'high'); 
ax_new = filtfilt(b1,a1,ax);
vx = cumtrapz(t,ax_new); %velocity
vx_new = filtfilt(b1,a1,vx);
dx = cumtrapz(t,vx_new); %displacement
dx = filtfilt(b1,a1,dx); 


ay_new = filtfilt(b1,a1,ay);
vy = cumtrapz(t,ay_new); %velocity
vy_new = filtfilt(b1,a1,vy);
dy = cumtrapz(t,vy_new); %displacement
dy = filtfilt(b1,a1,dy);

az_new = filtfilt(b1,a1,az);
vz = cumtrapz(t,az_new); %velocity
vz_new = filtfilt(b1,a1,vz);
dz = cumtrapz(t,vz_new); %displacement
dz = filtfilt(b1,a1,dz);

end