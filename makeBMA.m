function bma = makeBMA(frame,opinion)

bma = zeros(frame.size,size(opinion,1));

for j = 1:size(opinion,1)
    [focal, mass] = deal(opinion{j,1},opinion{j,2});
    idx_focal = zeros(numel(focal),1)';
    for k = 1:numel(focal)
        idx_focal(k) = find(strcmp(focal(k),frame.focal));
    end
    % retrieve target
    target = logical(sum(frame.bool(idx_focal,:),1));
%     idx_bma = find(~any(target-frame.bool,2));
    bma(~any(target - frame.bool,2),j) = mass;
end

bma = sum(bma,2);
end