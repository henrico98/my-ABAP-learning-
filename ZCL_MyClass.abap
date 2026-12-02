*--------------------------------------------------------------------------------------*
*  >> Client.......:  NaN		                                                           *    
*  >> Program......:  zcl_MyClass                                                      *
*  >> Description..:  Automatic calculator for results and averages                    *                                                 
*                                                                                      *
*  >> Modification:                                                                    *       
*   Date       | By             |                                                      *
*   11/27/2026 |  Henrico Avila |                                                      *                       
*--------------------------------------------------------------------------------------*

CLASS zcl_MyClass DEFINITION.
    PUBLIC
    FINAL
    CLASS PUBLIC.

    PUBLIC SECTION.
        INTERFACES if_oo_adt_classrun.
    PROTECTED SECTION.
    PRIVATE SECTION.
ENDCLASS.

CLASS zcl_MyClass IMPLEMENTATION.

    METHOD if_oo_adt_classrun~main.

        DATA connection TYPE REF TO ResultsTable.             
        DATA ClassMates TYPE TABLE OF REF TO ResultsTable.    

        DATA(random) = cl_abap_random=>create( ).              

    DO 10 TIMES.
        connection  =  NEW #( ).  

            connection->result_1        =   random->intinrange( low  = 0 high = 10 ).    
            connection->result_2        =   random->intinrange( low  = 0 high = 10 ).   

            IF connection->result_1 > connection->result_2.
                connection->highest_result  =   connection->result_1.
                connection->lowest_result   =   connection->result_2.
            ELSE.
                connection->highest_result  =   connection->result_2.
                connection->lowest_result   =   connection->result_1.
            ENDIF.

            connection->average             =   ( connection->result_1 + connection->result_2 ) / 2 .

            IF connection->average >= 6.
                connection->status  =   abap_true.
            ELSE.
                connection->status  =   abap_false.
            ENDIF.

        APPEND connection TO ClassMates.
    ENDDO.

    * Data presentation -----------------------------------------------------------------------------------------
    *************************************************************************************************************
        DATA(k)              =      1.
        DATA(total_approved) =      0.
        DATA(sum)            =      0.
        DATA(highest)        =     ClassMates[ 1 ]->average.
        DATA(lowest)         =     ClassMates[ 1 ]->average.

        LOOP AT ClassMates INTO DATA(index).

            OUT->WRITE( |ClassMate { k } ________________________| ).
            OUT->WRITE( |Results:|).
            OUT->WRITE( |Highest Result > { index->highest_result }    Lowest Result > { index->lowest_result } | ).

            IF index->status = abap_true.
                OUT->WRITE( |Status > Approved | ).
                total_approved = total_approved + 1.
            ELSE.
                OUT->WRITE( |Status > Repproved | ).
            ENDIF.

            OUT->WRITE( |________________________________________| ).
            k = k + 1.

        ENDLOOP.

        LOOP AT ClassMates INTO DATA(index_2).
                sum = sum + index_2->average.

            IF highest < index_2->average.
                highest = index_2->average.
            ENDIF.

            IF lowest > index_2->average.
                lowest = index_2->average.
            ENDIF.

        ENDLOOP.

        sum = sum / lines( ClassMates ).

        OUT->WRITE( |________________________________________| ).
            OUT->WRITE( |Global  Average > { sum } | ).
            OUT->WRITE( |Highest Average > { highest } | ).
            OUT->WRITE( |Lowest  Average > { lowest } | ).
            OUT->WRITE( |Total  Approved > { total_approved } | ).
        OUT->WRITE( |________________________________________| ).

    ENDMETHOD.
ENDCLASS.
