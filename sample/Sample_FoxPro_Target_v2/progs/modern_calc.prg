* Modern Tax Calculation Module
FUNCTION CalculateTax(tnAmount, tcState)
    LOCAL lnRate
    DO CASE
        CASE tcState = 'NY'
            lnRate = 0.08875
        CASE tcState = 'CA'
            lnRate = 0.0725
        OTHERWISE
            lnRate = 0.06
    ENDCASE
    RETURN ROUND(tnAmount * lnRate, 2)
ENDFUNC
