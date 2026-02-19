function plotCH(orders, plotPolar)
% 
% plots circular harmonics order
% used to debug and better understand fromCH
% 

% init
if(nargin < 2); plotPolar = true; end
azim = (0:359).';

% init plot
lgdStr = {};
if( plotPolar )
    h = polarplot(0, 0, 'handlevisibility', 'off');
else
    plot(0, 0, 'handlevisibility', 'off');
end
hold on,

% loop over orders
for iOrder = 1:length(orders)
    
    % init locals
    order = orders(iOrder);
    
    % loop over sub orders (cos / sin)
    for j = 1:2

        % default order
        coefs = zeros(order+1, 1);
        coefs(order+1) = 0.5 * (j == 1) + 0.5j * (j == 2);
        
        % 0th order only real
        if( order == 0  && j == 2 ); continue; end
        if( order == 0  && j == 1 ); coefs(order+1) = 1; end

        % project to circ harm
        mproj = circharm.fromCH(coefs, azim);

        % plot
        if( plotPolar )
            polarplot(deg2rad(azim), abs(mproj))
        else
            plot(azim, mproj);
        end

        % format plot
        lgdStr{end+1} = sprintf('order %d, %d', order, j);

    end
end

% format plot
hold off,
legend(lgdStr);
if( plotPolar )
    title('absolute value');
    set(gca, 'ThetaZeroLocation', 'top');
else
    xlabel('azimuth (deg)'); ylabel('amplitude');
end
