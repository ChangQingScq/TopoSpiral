function [intersection, parallel] = line_intersection(L)
% L: 2x4 matrix: [x1 y1 u1 v1; x2 y2 u2 v2]
% Output:
%   - If intersect: 2x1 point, parallelIdx = 0
%   - If parallel parallelIdx = 1

intersection = [];
parallel = 0;
% 提取数据
x1 = L(1,1:2)'; u1 = L(1,3:4)';
x2 = L(2,1:2)'; u2 = L(2,3:4)';

% 向量差
w = x2 - x1;

% 计算叉积判断是否平行
cross_uv = u1(1)*u2(2) - u1(2)*u2(1);

if abs(cross_uv) < 1e-9
    % 平行情况
    parallel = 1
    return;
end

% 不平行，计算交点
s = (w(1)*u2(2) - w(2)*u2(1)) / cross_uv;
intersection = x1 + s * u1;
intersection = intersection';
end