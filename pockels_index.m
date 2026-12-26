function n = pockels_index(n0,r,E)
%POCKELS_INDEX  Index of an electro-optic crystal: n0 - n0^3*r*E/2 (r m/V, E V/m).
n = n0-0.5*n0^3*r*E;
end
