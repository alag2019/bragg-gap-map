n1 = 3; n2 = 1.5; f = n2/(n1+n2); g = bragg_gaps(n1,n2,f,inf,4);         % quarter-wave stack
assert(abs(g(1,4)-4/pi*asin((n1-n2)/(n1+n2))) < 1e-9,'quarter-wave gap width'); assert(g(2,4) < 1e-6,'even gap of a quarter-wave stack closes');
rng(2);                                                                  % edges against a fine scan of the Bloch relation
for k = 1:4
    n = 1+3*rand(1,2); u = 0.1+0.8*rand; g = bragg_gaps(n(1),n(2),u,inf,3); x = linspace(0,g(3,3)*1.02,400001); a = 2*pi*n(1)*u*x; b = 2*pi*n(2)*(1-u)*x;
    h = cos(a).*cos(b)-0.5*(n(1)/n(2)+n(2)/n(1))*sin(a).*sin(b); s = diff(abs(h) > 1+1e-12); e = x([false s ~= 0]); r = sort(reshape(g(g(:,4) > 1e-4,2:3),1,[]));
    e = e(e < g(3,3)*1.001); assert(numel(e) >= numel(r) && all(arrayfun(@(q) min(abs(e-q)) < 2e-5,r)),'scan');
end
g = bragg_gaps(2,2,0.3,inf,2); assert(max(g(:,4)) < 1e-6 && abs(g(1,2)-0.25) < 1e-9,'no contrast'); assert(abs(2.208-pockels_index(2.208,30.8e-12,1e6)-1.6577e-4) < 1e-8,'Pockels');
disp('PASS bragg-gap-map');
