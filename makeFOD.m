function FOD = makeFOD(event_space);

framesize = 2^numel(event_space)-1;

enum_dec = (1:framesize)';

enum_char = dec2bin(enum_dec);
enum_cell = num2cell(enum_char);
enum_bool = cellfun(@str2num,enum_cell);

% Sorting the FOD, single events show first
temp = sortrows([sum(enum_bool,2) enum_bool]);

[multiplicity,enum_bool] = deal(temp(:,1),temp(:,2:end));

possibilities = cell(framesize,1);
delim = ',';
for k = 1:numel(possibilities)
    possibilities(k) = join(event_space(find(enum_bool(k,:))),delim);
end

% Make FOD
VarNames = {'BooleanRepresentation','Multiplicity'};
tbl = table(enum_bool,multiplicity,...
    'VariableNames',VarNames,...
    'RowNames',possibilities);
FOD.basicsize = numel(event_space);
FOD.size = framesize;
FOD.focal = possibilities;
FOD.multiplicity = multiplicity;
FOD.bool = enum_bool;
FOD.tbl = tbl;
end