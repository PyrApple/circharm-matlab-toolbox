function [peaks, lags] = circxcorr(a, b, range, step)

% args
if( nargin < 4 ); step = 1; end
if( nargin < 3 ); range = [-180 180]; end

% normalize
% na = norm(a); nb = norm(b);
% a = a/na; b = b/nb;

% normalise
a = a - mean(a); a = a / norm(a);
b = b - mean(b); b = b / norm(b);

% init
peaks = [];
lags = [];

% loop over lag angles
count = 1;
for alpha = range(1):step:range(2)

    % circular shift
    bshift = circshift(b, alpha);

    % multiply
    peaks(count) = (a.') * bshift;
    lags(count) = alpha;

    % incr. loop count
    count = count + 1;

end

peaks = peaks / sqrt(sum(a.^2)) * sqrt(sum(b.^2));