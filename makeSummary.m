function makeSummary(inquiry)

idx_pos = find(FOD.bool(:,3));
[idx_belief,idx_uncertain] = deal(idx_pos(1),idx_pos(2:end));
idx_disbelief = find(~FOD.bool(:,3));

BMA_for = sum(BMA_1(idx_belief));
BMA_against = sum(BMA_1(idx_disbelief));
BMA_unsure = sum(BMA_1(idx_uncertain));

BMA_summary = [ sum(BMA_1(idx_belief));...
                sum(BMA_1(idx_disbelief));...
                sum(BMA_1(idx_uncertain)) ];
summary = ["Belief";"Disbelief";"Uncertain"];

end