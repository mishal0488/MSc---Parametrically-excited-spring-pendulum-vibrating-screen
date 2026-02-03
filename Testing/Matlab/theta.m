data0 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\10.CSV");
ax0 = data0(:,1)*9.81;
ay0 = data0(:,2)*9.81;
az0 = data0(:,3)*9.81;
gx0  = data0(:,4);
gy0 = data0(:,5);
gz0 = data0(:,6);
t0 = data0(:,7);

data1 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\11.CSV");
ax1 = data1(:,1)*9.81;
ay1 = data1(:,2)*9.81;
az1 = data1(:,3)*9.81;
gx1  = data1(:,4);
gy1 = data1(:,5);
gz1 = data1(:,6);
t1 = data1(:,7);

data2 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\12.CSV");
ax2 = data2(:,1)*9.81;
ay2 = data2(:,2)*9.81;
az2 = data2(:,3)*9.81;
gx2  = data2(:,4);
gy2 = data2(:,5);
gz2 = data2(:,6);
t2 = data2(:,7);

data3 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\13.CSV");
ax3 = data3(:,1)*9.81;
ay3 = data3(:,2)*9.81;
az3 = data3(:,3)*9.81;
gx3  = data3(:,4);
gy3 = data3(:,5);
gz3 = data3(:,6);
t3 = data3(:,7);

data4 = dlmread("C:\Users\misha\Desktop\Masters reasearch component\Research component\Testing\Theta\14.CSV");
ax4 = data4(:,1)*9.81;
ay4 = data4(:,2)*9.81;
az4 = data4(:,3)*9.81;
gx4  = data4(:,4);
gy4 = data4(:,5);
gz4 = data4(:,6);
t4 = data4(:,7);

figure(1)
hold on
subplot(5,1,1);
hold on
plot(t0,gx0);
title("Recording 1 (RX)")
xlabel("Time in seconds");
ylabel("deg/s");
subplot(5,1,2);
hold on
plot(t1,gx1);
title("Recording 2 (RX)")
xlabel("Time in seconds");
ylabel("deg/s");
subplot(5,1,3);
hold on
plot(t2,gx2);
title("Recording 3 (RX)")
xlabel("Time in seconds");
ylabel("deg/s");
subplot(5,1,4);
hold on
plot(t3,gx3);
title("Recording 4 (RX)")
xlabel("Time in seconds");
ylabel("deg/s");
subplot(5,1,5);
hold on
plot(t4,gx4);
title("Recording 5 (RX)")
xlabel("Time in seconds");
ylabel("deg/s");
hold off


figure(2)
hold on
[P1 F1 P2 F2 P3 F3] = PSD(1200,gx0,gy0,gz0);
L1 = plot(F1,P1);
[P1 F1 P2 F2 P3 F3] = PSD(1200,gx1,gy1,gz1);
L2 = plot(F1,P1)
[P1 F1 P2 F2 P3 F3] = PSD(1200,gx2,gy2,gz2);
L3 = plot(F1,P1);
[P1 F1 P2 F2 P3 F3] = PSD(1200,gx3,gy3,gz3);
L4 = plot(F1,P1);
[P1 F1 P2 F2 P3 F3] = PSD(1200,gx4,gy4,gz4);
L5 = plot(F1,P1);
legend([L1 L2 L3 L4 L5],'Recording 1','Recording 2','Recording 3','Recording 4','Recording 5');
title('Welch Power Spectral Density Estimate (RX)')
xlabel('Frequency in Hz');
ylabel('Power/Frequency');