*** Test Cases ***
#ForLoop1
#        FOR    ${i}    IN RANGE    1    10
#        Log To Console    ${i}
#        END

#ForLoop2
#         FOR    ${i}    IN    1    2    3    4    5
#         log to console    ${i}
#         END
#ForLoop3
#          @{items}      create list    1    2    3    4    5
#          FOR    ${i}   IN    @{items}
#          log to console    ${i}
#         END
#ForLoop4
#            FOR     ${i}    IN  john    david   smith
#            log to console    ${i}
#            END
#ForLoop5
#            @{nameslist}    create list     john    david   smith
#             FOR     ${i}    IN  @{nameslist}
#               log to console    ${i}
#             END
ForLoop6withexit
            @{items}      create list    1    2    3    4    5
            FOR    ${i}   IN    @{items}
            log to console    ${i}
            exit for loop if    ${i}==3
            END
