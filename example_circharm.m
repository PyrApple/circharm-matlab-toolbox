% define pattern
azim = (0:359)';
m = ( (1+cos(deg2rad(azim-90*rand(1)))) / 2).^8 + ( (1+cos(deg2rad(azim+110*rand(1)))) / 2).^8;

% project to circular harmonics
order = 4;
coefs = circharm.toCH(m, azim, order);

% rotate 
coefs = circharm.rotCH(coefs, 90);

% back to circular pattern
mproj = circharm.fromCH(coefs, azim);

% correlate
alpha = 110; step = 1;
[peaks, lags] = circharm.circxcorr(m, mproj);

% realign
[peak, id] = max(peaks); angle = lags(id);
mproj2 = circshift(mproj, angle);

% plot
lgdStr = {};
polarplot(deg2rad(azim), m, '-'); lgdStr{end+1} = 'original';
hold on
polarplot(deg2rad(azim), mproj, '--'); lgdStr{end+1} = 'projected rotated';
polarplot(deg2rad(azim), mproj2, '--'); lgdStr{end+1} = 'projected realigned';
hold off

% format plot
legend(lgdStr);
set(gca, 'ThetaZeroLocation', 'top');
set(gca, 'fontsize', 12);

% plot circular harmonics (for debug)
plotPolar = true; orders = [0 2];
circharm.plotCH(orders, plotPolar);