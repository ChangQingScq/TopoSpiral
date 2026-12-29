function [dequeIntersecCell] = pointConvexIterArea(f, vCSM, ordered_ring)

%% bisectorH{} 点迭代不可越过的有效半平面
[bisectorH] = calHalfPlane([real(vCSM)',imag(vCSM)'], ordered_ring);

%%
INF_val = max(vecnorm(vCSM, 2, 2)) * 1.2;
dequeIntersecCell = {};
for idx = 1:length(bisectorH)
    [~, dequeIntersec] = halfplane_convex_intersection(bisectorH{idx}, INF_val);
    dequeIntersecCell{idx} = dequeIntersec;
end

%% debug print
% hold on
% xlim([-1.1, 1.1]);
% ylim([-1.1, 1.1]);
% figure(1)
% hold on
% for vIdx = 16:2:20
%     f_temp = f(ordered_ring{vIdx}, :);
%     t_TR = triangulation(f_temp, [real(vCSM)',imag(vCSM)']);
%     triplot(t_TR);
%     pt = bisectorH{vIdx};
%     plot(pt(:,1), pt(:,2),'*')
%     quiver(pt(:,1), pt(:,2), pt(:,3), pt(:,4),2);
% end

% for vIdx = 16:2:20
%     plg = polygon(dequeIntersecCell{vIdx}(:,1), dequeIntersecCell{vIdx}(:,2));
%     plot(plg);
% end






