function m = fromCH(coefs, azim)
% 
% reconstruct circular pattern from circular harmonic coefficients.
%
% m = fromCH(coefs, azim)
% 
% coefs: ch coefficients, ordered 0:N (only positive part)
% azim: azimuth angles required, in degrees
% m: reconstructed circular pattern

% init locals
order = size(coefs, 1) - 1;

% recreate left part of the spectrum
coefs = [flipud(conj(coefs(2:end, :))); coefs];

% shape grid
azim = wrapTo360(azim);
azim_rad = deg2rad(azim);

% create projection matrix
m_idx = -order:order;
A = exp(1j * (azim_rad * m_idx));

% project
m = A * coefs;

% ensure real (should be anyway)
m = real(m);