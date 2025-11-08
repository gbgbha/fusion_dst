function [m_unnormalized, conflict] = combineBMA(varargin);

frame = varargin{1}; % <-- current FOD
m_in = varargin{2}; % <-- two opinions
m1 = m_in(:,1); % <-- opinion 1
m2 = m_in(:,2);% <-- opinion 2

cross_opinion = m1*m2'; % <-- tabulated method
cross_bit = zeros(frame.size,frame.size,frame.basicsize);
temp = shiftdim(cross_bit,1);

cross_idx = cell(frame.size);
for k = 1:frame.size
    temp(:,:,k) = bitand(frame.bool(k,:),frame.bool);
    cross_idx(:,k) = cellstr(num2str(temp(:,:,k)));
end

cross_idx = cellfun(@bin2dec,cross_idx); % corresponds to color-coded table

conflict = sum(cross_opinion(~cross_idx),'all');
m_unnormalized = zeros(1,frame.size)';

for k = 1:frame.size
    m_unnormalized(k) =  sum(cross_opinion(cross_idx==k),'all');
end
if numel(varargin) == 3
    if  varargin{3} == 'normalized'
        m_unnormalized = m_unnormalized/(1-conflict);
    else
        error('Unexpected argument!');
    end
end

end