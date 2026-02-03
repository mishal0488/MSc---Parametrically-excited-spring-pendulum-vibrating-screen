function [P1 F1 P2 F2 P3 F3] = PSD(srate,ax,ay,az)
  
Nx = length(ax);
nsc = floor(Nx/4);
Nfft = srate*100;
[P1,F1]=pwelch(ax,hamming(nsc),0,Nfft,srate);
[P2,F2]=pwelch(ay,hamming(nsc),0,Nfft,srate);
[P3,F3]=pwelch(az,hamming(nsc),0,Nfft,srate);

end