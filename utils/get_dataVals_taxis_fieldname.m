function taxis_fieldname = get_dataVals_taxis_fieldname(data_fieldname)
% Takes in a cell array of dataVals field names and returns the names of
% corresponding time axis fields in dataVals. Designed to work for
% get_fdataByTrial or other functions which use get_fs_from_taxis
%
% Sample use case:
% toTrack = {'f0' 'f1' 'f2'}; % dataVals field with data
% taxis_fieldname = get_taxis_from_fieldname(toTrack);
%   % OUTPUT taxis_fieldname assigned: {'pitch_taxis', 'ftrack_taxis', 'ftrack_taxis'}
% for i = 1:length(toTrack)
%     fs(i) = get_fs_from_taxis(dataVals(1).(taxis_fieldname{i});
% end

if nargin < 1 || isempty(data_fieldname)
    warning('Input argument data_fieldname should be a cell array.');
    return;
end

taxis_fieldname = cell(1, length(data_fieldname));
for i = 1:length(data_fieldname)
    switch data_fieldname{i}
        case 'f0'
            taxis_fieldname{i} = 'pitch_taxis';
        case {'f1' 'f2' 'f3' 'f4'}
            taxis_fieldname{i} = 'ftrack_taxis';
        case 'int'
            taxis_fieldname{i} = 'ampl_taxis';
        otherwise
            warning('For fieldname `%s`, no taxis fieldname defined.', data_fieldname{i});
    end
end

end %EOF
