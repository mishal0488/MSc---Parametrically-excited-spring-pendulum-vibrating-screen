% A custom function to perform FFT
% srate = sampling rate
% t = column vector of the time
% S = data

function [freq,amp] = FastFt(srate,t,S);
Nyquist = 0.5*1/srate;
npnts = size(t);
npnts = npnts(1);
X = fft(S);
amp = (2*abs(X))/npnts;
freq = linspace(0,Nyquist,floor(npnts/2+1));
amp = amp(1:length(freq));
end 