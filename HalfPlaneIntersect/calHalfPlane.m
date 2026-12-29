function[bisectorH] = calHalfPlane(v, ordered_ring)
% v nx2 matrix
% ordered_ring n cell

bisectorH = {};
for ringIdx = 1 : length(ordered_ring)
    pt = ordered_ring{ringIdx};
    H = [];
    if ringIdx == pt(1)
        for ptIdx = 2 : size(pt, 1) - 1
            E1 = v(pt(1), :) - v(pt(ptIdx), :);
            E2 = v(pt(ptIdx + 1), :) - v(pt(ptIdx), :);
            bisector1 = E1./vecnorm(E1, 2, 2) + E2./vecnorm(E2, 2, 2);
            E3 = v(pt(1), :) - v(pt(ptIdx + 1), :);
            E4 = v(pt(ptIdx), :) - v(pt(ptIdx + 1), :);
            bisector2 = E3./vecnorm(E3, 2, 2) + E4./vecnorm(E4, 2, 2);
            H(end+1:end+2, :) = [v(pt(ptIdx), :), bisector1; v(pt(ptIdx + 1), :), -bisector2];
        end
    else
        pt = [pt; pt(1)];
        for ptIdx = 1 : size(pt, 1) - 1
            center = v(ringIdx, :);
            E1 = center - v(pt(ptIdx), :);
            E2 = v(pt(ptIdx + 1), :) - v(pt(ptIdx), :);
            bisector1 = E1./vecnorm(E1, 2, 2) + E2./vecnorm(E2, 2, 2);
            E3 = center - v(pt(ptIdx + 1), :);
            E4 = v(pt(ptIdx), :) - v(pt(ptIdx + 1), :);
            bisector2 = E3./vecnorm(E3, 2, 2) + E4./vecnorm(E4, 2, 2);
            H(end+1:end+2, :) = [v(pt(ptIdx), :), bisector1; v(pt(ptIdx + 1), :), -bisector2];
        end
    end
    bisectorH{ringIdx} = H;
end