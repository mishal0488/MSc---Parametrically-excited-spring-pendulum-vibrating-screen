%A custom function to call the butter and filtftil function
%srate = sampling rate
%order = order of the butterworth filter
%data = data to be filtered
%A = filtered data
function A = ButterF(srate,order,data)
    Fc = 1/1200; %cut off frequency
    [b1 a1] = butter(order,Fc,'high'); 
    A = filtfilt(b1,a1,data);
end