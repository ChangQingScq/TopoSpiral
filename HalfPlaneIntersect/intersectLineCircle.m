function [P1, P2] = intersectLineCircle(r, rMove, L)
% L: n×4，每行 [x, y, u, v]
% 返回两个交点：P1 是正向交点（t ≥ 0），P2 是反向交点（t < 0）

x0 = L(:,1);
y0 = L(:,2);
u  = L(:,3);
v  = L(:,4);

A = u.^2 + v.^2;
B = 2 .* (x0 .* u + y0 .* v);
C = x0.^2 + y0.^2 - r^2;

sqrtDelta = sqrt(B.^2 - 4 .* A .* C);
t1 = (-B + sqrtDelta) ./ (2 .* A);
t2 = (-B - sqrtDelta) ./ (2 .* A);

Q1 = [x0 + t1 .* u, y0 + t1 .* v];  % 点1
Q2 = [x0 + t2 .* u, y0 + t2 .* v];  % 点2

if rMove > 0
    % 判断 t1 是否正向
    isT1Forward = t1 >= 0;
else
    isT1Forward = t1 < t2;
end


% 分配结果：P1 正向，P2 反向
P1 = Q1;  % 初始化
P2 = Q2;
P1(~isT1Forward, :) = Q2(~isT1Forward, :);
P2(~isT1Forward, :) = Q1(~isT1Forward, :);

end