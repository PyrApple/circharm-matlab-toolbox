function coefs = toCH(m, azim, order)
% 
% project circular pattern onto spherical harmonics
% 
% coefs = toCH(m, azim, order)
% 
% m: circular pattern, vector or matrix (azim x time)
% azim: azimuth angles in degrees
% order: circular harmonics order
% 
% coefs: ch coefficients, ordered 0:N (only positive part)

% shape grid
azim = wrapTo360(azim);
azim_rad = deg2rad(azim);

% design matrix for circular harmonics
% basis: exp(+j*m_idx*phi), with m_idx = -N..N
m_idx = (-order:order);
A = exp(1j * (azim_rad * m_idx));

% get least squares coefficients
coefs = A \ m;

% % reconstruction (optional output)
% m_rec = A * coefs;

% remove left part of coefficients
% (expecting symetry as we're only dealing with real-valued patterns)
n = size(coefs, 1);
coefs = coefs((n+1)/2:end, :);