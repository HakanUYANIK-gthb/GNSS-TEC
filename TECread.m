function [VTEC, ATEC] = TECread (data,data_atm )

    atm_data = data_atm.data(2:end,2:end);
    ATEC = atm_data(:)';
    textdata = data.textdata;
    for i = 15:length(textdata)
        VTEC (i-14) = str2double(textdata(i,2));
    end
    VTEC (find(VTEC == 999.99))=NaN;

end