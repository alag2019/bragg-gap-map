function g = bragg_gaps(n1,n2,fill,fmax,ngap)
%BRAGG_GAPS  Band gaps of a two-layer periodic stack at normal incidence.
%   n1 index of the layer of width fill*a, n2 index of the rest
%   g rows: [order m, lower edge, upper edge, width/midgap], frequencies a/lambda
%   Edges are the roots of the exact Bloch relation cos(K*a) = +-1.
if nargin < 5, ngap = 6; end
a = n1*fill; b = n2*(1-fill); q = 0.5*(n1/n2+n2/n1); h = @(f) cos(2*pi*f*a).*cos(2*pi*f*b)-q*sin(2*pi*f*a).*sin(2*pi*f*b);
g = zeros(0,4); s = a+b;
for m = 1:ngap
    % At the zone edge cos(Ka) = (-1)^m factorises into two tangent equations.
    e1 = @(f) edge1(f,a,b,n1,n2,m); e2 = @(f) edge2(f,a,b,n1,n2,m); c = m/(2*s); w = 1/(4*s);
    r = sort([fzero(e1,[c-w*0.999999 c+w*0.999999]) fzero(e2,[c-w*0.999999 c+w*0.999999])]);
    if r(2) > fmax, break; end
    assert(max(abs(h(r)-(-1)^m)) < 1e-6,'edge check'); g(end+1,:) = [m r 2*diff(r)/sum(r)]; %#ok<AGROW>
end
end
function y = edge1(f,a,b,n1,n2,m)     % standing wave symmetric in layer 1
y = parity(pi*f*a,pi*f*b,n1,n2,m,0);
end
function y = edge2(f,a,b,n1,n2,m)     % standing wave antisymmetric in layer 1
y = parity(pi*f*a,pi*f*b,n1,n2,m,1);
end
function y = parity(A,B,n1,n2,m,anti)
if anti, [n1,n2] = deal(n2,n1); end                    % exchanging the roles of E and H
if mod(m,2), y = n1*sin(A)*sin(B)-n2*cos(A)*cos(B); else, y = n1*sin(A)*cos(B)+n2*cos(A)*sin(B); end
end
