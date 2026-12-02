* LOCAL CLASS
****************************************************

CLASS ResultsTable DEFINATION.
    PUBLIC SECTION.

        DATA:
            result_1            TYPE I,                 *   First Result.
            result_2            TYPE I,                 *   Second one.
            highest_result      TYPE I,                 *   Comparing result_1 and result_2, given the highest one between them.
            lowest_result       TYPE I,                 *   Comparing either result_1 and result_2, given the lowest one between them.
            average             TYPE p  DECIMALS 3,     *   The average of either sum of result_1 and result_2.
            status              TYPE abap_bool.         *   If average >= 6, then status stores 'true', else false.

    PROTECTED SECTION.
    PRIVATE SECTION.

ENDCLASS.

CLASS ResultsTable IMPLEMENTATION.
ENDCLASS.
