function [VTEC, ATEC] = KaleTECread (data,data_atm )

    atm_data = data_atm.data(2:end,2:end);
    ATEC = atm_data(:)';
    VTEC = data(:,2);
    VTEC = resample(VTEC,2880,size(VTEC,1));
    
    VTEC (find(VTEC == 999.99))=NaN;

end