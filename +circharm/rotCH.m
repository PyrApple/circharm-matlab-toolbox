function coefs_rot = rotCH(coefs, alpha)
% 
% rotate circular harmonic coefficients by alpha degrees.
%
% coefs_rot = rotCH(coefs, alpha)
% 
% coefs: ch coefficients, ordered 0:N (only positive part)
% alpha: angle in degree
% 
% coefs_rot: rotated ch coefficients, ordered 0:N (only positive part)

% init locals
order = size(coefs, 1) - 1;

alpha_rad = deg2rad(alpha);
m = (0:order).';
coefs_rot = coefs .* exp(-1j * m * alpha_rad);