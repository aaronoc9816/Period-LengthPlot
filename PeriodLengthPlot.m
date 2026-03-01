clear all;clc;clf

data=readtable('PendulumData');

appperiod=table2array(data(2:end,1:5));
applength=table2array(data(2:end,6:10));

measuredperiod=table2array(data(2:end,13:17));

meanappT=mean(appperiod,2);
meanappl=mean(applength,2);
meanmeasuredT=mean(measuredperiod,2);
measuredlength=table2array(data(2:end,12));

figure(1)
hold on
errorbar(meanappl,meanappT.^2,0.01,'ko','MarkerFaceColor','blue')
errorbar(measuredlength,meanmeasuredT.^2,0.01,'ko','MarkerFaceColor','red')

grid on

ax=gca;

ax.XAxisLocation='origin';
ax.YAxisLocation='origin';

set(gca,'FontSize',20)
grid on

xlabel('Length(m)')
ylabel('Period^2(s^2)')
title('Period^2 vs Length')

p1=polyfit(meanappl,meanappT.^2,1);
appfit=polyval(p1,meanappl);

p2=polyfit(measuredlength,meanmeasuredT.^2,1);
measuredfit=polyval(p2,measuredlength);

plot(meanappl,appfit,'b-','LineWidth',2)
plot(measuredlength,measuredfit,'r--','LineWidth',2)

legend('','','','','','','','','','','','','Fitted Plot(App)','Fitted Plot(Measured)','Location','northwest')

fprintf('Gradient of App plot: %.5f \n',p1(1))
fprintf('Gradient of Measured plot: %.5f \n',p2(1))


figure(2)

resapp=meanappT.^2-appfit;
resmeasured=meanmeasuredT.^2-measuredfit;

hold on
plot(meanappT,resapp,'ko','MarkerFaceColor','b')
plot(meanmeasuredT,resmeasured,'ko','MarkerFaceColor','r')
yline(0,'k--')

xlabel('Fitted Values')
ylabel('Residuals')
title('Residuals')

grid on
set(gca,'FontSize',20);

legend('Residuals(App)','Residuals(Measured)','')

