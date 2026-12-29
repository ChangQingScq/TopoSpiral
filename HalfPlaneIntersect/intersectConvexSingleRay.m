function I = intersectConvexSingleRay(P, R0, D)
    % P: n×2 凸包端点
    % R0, D: 1×2 射线起点和方向向量
    % I: n×2 交点坐标，无交点为 NaN

    P1 = P;
    P2 = circshift(P,1,1);

    n = size(P1, 1);
    I = R0;

    nD = vecnorm(D,2,2);
    if nD < eps
        return;
    end
    s = P2 - P1;   % n×2 线段向量
    r0 = R0(:);    % 2×1 射线起点
    d = D(:);      % 2×1 射线方向向量

    for i = 1:n
        M = [s(i,1), -d(1);
             s(i,2), -d(2)];
        b = r0 - P1(i,:)';
        
        detM = M(1,1)*M(2,2) - M(1,2)*M(2,1);
        abs_det_m = abs(detM);
        if abs_det_m < eps
            % 平行或共线，跳过
            continue
        end

        TU = M \ b;
        t = TU(1);
        u = TU(2);

        if t >= 0 && t <= 1 && u >= 0
            I = P1(i,:) + t * s(i,:);
            return;
        end
    end
end


