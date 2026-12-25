function A = overlapCircleSquare(c, a, r, theta0)
%OVERLAPCIRCLESQUARE  Exact overlap area of a circle and a square.
%
%   A = overlapCircleSquare(c, a, r)
%   A = overlapCircleSquare(c, a, r, theta0)
%
%   Inputs
%     c      : [xc, yc], position of the circle center
%     a      : edge length of the square (centered at the origin)
%     r      : radius of the circle
%     theta0 : (optional) rotation angle of the square, in radians.
%              Default 0 -> axis-aligned square [-a/2, a/2] x [-a/2, a/2].
%
%   Output
%     A      : overlap area
%
%   Method: the square is split into 4 triangles (circle center, V_i, V_i+1).
%   The signed area of each triangle intersected with the circle is computed
%   exactly (straight pieces inside the circle contribute triangle area,
%   pieces outside contribute circular-sector area), and the results are summed.

if nargin < 4, theta0 = 0; end
if r <= 0 || a <= 0
    A = 0;
    return;
end

% Square vertices (counter-clockwise). Circumradius = a/sqrt(2),
% first vertex at 45 deg so theta0 = 0 gives an axis-aligned square.
R   = a / sqrt(2);
ang = theta0 + pi/4 + (0:3) * pi/2;
V = [R*cos(ang(:)), R*sin(ang(:))];
V = V - [c(1), c(2)];          % shift so the circle center is at the origin

A = 0;
for i = 1:4
    P = V(i, :);
    Q = V(mod(i, 4) + 1, :);
    A = A + triCircleArea(P, Q, r);
end
A = abs(A);
end


function s = triCircleArea(P, Q, r)
% Signed area of the intersection of the circle (origin, radius r)
% with the triangle (origin, P, Q).

d  = Q - P;
qa = d(1)^2 + d(2)^2;
if qa < eps
    s = 0;
    return;
end
qb = 2 * (P(1)*d(1) + P(2)*d(2));
qc = P(1)^2 + P(2)^2 - r^2;
disc = qb^2 - 4*qa*qc;

% Parameters t in [0,1] where segment P->Q crosses the circle
t = [0, 1];
if disc > 0
    sq = sqrt(disc);
    t1 = (-qb - sq) / (2*qa);
    t2 = (-qb + sq) / (2*qa);
    t = [0, t1(t1 > 0 & t1 < 1), t2(t2 > 0 & t2 < 1), 1];
end

s = 0;
for k = 1:numel(t) - 1
    X = P + t(k)   * d;
    Y = P + t(k+1) * d;
    M = (X + Y) / 2;
    cr = X(1)*Y(2) - X(2)*Y(1);
    if M(1)^2 + M(2)^2 <= r^2
        s = s + 0.5 * cr;                              % straight piece inside circle
    else
        dt = X(1)*Y(1) + X(2)*Y(2);
        s = s + 0.5 * r^2 * atan2(cr, dt);             % arc (sector) piece
    end
end
end