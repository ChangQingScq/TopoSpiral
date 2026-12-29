function [dequeH, dequeIntersec] = halfplane_convex_intersection(H, INF_val)
% 输入：H为N×4矩阵，每行为[x, y, a, b]表示一条直线的坐标(x, y)和方向(a, b)
% 输出：dequeIntersec为M×2凸包点集，逆时针排序。无解返回[]，开集返回坐标含INF的点。
% see https://cp-algorithms.com/geometry/halfplane-intersection.html


INF = INF_val;
eps = 1e-9;

infBox = [-INF -INF 1 0
           INF -INF 0 1
           INF  INF -1 0
          -INF  INF 0 -1];
H = [H; infBox];
halfPlaneAngle = atan2(H(:, 4), H(:, 3));
[~,sortIdx] = sort(halfPlaneAngle);
halfPlaneAngle = halfPlaneAngle(sortIdx, :);
H  = H(sortIdx, :);

%%
dequeH = [];
len = 0;
for planeIdx = 1:size(H, 1)
    while len > 1
        L = [dequeH(len, :); dequeH(len-1, :)];
        [intersectPt, ~] = line_intersection(L);
        out = cross([H(planeIdx, 3:4), 0], [intersectPt - H(planeIdx, 1:2), 0]);
        out = out(3);
        if out < -eps % 交点在当前半面右侧
            dequeH(end, :) = [];
            len = len - 1;
        else
            break;
        end
    end
    while len > 1
        L = [dequeH(1, :);dequeH(2, :)];
        [intersectPt, ~] = line_intersection(L);
        out = cross([H(planeIdx, 3:4), 0], [intersectPt - H(planeIdx, 1:2), 0]);
        out = out(3);
        if out < -eps % 交点在当前半面右侧
            dequeH(1, :) = [];
            len = len - 1;
        else
            break;
        end
    end

    if len > 0 && abs(H(planeIdx, 3)*dequeH(len, 4) - H(planeIdx, 4)*dequeH(len, 3)) < eps
        if dot(H(planeIdx, 3:4), dequeH(len, 3:4)) < 0
            dequeH = [];
            dequeIntersec = [];
            return;
        end
        out = cross([H(planeIdx, 3:4), 0],[dequeH(len, 1:2) - H(planeIdx, 1:2), 0]);
        out = out(3);
        if out < -eps
            dequeH(end, :) = [];
            len = len - 1;
        else
            continue;
        end
    end
    dequeH(end+1,:) = H(planeIdx,:);
    len = len + 1;
end
%%
while len > 2
    L = [dequeH(len-1, :);dequeH(len, :)];
    [intersectPt, ~] = line_intersection(L);
    out = cross([dequeH(1, 3:4), 0], [intersectPt - dequeH(1, 1:2), 0]);
    out = out(3);
    if out < -eps % 交点在当前半面右侧
        dequeH(end, :) = [];
        len = len - 1;
    else
        break;
    end
end
while len > 2
    L = [dequeH(1, :);dequeH(2, :)];
    [intersectPt, ~] = line_intersection(L);
    out = cross([dequeH(len, 3:4), 0], [intersectPt - dequeH(len, 1:2), 0]);
    out = out(3);
    if out < -eps % 交点在当前半面右侧
        dequeH(1, :) = [];
        len = len - 1;
    else
        break;
    end
end

if len < 3
    dequeH = [];
    dequeIntersec = [];
    return;
end

dequeIntersec = zeros(len, 2);
for idx = 1 : len - 1
    L = [dequeH(idx, :);dequeH(idx + 1, :)];
    [intersectPt, ~] = line_intersection(L);
    dequeIntersec(idx, :) = intersectPt;
end
L = [dequeH(len, :);dequeH(1, :)];
[intersectPt, ~] = line_intersection(L);
dequeIntersec(end, :) = intersectPt;
