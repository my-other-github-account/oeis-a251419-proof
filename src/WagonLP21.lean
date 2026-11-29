import WagonLP21B000
import WagonLP21B001
import WagonLP21B002
import WagonLP21B003
import WagonLP21B004
import WagonLP21B005
import WagonLP21B006
import WagonLP21B007
import WagonLP21B008
import WagonLP21B009
import WagonLP21B010
import WagonLP21B011
import WagonLP21B012
import WagonLP21B013
import WagonLP21B014
import WagonLP21B015
import WagonLP21B016
import WagonLP21B017
import WagonLP21B018
import WagonLP21B019
import WagonLP21B020
import WagonLP21B021
import WagonLP21B022
import WagonLP21B023
import WagonLP21B024
import WagonLP21B025
import WagonLP21B026
import WagonLP21B027
import WagonLP21B028
import WagonLP21B029
import WagonLP21B030
import WagonLP21B031
import WagonLP21B032
import WagonLP21B033
import WagonLP21B034
import WagonLP21B035
import WagonLP21B036
import WagonLP21B037
import WagonLP21B038
import WagonLP21B039
import WagonLP21B040
import WagonLP21B041
import WagonLP21B042
import WagonLP21B043
import WagonLP21B044
import WagonLP21B045
import WagonLP21B046
import WagonLP21B047
import WagonLP21B048
import WagonLP21B049
import WagonLP21B050
import WagonLP21B051
import WagonLP21B052
import WagonLP21B053
import WagonLP21B054
import WagonLP21B055
import WagonLP21B056
import WagonLP21B057
import WagonLP21B058
import WagonLP21B059
import WagonLP21B060
import WagonLP21B061
import WagonLP21B062
import WagonLP21B063
import WagonLP21B064
namespace WagonLP21
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p2 : Dead 21 39 (∅) (insert (10, 3) (insert (4, 0) (insert (6, 11) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))))) := branch (16, 1) p0 p1
theorem p4 : Dead 21 39 (∅) (insert (4, 0) (insert (6, 11) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))))) := branch (10, 3) p2 p3
theorem p7 : Dead 21 39 (insert (4, 0) (∅)) (insert (6, 11) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (6, 3) p5 p6
theorem p8 : Dead 21 39 (∅) (insert (6, 11) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (4, 0) p4 p7
theorem p11 : Dead 21 39 (insert (6, 11) (∅)) (insert (12, 4) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (5, 9) p9 p10
theorem p13 : Dead 21 39 (insert (6, 11) (∅)) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (12, 4) p11 p12
theorem p14 : Dead 21 39 (∅) (insert (1, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (6, 11) p8 p13
theorem p17 : Dead 21 39 (insert (1, 3) (∅)) (insert (7, 6) (insert (6, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (9, 8) p15 p16
theorem p19 : Dead 21 39 (insert (1, 3) (∅)) (insert (6, 3) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (7, 6) p17 p18
theorem p22 : Dead 21 39 (insert (6, 3) (insert (1, 3) (∅))) (insert (3, 5) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (1, 7) p20 p21
theorem p24 : Dead 21 39 (insert (6, 3) (insert (1, 3) (∅))) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (3, 5) p22 p23
theorem p25 : Dead 21 39 (insert (1, 3) (∅)) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (6, 3) p19 p24
theorem p26 : Dead 21 39 (∅) (insert (3, 3) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (1, 3) p14 p25
theorem p29 : Dead 21 39 (insert (3, 3) (∅)) (insert (3, 8) (insert (0, 8) (insert (8, 0) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (3, 12) p27 p28
theorem p32 : Dead 21 39 (insert (3, 8) (insert (3, 3) (∅))) (insert (0, 8) (insert (8, 0) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (17, 2) p30 p31
theorem p33 : Dead 21 39 (insert (3, 3) (∅)) (insert (0, 8) (insert (8, 0) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (3, 8) p29 p32
theorem p36 : Dead 21 39 (insert (0, 8) (insert (3, 3) (∅))) (insert (8, 0) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (8, 3) p34 p35
theorem p37 : Dead 21 39 (insert (3, 3) (∅)) (insert (8, 0) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (0, 8) p33 p36
theorem p40 : Dead 21 39 (insert (8, 0) (insert (3, 3) (∅))) (insert (9, 8) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (3, 8) p38 p39
theorem p42 : Dead 21 39 (insert (8, 0) (insert (3, 3) (∅))) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (9, 8) p40 p41
theorem p43 : Dead 21 39 (insert (3, 3) (∅)) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (8, 0) p37 p42
theorem p44 : Dead 21 39 (∅) (insert (16, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 3) p26 p43
theorem p47 : Dead 21 39 (insert (16, 3) (∅)) (insert (7, 7) (insert (0, 3) (insert (3, 3) (insert (9, 8) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (3, 12) p45 p46
theorem p49 : Dead 21 39 (insert (16, 3) (∅)) (insert (0, 3) (insert (3, 3) (insert (9, 8) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (7, 7) p47 p48
theorem p51 : Dead 21 39 (insert (16, 3) (∅)) (insert (3, 3) (insert (9, 8) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (0, 3) p49 p50
theorem p54 : Dead 21 39 (insert (3, 3) (insert (16, 3) (∅))) (insert (3, 8) (insert (9, 8) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (11, 0) p52 p53
theorem p56 : Dead 21 39 (insert (3, 3) (insert (16, 3) (∅))) (insert (9, 8) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 8) p54 p55
theorem p57 : Dead 21 39 (insert (16, 3) (∅)) (insert (9, 8) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 3) p51 p56
theorem p60 : Dead 21 39 (insert (9, 8) (insert (16, 3) (∅))) (insert (6, 3) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (7, 4) p58 p59
theorem p62 : Dead 21 39 (insert (9, 8) (insert (16, 3) (∅))) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (6, 3) p60 p61
theorem p63 : Dead 21 39 (insert (16, 3) (∅)) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (9, 8) p57 p62
theorem p64 : Dead 21 39 (∅) (insert (3, 6) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (16, 3) p44 p63
theorem p67 : Dead 21 39 (insert (3, 6) (∅)) (insert (0, 11) (insert (16, 3) (insert (3, 3) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (3, 12) p65 p66
theorem p69 : Dead 21 39 (insert (3, 6) (∅)) (insert (16, 3) (insert (3, 3) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (0, 11) p67 p68
theorem p72 : Dead 21 39 (insert (16, 3) (insert (3, 6) (∅))) (insert (3, 3) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (14, 5) p70 p71
theorem p73 : Dead 21 39 (insert (3, 6) (∅)) (insert (3, 3) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (16, 3) p69 p72
theorem p76 : Dead 21 39 (insert (3, 3) (insert (3, 6) (∅))) (insert (7, 1) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (0, 14) p74 p75
theorem p79 : Dead 21 39 (insert (7, 1) (insert (3, 3) (insert (3, 6) (∅)))) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (8, 3) p77 p78
theorem p80 : Dead 21 39 (insert (3, 3) (insert (3, 6) (∅))) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (7, 1) p76 p79
theorem p81 : Dead 21 39 (insert (3, 6) (∅)) (insert (4, 8) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (3, 3) p73 p80
theorem p84 : Dead 21 39 (insert (4, 8) (insert (3, 6) (∅))) (insert (9, 8) (insert (16, 3) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 11) p82 p83
theorem p86 : Dead 21 39 (insert (4, 8) (insert (3, 6) (∅))) (insert (16, 3) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (9, 8) p84 p85
theorem p89 : Dead 21 39 (insert (16, 3) (insert (4, 8) (insert (3, 6) (∅)))) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (12, 7) p87 p88
theorem p90 : Dead 21 39 (insert (4, 8) (insert (3, 6) (∅))) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (16, 3) p86 p89
theorem p91 : Dead 21 39 (insert (3, 6) (∅)) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (4, 8) p81 p90
theorem p92 : Dead 21 39 (∅) (insert (3, 14) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (3, 6) p64 p91
theorem p95 : Dead 21 39 (insert (3, 14) (∅)) (insert (3, 9) (insert (0, 12) (insert (3, 3) (insert (8, 9) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))))) := branch (7, 7) p93 p94
theorem p97 : Dead 21 39 (insert (3, 14) (∅)) (insert (0, 12) (insert (3, 3) (insert (8, 9) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (3, 9) p95 p96
theorem p100 : Dead 21 39 (insert (0, 12) (insert (3, 14) (∅))) (insert (3, 3) (insert (8, 9) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (1, 14) p98 p99
theorem p101 : Dead 21 39 (insert (3, 14) (∅)) (insert (3, 3) (insert (8, 9) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (0, 12) p97 p100
theorem p104 : Dead 21 39 (insert (3, 3) (insert (3, 14) (∅))) (insert (8, 9) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (8, 3) p102 p103
theorem p105 : Dead 21 39 (insert (3, 14) (∅)) (insert (8, 9) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (3, 3) p101 p104
theorem p108 : Dead 21 39 (insert (8, 9) (insert (3, 14) (∅))) (insert (13, 7) (insert (11, 8) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (3, 6) p106 p107
theorem p110 : Dead 21 39 (insert (8, 9) (insert (3, 14) (∅))) (insert (11, 8) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (13, 7) p108 p109
theorem p113 : Dead 21 39 (insert (11, 8) (insert (8, 9) (insert (3, 14) (∅)))) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 12) p111 p112
theorem p114 : Dead 21 39 (insert (8, 9) (insert (3, 14) (∅))) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (11, 8) p110 p113
theorem p115 : Dead 21 39 (insert (3, 14) (∅)) (insert (11, 0) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (8, 9) p105 p114
theorem p118 : Dead 21 39 (insert (11, 0) (insert (3, 14) (∅))) (insert (14, 6) (insert (6, 8) (insert (12, 4) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (15, 2) p116 p117
theorem p120 : Dead 21 39 (insert (11, 0) (insert (3, 14) (∅))) (insert (6, 8) (insert (12, 4) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (14, 6) p118 p119
theorem p122 : Dead 21 39 (insert (11, 0) (insert (3, 14) (∅))) (insert (12, 4) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (6, 8) p120 p121
theorem p125 : Dead 21 39 (insert (12, 4) (insert (11, 0) (insert (3, 14) (∅)))) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (9, 1) p123 p124
theorem p126 : Dead 21 39 (insert (11, 0) (insert (3, 14) (∅))) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (12, 4) p122 p125
theorem p127 : Dead 21 39 (insert (3, 14) (∅)) (insert (8, 12) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (11, 0) p115 p126
theorem p130 : Dead 21 39 (insert (8, 12) (insert (3, 14) (∅))) (insert (3, 5) (insert (8, 3) (insert (13, 1) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (16, 3) p128 p129
theorem p132 : Dead 21 39 (insert (8, 12) (insert (3, 14) (∅))) (insert (8, 3) (insert (13, 1) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 5) p130 p131
theorem p135 : Dead 21 39 (insert (8, 3) (insert (8, 12) (insert (3, 14) (∅)))) (insert (13, 1) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (6, 6) p133 p134
theorem p136 : Dead 21 39 (insert (8, 12) (insert (3, 14) (∅))) (insert (13, 1) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (8, 3) p132 p135
theorem p139 : Dead 21 39 (insert (13, 1) (insert (8, 12) (insert (3, 14) (∅)))) (insert (12, 4) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (16, 3) p137 p138
theorem p141 : Dead 21 39 (insert (13, 1) (insert (8, 12) (insert (3, 14) (∅)))) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (12, 4) p139 p140
theorem p142 : Dead 21 39 (insert (8, 12) (insert (3, 14) (∅))) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (13, 1) p136 p141
theorem p143 : Dead 21 39 (insert (3, 14) (∅)) (insert (14, 1) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (8, 12) p127 p142
theorem p146 : Dead 21 39 (insert (14, 1) (insert (3, 14) (∅))) (insert (5, 6) (insert (12, 4) (insert (19, 0) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (9, 3) p144 p145
theorem p148 : Dead 21 39 (insert (14, 1) (insert (3, 14) (∅))) (insert (12, 4) (insert (19, 0) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (5, 6) p146 p147
theorem p151 : Dead 21 39 (insert (12, 4) (insert (14, 1) (insert (3, 14) (∅)))) (insert (19, 0) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (8, 12) p149 p150
theorem p152 : Dead 21 39 (insert (14, 1) (insert (3, 14) (∅))) (insert (19, 0) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (12, 4) p148 p151
theorem p155 : Dead 21 39 (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅)))) (insert (12, 0) (insert (5, 14) (insert (6, 13) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (1, 11) p153 p154
theorem p157 : Dead 21 39 (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅)))) (insert (5, 14) (insert (6, 13) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (12, 0) p155 p156
theorem p160 : Dead 21 39 (insert (5, 14) (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅))))) (insert (6, 13) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (1, 14) p158 p159
theorem p161 : Dead 21 39 (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅)))) (insert (6, 13) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (5, 14) p157 p160
theorem p164 : Dead 21 39 (insert (6, 13) (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅))))) (insert (3, 3) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (0, 1) p162 p163
theorem p166 : Dead 21 39 (insert (6, 13) (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅))))) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (3, 3) p164 p165
theorem p167 : Dead 21 39 (insert (19, 0) (insert (14, 1) (insert (3, 14) (∅)))) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (6, 13) p161 p166
theorem p168 : Dead 21 39 (insert (14, 1) (insert (3, 14) (∅))) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (19, 0) p152 p167
theorem p169 : Dead 21 39 (insert (3, 14) (∅)) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (14, 1) p143 p168
theorem p170 : Dead 21 39 (∅) (insert (5, 12) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (3, 14) p92 p169
theorem p173 : Dead 21 39 (insert (5, 12) (∅)) (insert (9, 7) (insert (4, 0) (insert (5, 3) (insert (3, 3) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (7, 9) p171 p172
theorem p175 : Dead 21 39 (insert (5, 12) (∅)) (insert (4, 0) (insert (5, 3) (insert (3, 3) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (9, 7) p173 p174
theorem p177 : Dead 21 39 (insert (5, 12) (∅)) (insert (5, 3) (insert (3, 3) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (4, 0) p175 p176
theorem p179 : Dead 21 39 (insert (5, 12) (∅)) (insert (3, 3) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (5, 3) p177 p178
theorem p182 : Dead 21 39 (insert (3, 3) (insert (5, 12) (∅))) (insert (11, 0) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (12, 5) p180 p181
theorem p184 : Dead 21 39 (insert (3, 3) (insert (5, 12) (∅))) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (11, 0) p182 p183
theorem p185 : Dead 21 39 (insert (5, 12) (∅)) (insert (3, 17) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (3, 3) p179 p184
theorem p188 : Dead 21 39 (insert (3, 17) (insert (5, 12) (∅))) (insert (12, 7) (insert (8, 11) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (7, 12) p186 p187
theorem p190 : Dead 21 39 (insert (3, 17) (insert (5, 12) (∅))) (insert (8, 11) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (12, 7) p188 p189
theorem p193 : Dead 21 39 (insert (8, 11) (insert (3, 17) (insert (5, 12) (∅)))) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (12, 7) p191 p192
theorem p194 : Dead 21 39 (insert (3, 17) (insert (5, 12) (∅))) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (8, 11) p190 p193
theorem p195 : Dead 21 39 (insert (5, 12) (∅)) (insert (3, 11) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (3, 17) p185 p194
theorem p199 : Dead 21 39 (insert (3, 6) (insert (3, 11) (insert (5, 12) (∅)))) (insert (0, 9) (insert (6, 9) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (5, 6) p197 p198
theorem p200 : Dead 21 39 (insert (3, 11) (insert (5, 12) (∅))) (insert (0, 9) (insert (6, 9) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (3, 6) p196 p199
theorem p203 : Dead 21 39 (insert (0, 9) (insert (3, 11) (insert (5, 12) (∅)))) (insert (6, 9) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (3, 8) p201 p202
theorem p204 : Dead 21 39 (insert (3, 11) (insert (5, 12) (∅))) (insert (6, 9) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (0, 9) p200 p203
theorem p207 : Dead 21 39 (insert (6, 9) (insert (3, 11) (insert (5, 12) (∅)))) (insert (8, 3) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (4, 6) p205 p206
theorem p209 : Dead 21 39 (insert (6, 9) (insert (3, 11) (insert (5, 12) (∅)))) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (8, 3) p207 p208
theorem p210 : Dead 21 39 (insert (3, 11) (insert (5, 12) (∅))) (insert (12, 7) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (6, 9) p204 p209
theorem p213 : Dead 21 39 (insert (12, 7) (insert (3, 11) (insert (5, 12) (∅)))) (insert (10, 10) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅))))) := branch (3, 3) p211 p212
theorem p216 : Dead 21 39 (insert (10, 10) (insert (12, 7) (insert (3, 11) (insert (5, 12) (∅))))) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))) := branch (3, 6) p214 p215
theorem p217 : Dead 21 39 (insert (12, 7) (insert (3, 11) (insert (5, 12) (∅)))) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))) := branch (10, 10) p213 p216
theorem p218 : Dead 21 39 (insert (3, 11) (insert (5, 12) (∅))) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))) := branch (12, 7) p210 p217
theorem p219 : Dead 21 39 (insert (5, 12) (∅)) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))) := branch (3, 11) p195 p218
theorem p220 : Dead 21 39 (∅) (insert (11, 6) (insert (11, 3) (insert (14, 3) (∅)))) := branch (5, 12) p170 p219
theorem p223 : Dead 21 39 (insert (11, 6) (∅)) (insert (3, 3) (insert (15, 2) (insert (3, 16) (insert (3, 11) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))))))) := branch (13, 1) p221 p222
theorem p225 : Dead 21 39 (insert (11, 6) (∅)) (insert (15, 2) (insert (3, 16) (insert (3, 11) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))))) := branch (3, 3) p223 p224
theorem p227 : Dead 21 39 (insert (11, 6) (∅)) (insert (3, 16) (insert (3, 11) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (15, 2) p225 p226
theorem p230 : Dead 21 39 (insert (3, 16) (insert (11, 6) (∅))) (insert (11, 0) (insert (3, 11) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (12, 1) p228 p229
theorem p232 : Dead 21 39 (insert (3, 16) (insert (11, 6) (∅))) (insert (3, 11) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (11, 0) p230 p231
theorem p233 : Dead 21 39 (insert (11, 6) (∅)) (insert (3, 11) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (3, 16) p227 p232
theorem p236 : Dead 21 39 (insert (3, 11) (insert (11, 6) (∅))) (insert (1, 3) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (9, 8) p234 p235
theorem p238 : Dead 21 39 (insert (3, 11) (insert (11, 6) (∅))) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (1, 3) p236 p237
theorem p239 : Dead 21 39 (insert (11, 6) (∅)) (insert (0, 19) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (3, 11) p233 p238
theorem p243 : Dead 21 39 (insert (1, 13) (insert (0, 19) (insert (11, 6) (∅)))) (insert (1, 14) (insert (11, 0) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (10, 4) p241 p242
theorem p244 : Dead 21 39 (insert (0, 19) (insert (11, 6) (∅))) (insert (1, 14) (insert (11, 0) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (1, 13) p240 p243
theorem p246 : Dead 21 39 (insert (0, 19) (insert (11, 6) (∅))) (insert (11, 0) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (1, 14) p244 p245
theorem p249 : Dead 21 39 (insert (11, 0) (insert (0, 19) (insert (11, 6) (∅)))) (insert (3, 3) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (1, 14) p247 p248
theorem p251 : Dead 21 39 (insert (11, 0) (insert (0, 19) (insert (11, 6) (∅)))) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (3, 3) p249 p250
theorem p252 : Dead 21 39 (insert (0, 19) (insert (11, 6) (∅))) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (11, 0) p246 p251
theorem p253 : Dead 21 39 (insert (11, 6) (∅)) (insert (14, 4) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (0, 19) p239 p252
theorem p256 : Dead 21 39 (insert (14, 4) (insert (11, 6) (∅))) (insert (0, 6) (insert (5, 3) (insert (8, 9) (insert (14, 0) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (9, 11) p254 p255
theorem p258 : Dead 21 39 (insert (14, 4) (insert (11, 6) (∅))) (insert (5, 3) (insert (8, 9) (insert (14, 0) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (0, 6) p256 p257
theorem p261 : Dead 21 39 (insert (5, 3) (insert (14, 4) (insert (11, 6) (∅)))) (insert (8, 9) (insert (14, 0) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (6, 7) p259 p260
theorem p262 : Dead 21 39 (insert (14, 4) (insert (11, 6) (∅))) (insert (8, 9) (insert (14, 0) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (5, 3) p258 p261
theorem p265 : Dead 21 39 (insert (8, 9) (insert (14, 4) (insert (11, 6) (∅)))) (insert (14, 0) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (3, 9) p263 p264
theorem p266 : Dead 21 39 (insert (14, 4) (insert (11, 6) (∅))) (insert (14, 0) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (8, 9) p262 p265
theorem p269 : Dead 21 39 (insert (14, 0) (insert (14, 4) (insert (11, 6) (∅)))) (insert (12, 3) (insert (9, 11) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (6, 0) p267 p268
theorem p271 : Dead 21 39 (insert (14, 0) (insert (14, 4) (insert (11, 6) (∅)))) (insert (9, 11) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (12, 3) p269 p270
theorem p274 : Dead 21 39 (insert (9, 11) (insert (14, 0) (insert (14, 4) (insert (11, 6) (∅))))) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (1, 8) p272 p273
theorem p275 : Dead 21 39 (insert (14, 0) (insert (14, 4) (insert (11, 6) (∅)))) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (9, 11) p271 p274
theorem p276 : Dead 21 39 (insert (14, 4) (insert (11, 6) (∅))) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (14, 0) p266 p275
theorem p277 : Dead 21 39 (insert (11, 6) (∅)) (insert (6, 6) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (14, 4) p253 p276
theorem p280 : Dead 21 39 (insert (6, 6) (insert (11, 6) (∅))) (insert (3, 3) (insert (3, 11) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (3, 9) p278 p279
theorem p283 : Dead 21 39 (insert (3, 3) (insert (6, 6) (insert (11, 6) (∅)))) (insert (3, 11) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (7, 3) p281 p282
theorem p284 : Dead 21 39 (insert (6, 6) (insert (11, 6) (∅))) (insert (3, 11) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (3, 3) p280 p283
theorem p287 : Dead 21 39 (insert (3, 11) (insert (6, 6) (insert (11, 6) (∅)))) (insert (6, 14) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅))))) := branch (14, 0) p285 p286
theorem p289 : Dead 21 39 (insert (3, 11) (insert (6, 6) (insert (11, 6) (∅)))) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))) := branch (6, 14) p287 p288
theorem p290 : Dead 21 39 (insert (6, 6) (insert (11, 6) (∅))) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))) := branch (3, 11) p284 p289
theorem p291 : Dead 21 39 (insert (11, 6) (∅)) (insert (6, 11) (insert (11, 3) (insert (14, 3) (∅)))) := branch (6, 6) p277 p290
theorem p294 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (14, 4) (insert (0, 13) (insert (9, 5) (insert (2, 3) (insert (3, 9) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅))))))))) := branch (1, 16) p292 p293
theorem p296 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (0, 13) (insert (9, 5) (insert (2, 3) (insert (3, 9) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅)))))))) := branch (14, 4) p294 p295
theorem p298 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (9, 5) (insert (2, 3) (insert (3, 9) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅))))))) := branch (0, 13) p296 p297
theorem p300 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (2, 3) (insert (3, 9) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (9, 5) p298 p299
theorem p302 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (3, 9) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅))))) := branch (2, 3) p300 p301
theorem p305 : Dead 21 39 (insert (3, 9) (insert (6, 11) (insert (11, 6) (∅)))) (insert (14, 0) (insert (6, 14) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅)))))) := branch (15, 1) p303 p304
theorem p307 : Dead 21 39 (insert (3, 9) (insert (6, 11) (insert (11, 6) (∅)))) (insert (6, 14) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅))))) := branch (14, 0) p305 p306
theorem p309 : Dead 21 39 (insert (3, 9) (insert (6, 11) (insert (11, 6) (∅)))) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅)))) := branch (6, 14) p307 p308
theorem p310 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (3, 3) (insert (11, 3) (insert (14, 3) (∅)))) := branch (3, 9) p302 p309
theorem p314 : Dead 21 39 (insert (14, 0) (insert (3, 3) (insert (6, 11) (insert (11, 6) (∅))))) (insert (3, 8) (insert (11, 3) (insert (14, 3) (∅)))) := branch (6, 1) p312 p313
theorem p315 : Dead 21 39 (insert (3, 3) (insert (6, 11) (insert (11, 6) (∅)))) (insert (3, 8) (insert (11, 3) (insert (14, 3) (∅)))) := branch (14, 0) p311 p314
theorem p318 : Dead 21 39 (insert (3, 8) (insert (3, 3) (insert (6, 11) (insert (11, 6) (∅))))) (insert (11, 3) (insert (14, 3) (∅))) := branch (1, 11) p316 p317
theorem p319 : Dead 21 39 (insert (3, 3) (insert (6, 11) (insert (11, 6) (∅)))) (insert (11, 3) (insert (14, 3) (∅))) := branch (3, 8) p315 p318
theorem p320 : Dead 21 39 (insert (6, 11) (insert (11, 6) (∅))) (insert (11, 3) (insert (14, 3) (∅))) := branch (3, 3) p310 p319
theorem p321 : Dead 21 39 (insert (11, 6) (∅)) (insert (11, 3) (insert (14, 3) (∅))) := branch (6, 11) p291 p320
theorem p322 : Dead 21 39 (∅) (insert (11, 3) (insert (14, 3) (∅))) := branch (11, 6) p220 p321
theorem p325 : Dead 21 39 (insert (11, 3) (∅)) (insert (3, 14) (insert (7, 8) (insert (9, 8) (insert (6, 0) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))))))) := branch (8, 8) p323 p324
theorem p327 : Dead 21 39 (insert (11, 3) (∅)) (insert (7, 8) (insert (9, 8) (insert (6, 0) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))))))) := branch (3, 14) p325 p326
theorem p329 : Dead 21 39 (insert (11, 3) (∅)) (insert (9, 8) (insert (6, 0) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))))) := branch (7, 8) p327 p328
theorem p331 : Dead 21 39 (insert (11, 3) (∅)) (insert (6, 0) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))))) := branch (9, 8) p329 p330
theorem p334 : Dead 21 39 (insert (6, 0) (insert (11, 3) (∅))) (insert (9, 0) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))))) := branch (0, 11) p332 p333
theorem p337 : Dead 21 39 (insert (9, 0) (insert (6, 0) (insert (11, 3) (∅)))) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))) := branch (6, 11) p335 p336
theorem p338 : Dead 21 39 (insert (6, 0) (insert (11, 3) (∅))) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))) := branch (9, 0) p334 p337
theorem p339 : Dead 21 39 (insert (11, 3) (∅)) (insert (3, 8) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))) := branch (6, 0) p331 p338
theorem p342 : Dead 21 39 (insert (3, 8) (insert (11, 3) (∅))) (insert (0, 3) (insert (3, 6) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))))) := branch (8, 3) p340 p341
theorem p344 : Dead 21 39 (insert (3, 8) (insert (11, 3) (∅))) (insert (3, 6) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))) := branch (0, 3) p342 p343
theorem p347 : Dead 21 39 (insert (3, 6) (insert (3, 8) (insert (11, 3) (∅)))) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))) := branch (3, 1) p345 p346
theorem p348 : Dead 21 39 (insert (3, 8) (insert (11, 3) (∅))) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))) := branch (3, 6) p344 p347
theorem p349 : Dead 21 39 (insert (11, 3) (∅)) (insert (14, 6) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))) := branch (3, 8) p339 p348
theorem p352 : Dead 21 39 (insert (14, 6) (insert (11, 3) (∅))) (insert (12, 5) (insert (9, 0) (insert (6, 11) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))))) := branch (13, 4) p350 p351
theorem p354 : Dead 21 39 (insert (14, 6) (insert (11, 3) (∅))) (insert (9, 0) (insert (6, 11) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))) := branch (12, 5) p352 p353
theorem p357 : Dead 21 39 (insert (9, 0) (insert (14, 6) (insert (11, 3) (∅)))) (insert (6, 11) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))) := branch (0, 1) p355 p356
theorem p358 : Dead 21 39 (insert (14, 6) (insert (11, 3) (∅))) (insert (6, 11) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))) := branch (9, 0) p354 p357
theorem p361 : Dead 21 39 (insert (6, 11) (insert (14, 6) (insert (11, 3) (∅)))) (insert (11, 9) (insert (0, 1) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))))) := branch (10, 6) p359 p360
theorem p363 : Dead 21 39 (insert (6, 11) (insert (14, 6) (insert (11, 3) (∅)))) (insert (0, 1) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅))))) := branch (11, 9) p361 p362
theorem p366 : Dead 21 39 (insert (0, 1) (insert (6, 11) (insert (14, 6) (insert (11, 3) (∅))))) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))) := branch (0, 4) p364 p365
theorem p367 : Dead 21 39 (insert (6, 11) (insert (14, 6) (insert (11, 3) (∅)))) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))) := branch (0, 1) p363 p366
theorem p368 : Dead 21 39 (insert (14, 6) (insert (11, 3) (∅))) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))) := branch (6, 11) p358 p367
theorem p369 : Dead 21 39 (insert (11, 3) (∅)) (insert (8, 9) (insert (6, 3) (insert (14, 3) (∅)))) := branch (14, 6) p349 p368
theorem p372 : Dead 21 39 (insert (8, 9) (insert (11, 3) (∅))) (insert (6, 14) (insert (3, 14) (insert (6, 3) (insert (14, 3) (∅))))) := branch (3, 6) p370 p371
theorem p375 : Dead 21 39 (insert (6, 14) (insert (8, 9) (insert (11, 3) (∅)))) (insert (3, 14) (insert (6, 3) (insert (14, 3) (∅)))) := branch (1, 16) p373 p374
theorem p376 : Dead 21 39 (insert (8, 9) (insert (11, 3) (∅))) (insert (3, 14) (insert (6, 3) (insert (14, 3) (∅)))) := branch (6, 14) p372 p375
theorem p379 : Dead 21 39 (insert (3, 14) (insert (8, 9) (insert (11, 3) (∅)))) (insert (11, 1) (insert (10, 6) (insert (6, 3) (insert (14, 3) (∅))))) := branch (0, 6) p377 p378
theorem p381 : Dead 21 39 (insert (3, 14) (insert (8, 9) (insert (11, 3) (∅)))) (insert (10, 6) (insert (6, 3) (insert (14, 3) (∅)))) := branch (11, 1) p379 p380
theorem p384 : Dead 21 39 (insert (10, 6) (insert (3, 14) (insert (8, 9) (insert (11, 3) (∅))))) (insert (6, 3) (insert (14, 3) (∅))) := branch (6, 9) p382 p383
theorem p385 : Dead 21 39 (insert (3, 14) (insert (8, 9) (insert (11, 3) (∅)))) (insert (6, 3) (insert (14, 3) (∅))) := branch (10, 6) p381 p384
theorem p386 : Dead 21 39 (insert (8, 9) (insert (11, 3) (∅))) (insert (6, 3) (insert (14, 3) (∅))) := branch (3, 14) p376 p385
theorem p387 : Dead 21 39 (insert (11, 3) (∅)) (insert (6, 3) (insert (14, 3) (∅))) := branch (8, 9) p369 p386
theorem p390 : Dead 21 39 (insert (6, 3) (insert (11, 3) (∅))) (insert (14, 6) (insert (3, 8) (insert (8, 9) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅))))))) := branch (9, 5) p388 p389
theorem p392 : Dead 21 39 (insert (6, 3) (insert (11, 3) (∅))) (insert (3, 8) (insert (8, 9) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅)))))) := branch (14, 6) p390 p391
theorem p395 : Dead 21 39 (insert (3, 8) (insert (6, 3) (insert (11, 3) (∅)))) (insert (8, 9) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅))))) := branch (7, 9) p393 p394
theorem p396 : Dead 21 39 (insert (6, 3) (insert (11, 3) (∅))) (insert (8, 9) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅))))) := branch (3, 8) p392 p395
theorem p399 : Dead 21 39 (insert (8, 9) (insert (6, 3) (insert (11, 3) (∅)))) (insert (9, 6) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅))))) := branch (3, 3) p397 p398
theorem p401 : Dead 21 39 (insert (8, 9) (insert (6, 3) (insert (11, 3) (∅)))) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅)))) := branch (9, 6) p399 p400
theorem p402 : Dead 21 39 (insert (6, 3) (insert (11, 3) (∅))) (insert (6, 11) (insert (0, 14) (insert (14, 3) (∅)))) := branch (8, 9) p396 p401
theorem p405 : Dead 21 39 (insert (6, 11) (insert (6, 3) (insert (11, 3) (∅)))) (insert (1, 3) (insert (4, 16) (insert (0, 16) (insert (0, 14) (insert (14, 3) (∅)))))) := branch (1, 2) p403 p404
theorem p408 : Dead 21 39 (insert (1, 3) (insert (6, 11) (insert (6, 3) (insert (11, 3) (∅))))) (insert (4, 16) (insert (0, 16) (insert (0, 14) (insert (14, 3) (∅))))) := branch (10, 1) p406 p407
theorem p409 : Dead 21 39 (insert (6, 11) (insert (6, 3) (insert (11, 3) (∅)))) (insert (4, 16) (insert (0, 16) (insert (0, 14) (insert (14, 3) (∅))))) := branch (1, 3) p405 p408
theorem p412 : Dead 21 39 (insert (4, 16) (insert (6, 11) (insert (6, 3) (insert (11, 3) (∅))))) (insert (0, 16) (insert (0, 14) (insert (14, 3) (∅)))) := branch (1, 12) p410 p411
theorem p413 : Dead 21 39 (insert (6, 11) (insert (6, 3) (insert (11, 3) (∅)))) (insert (0, 16) (insert (0, 14) (insert (14, 3) (∅)))) := branch (4, 16) p409 p412
theorem p415 : Dead 21 39 (insert (6, 11) (insert (6, 3) (insert (11, 3) (∅)))) (insert (0, 14) (insert (14, 3) (∅))) := branch (0, 16) p413 p414
theorem p416 : Dead 21 39 (insert (6, 3) (insert (11, 3) (∅))) (insert (0, 14) (insert (14, 3) (∅))) := branch (6, 11) p402 p415
theorem p420 : Dead 21 39 (insert (3, 8) (insert (0, 14) (insert (6, 3) (insert (11, 3) (∅))))) (insert (6, 14) (insert (8, 9) (insert (14, 3) (∅)))) := branch (1, 3) p418 p419
theorem p421 : Dead 21 39 (insert (0, 14) (insert (6, 3) (insert (11, 3) (∅)))) (insert (6, 14) (insert (8, 9) (insert (14, 3) (∅)))) := branch (3, 8) p417 p420
theorem p423 : Dead 21 39 (insert (0, 14) (insert (6, 3) (insert (11, 3) (∅)))) (insert (8, 9) (insert (14, 3) (∅))) := branch (6, 14) p421 p422
theorem p426 : Dead 21 39 (insert (8, 9) (insert (0, 14) (insert (6, 3) (insert (11, 3) (∅))))) (insert (14, 3) (∅)) := branch (5, 14) p424 p425
theorem p427 : Dead 21 39 (insert (0, 14) (insert (6, 3) (insert (11, 3) (∅)))) (insert (14, 3) (∅)) := branch (8, 9) p423 p426
theorem p428 : Dead 21 39 (insert (6, 3) (insert (11, 3) (∅))) (insert (14, 3) (∅)) := branch (0, 14) p416 p427
theorem p429 : Dead 21 39 (insert (11, 3) (∅)) (insert (14, 3) (∅)) := branch (6, 3) p387 p428
theorem p430 : Dead 21 39 (∅) (insert (14, 3) (∅)) := branch (11, 3) p322 p429
theorem p433 : Dead 21 39 (insert (14, 3) (∅)) (insert (4, 0) (insert (12, 0) (insert (6, 9) (insert (4, 7) (insert (6, 6) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))))))) := branch (11, 0) p431 p432
theorem p435 : Dead 21 39 (insert (14, 3) (∅)) (insert (12, 0) (insert (6, 9) (insert (4, 7) (insert (6, 6) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))))))) := branch (4, 0) p433 p434
theorem p437 : Dead 21 39 (insert (14, 3) (∅)) (insert (6, 9) (insert (4, 7) (insert (6, 6) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))))) := branch (12, 0) p435 p436
theorem p439 : Dead 21 39 (insert (14, 3) (∅)) (insert (4, 7) (insert (6, 6) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))))) := branch (6, 9) p437 p438
theorem p442 : Dead 21 39 (insert (4, 7) (insert (14, 3) (∅))) (insert (6, 6) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (9, 0) p440 p441
theorem p443 : Dead 21 39 (insert (14, 3) (∅)) (insert (6, 6) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (4, 7) p439 p442
theorem p446 : Dead 21 39 (insert (6, 6) (insert (14, 3) (∅))) (insert (9, 3) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (19, 0) p444 p445
theorem p448 : Dead 21 39 (insert (6, 6) (insert (14, 3) (∅))) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (9, 3) p446 p447
theorem p449 : Dead 21 39 (insert (14, 3) (∅)) (insert (0, 6) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (6, 6) p443 p448
theorem p452 : Dead 21 39 (insert (0, 6) (insert (14, 3) (∅))) (insert (3, 9) (insert (6, 0) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (9, 1) p450 p451
theorem p454 : Dead 21 39 (insert (0, 6) (insert (14, 3) (∅))) (insert (6, 0) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (3, 9) p452 p453
theorem p457 : Dead 21 39 (insert (6, 0) (insert (0, 6) (insert (14, 3) (∅)))) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (13, 1) p455 p456
theorem p458 : Dead 21 39 (insert (0, 6) (insert (14, 3) (∅))) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (6, 0) p454 p457
theorem p459 : Dead 21 39 (insert (14, 3) (∅)) (insert (7, 13) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (0, 6) p449 p458
theorem p462 : Dead 21 39 (insert (7, 13) (insert (14, 3) (∅))) (insert (3, 8) (insert (19, 0) (insert (6, 3) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (11, 5) p460 p461
theorem p464 : Dead 21 39 (insert (7, 13) (insert (14, 3) (∅))) (insert (19, 0) (insert (6, 3) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (3, 8) p462 p463
theorem p467 : Dead 21 39 (insert (19, 0) (insert (7, 13) (insert (14, 3) (∅)))) (insert (10, 10) (insert (9, 0) (insert (6, 3) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (0, 1) p465 p466
theorem p469 : Dead 21 39 (insert (19, 0) (insert (7, 13) (insert (14, 3) (∅)))) (insert (9, 0) (insert (6, 3) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (10, 10) p467 p468
theorem p471 : Dead 21 39 (insert (19, 0) (insert (7, 13) (insert (14, 3) (∅)))) (insert (6, 3) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (9, 0) p469 p470
theorem p472 : Dead 21 39 (insert (7, 13) (insert (14, 3) (∅))) (insert (6, 3) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (19, 0) p464 p471
theorem p476 : Dead 21 39 (insert (0, 19) (insert (6, 3) (insert (7, 13) (insert (14, 3) (∅))))) (insert (12, 5) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (3, 11) p474 p475
theorem p477 : Dead 21 39 (insert (6, 3) (insert (7, 13) (insert (14, 3) (∅)))) (insert (12, 5) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (0, 19) p473 p476
theorem p479 : Dead 21 39 (insert (6, 3) (insert (7, 13) (insert (14, 3) (∅)))) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (12, 5) p477 p478
theorem p480 : Dead 21 39 (insert (7, 13) (insert (14, 3) (∅))) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (6, 3) p472 p479
theorem p481 : Dead 21 39 (insert (14, 3) (∅)) (insert (5, 14) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (7, 13) p459 p480
theorem p484 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (3, 3) (insert (7, 9) (insert (9, 8) (insert (0, 14) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))))) := branch (1, 16) p482 p483
theorem p486 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (7, 9) (insert (9, 8) (insert (0, 14) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))))) := branch (3, 3) p484 p485
theorem p488 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (9, 8) (insert (0, 14) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (7, 9) p486 p487
theorem p491 : Dead 21 39 (insert (9, 8) (insert (5, 14) (insert (14, 3) (∅)))) (insert (0, 14) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (9, 6) p489 p490
theorem p492 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (0, 14) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (9, 8) p488 p491
theorem p495 : Dead 21 39 (insert (0, 14) (insert (5, 14) (insert (14, 3) (∅)))) (insert (7, 12) (insert (4, 5) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (4, 4) p493 p494
theorem p498 : Dead 21 39 (insert (7, 12) (insert (0, 14) (insert (5, 14) (insert (14, 3) (∅))))) (insert (4, 5) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (9, 8) p496 p497
theorem p499 : Dead 21 39 (insert (0, 14) (insert (5, 14) (insert (14, 3) (∅)))) (insert (4, 5) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (7, 12) p495 p498
theorem p502 : Dead 21 39 (insert (4, 5) (insert (0, 14) (insert (5, 14) (insert (14, 3) (∅))))) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (3, 3) p500 p501
theorem p503 : Dead 21 39 (insert (0, 14) (insert (5, 14) (insert (14, 3) (∅)))) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (4, 5) p499 p502
theorem p504 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (5, 11) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (0, 14) p492 p503
theorem p507 : Dead 21 39 (insert (5, 11) (insert (5, 14) (insert (14, 3) (∅)))) (insert (3, 13) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (6, 1) p505 p506
theorem p509 : Dead 21 39 (insert (5, 11) (insert (5, 14) (insert (14, 3) (∅)))) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (3, 13) p507 p508
theorem p510 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (0, 6) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (5, 11) p504 p509
theorem p513 : Dead 21 39 (insert (0, 6) (insert (5, 14) (insert (14, 3) (∅)))) (insert (6, 3) (insert (6, 0) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (1, 16) p511 p512
theorem p516 : Dead 21 39 (insert (6, 3) (insert (0, 6) (insert (5, 14) (insert (14, 3) (∅))))) (insert (6, 0) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (1, 16) p514 p515
theorem p517 : Dead 21 39 (insert (0, 6) (insert (5, 14) (insert (14, 3) (∅)))) (insert (6, 0) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (6, 3) p513 p516
theorem p520 : Dead 21 39 (insert (6, 0) (insert (0, 6) (insert (5, 14) (insert (14, 3) (∅))))) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (9, 10) p518 p519
theorem p521 : Dead 21 39 (insert (0, 6) (insert (5, 14) (insert (14, 3) (∅)))) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (6, 0) p517 p520
theorem p522 : Dead 21 39 (insert (5, 14) (insert (14, 3) (∅))) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (0, 6) p510 p521
theorem p523 : Dead 21 39 (insert (14, 3) (∅)) (insert (8, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (5, 14) p481 p522
theorem p526 : Dead 21 39 (insert (8, 11) (insert (14, 3) (∅))) (insert (6, 8) (insert (11, 9) (insert (3, 3) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))))) := branch (11, 1) p524 p525
theorem p528 : Dead 21 39 (insert (8, 11) (insert (14, 3) (∅))) (insert (11, 9) (insert (3, 3) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (6, 8) p526 p527
theorem p531 : Dead 21 39 (insert (11, 9) (insert (8, 11) (insert (14, 3) (∅)))) (insert (3, 3) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (1, 17) p529 p530
theorem p532 : Dead 21 39 (insert (8, 11) (insert (14, 3) (∅))) (insert (3, 3) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (11, 9) p528 p531
theorem p535 : Dead 21 39 (insert (3, 3) (insert (8, 11) (insert (14, 3) (∅)))) (insert (0, 8) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (19, 0) p533 p534
theorem p537 : Dead 21 39 (insert (3, 3) (insert (8, 11) (insert (14, 3) (∅)))) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (0, 8) p535 p536
theorem p538 : Dead 21 39 (insert (8, 11) (insert (14, 3) (∅))) (insert (6, 14) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (3, 3) p532 p537
theorem p541 : Dead 21 39 (insert (6, 14) (insert (8, 11) (insert (14, 3) (∅)))) (insert (5, 9) (insert (0, 1) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (1, 12) p539 p540
theorem p543 : Dead 21 39 (insert (6, 14) (insert (8, 11) (insert (14, 3) (∅)))) (insert (0, 1) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (5, 9) p541 p542
theorem p546 : Dead 21 39 (insert (0, 1) (insert (6, 14) (insert (8, 11) (insert (14, 3) (∅))))) (insert (1, 12) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (0, 14) p544 p545
theorem p548 : Dead 21 39 (insert (0, 1) (insert (6, 14) (insert (8, 11) (insert (14, 3) (∅))))) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (1, 12) p546 p547
theorem p549 : Dead 21 39 (insert (6, 14) (insert (8, 11) (insert (14, 3) (∅)))) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (0, 1) p543 p548
theorem p550 : Dead 21 39 (insert (8, 11) (insert (14, 3) (∅))) (insert (9, 8) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (6, 14) p538 p549
theorem p553 : Dead 21 39 (insert (9, 8) (insert (8, 11) (insert (14, 3) (∅)))) (insert (6, 3) (insert (0, 6) (insert (3, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (13, 6) p551 p552
theorem p555 : Dead 21 39 (insert (9, 8) (insert (8, 11) (insert (14, 3) (∅)))) (insert (0, 6) (insert (3, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (6, 3) p553 p554
theorem p557 : Dead 21 39 (insert (9, 8) (insert (8, 11) (insert (14, 3) (∅)))) (insert (3, 11) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅))))) := branch (0, 6) p555 p556
theorem p560 : Dead 21 39 (insert (3, 11) (insert (9, 8) (insert (8, 11) (insert (14, 3) (∅))))) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))) := branch (6, 3) p558 p559
theorem p561 : Dead 21 39 (insert (9, 8) (insert (8, 11) (insert (14, 3) (∅)))) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))) := branch (3, 11) p557 p560
theorem p562 : Dead 21 39 (insert (8, 11) (insert (14, 3) (∅))) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))) := branch (9, 8) p550 p561
theorem p563 : Dead 21 39 (insert (14, 3) (∅)) (insert (9, 11) (insert (6, 11) (insert (3, 6) (∅)))) := branch (8, 11) p523 p562
theorem p566 : Dead 21 39 (insert (9, 11) (insert (14, 3) (∅))) (insert (19, 0) (insert (8, 10) (insert (12, 8) (insert (3, 14) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))))))) := branch (1, 7) p564 p565
theorem p568 : Dead 21 39 (insert (9, 11) (insert (14, 3) (∅))) (insert (8, 10) (insert (12, 8) (insert (3, 14) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅))))))) := branch (19, 0) p566 p567
theorem p570 : Dead 21 39 (insert (9, 11) (insert (14, 3) (∅))) (insert (12, 8) (insert (3, 14) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (8, 10) p568 p569
theorem p573 : Dead 21 39 (insert (12, 8) (insert (9, 11) (insert (14, 3) (∅)))) (insert (11, 4) (insert (3, 14) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (12, 3) p571 p572
theorem p575 : Dead 21 39 (insert (12, 8) (insert (9, 11) (insert (14, 3) (∅)))) (insert (3, 14) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅))))) := branch (11, 4) p573 p574
theorem p576 : Dead 21 39 (insert (9, 11) (insert (14, 3) (∅))) (insert (3, 14) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅))))) := branch (12, 8) p570 p575
theorem p579 : Dead 21 39 (insert (3, 14) (insert (9, 11) (insert (14, 3) (∅)))) (insert (0, 12) (insert (12, 8) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))))) := branch (9, 0) p577 p578
theorem p581 : Dead 21 39 (insert (3, 14) (insert (9, 11) (insert (14, 3) (∅)))) (insert (12, 8) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅))))) := branch (0, 12) p579 p580
theorem p584 : Dead 21 39 (insert (12, 8) (insert (3, 14) (insert (9, 11) (insert (14, 3) (∅))))) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))) := branch (11, 4) p582 p583
theorem p585 : Dead 21 39 (insert (3, 14) (insert (9, 11) (insert (14, 3) (∅)))) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))) := branch (12, 8) p581 p584
theorem p586 : Dead 21 39 (insert (9, 11) (insert (14, 3) (∅))) (insert (6, 3) (insert (6, 11) (insert (3, 6) (∅)))) := branch (3, 14) p576 p585
theorem p589 : Dead 21 39 (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅)))) (insert (6, 14) (insert (11, 8) (insert (6, 11) (insert (3, 6) (∅))))) := branch (6, 8) p587 p588
theorem p592 : Dead 21 39 (insert (6, 14) (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅))))) (insert (11, 8) (insert (6, 11) (insert (3, 6) (∅)))) := branch (1, 16) p590 p591
theorem p593 : Dead 21 39 (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅)))) (insert (11, 8) (insert (6, 11) (insert (3, 6) (∅)))) := branch (6, 14) p589 p592
theorem p596 : Dead 21 39 (insert (11, 8) (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅))))) (insert (6, 13) (insert (13, 1) (insert (6, 11) (insert (3, 6) (∅))))) := branch (6, 8) p594 p595
theorem p599 : Dead 21 39 (insert (6, 13) (insert (11, 8) (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅)))))) (insert (13, 1) (insert (6, 11) (insert (3, 6) (∅)))) := branch (13, 6) p597 p598
theorem p600 : Dead 21 39 (insert (11, 8) (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅))))) (insert (13, 1) (insert (6, 11) (insert (3, 6) (∅)))) := branch (6, 13) p596 p599
theorem p602 : Dead 21 39 (insert (11, 8) (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅))))) (insert (6, 11) (insert (3, 6) (∅))) := branch (13, 1) p600 p601
theorem p603 : Dead 21 39 (insert (6, 3) (insert (9, 11) (insert (14, 3) (∅)))) (insert (6, 11) (insert (3, 6) (∅))) := branch (11, 8) p593 p602
theorem p604 : Dead 21 39 (insert (9, 11) (insert (14, 3) (∅))) (insert (6, 11) (insert (3, 6) (∅))) := branch (6, 3) p586 p603
theorem p605 : Dead 21 39 (insert (14, 3) (∅)) (insert (6, 11) (insert (3, 6) (∅))) := branch (9, 11) p563 p604
theorem p608 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (5, 9) (insert (9, 8) (insert (1, 8) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅)))))))) := branch (12, 0) p606 p607
theorem p610 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (9, 8) (insert (1, 8) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅))))))) := branch (5, 9) p608 p609
theorem p612 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (1, 8) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅)))))) := branch (9, 8) p610 p611
theorem p615 : Dead 21 39 (insert (1, 8) (insert (6, 11) (insert (14, 3) (∅)))) (insert (0, 11) (insert (1, 13) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅))))))) := branch (6, 9) p613 p614
theorem p617 : Dead 21 39 (insert (1, 8) (insert (6, 11) (insert (14, 3) (∅)))) (insert (1, 13) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅)))))) := branch (0, 11) p615 p616
theorem p620 : Dead 21 39 (insert (1, 13) (insert (1, 8) (insert (6, 11) (insert (14, 3) (∅))))) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅))))) := branch (0, 6) p618 p619
theorem p621 : Dead 21 39 (insert (1, 8) (insert (6, 11) (insert (14, 3) (∅)))) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅))))) := branch (1, 13) p617 p620
theorem p622 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (14, 0) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅))))) := branch (1, 8) p612 p621
theorem p625 : Dead 21 39 (insert (14, 0) (insert (6, 11) (insert (14, 3) (∅)))) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅)))) := branch (11, 6) p623 p624
theorem p626 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (1, 14) (insert (1, 11) (insert (3, 6) (∅)))) := branch (14, 0) p622 p625
theorem p629 : Dead 21 39 (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅)))) (insert (0, 12) (insert (1, 3) (insert (6, 6) (insert (11, 9) (insert (1, 11) (insert (3, 6) (∅))))))) := branch (3, 16) p627 p628
theorem p631 : Dead 21 39 (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅)))) (insert (1, 3) (insert (6, 6) (insert (11, 9) (insert (1, 11) (insert (3, 6) (∅)))))) := branch (0, 12) p629 p630
theorem p634 : Dead 21 39 (insert (1, 3) (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅))))) (insert (6, 6) (insert (11, 9) (insert (1, 11) (insert (3, 6) (∅))))) := branch (6, 0) p632 p633
theorem p635 : Dead 21 39 (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅)))) (insert (6, 6) (insert (11, 9) (insert (1, 11) (insert (3, 6) (∅))))) := branch (1, 3) p631 p634
theorem p637 : Dead 21 39 (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅)))) (insert (11, 9) (insert (1, 11) (insert (3, 6) (∅)))) := branch (6, 6) p635 p636
theorem p640 : Dead 21 39 (insert (11, 9) (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅))))) (insert (5, 14) (insert (1, 11) (insert (3, 6) (∅)))) := branch (9, 3) p638 p639
theorem p642 : Dead 21 39 (insert (11, 9) (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅))))) (insert (1, 11) (insert (3, 6) (∅))) := branch (5, 14) p640 p641
theorem p643 : Dead 21 39 (insert (1, 14) (insert (6, 11) (insert (14, 3) (∅)))) (insert (1, 11) (insert (3, 6) (∅))) := branch (11, 9) p637 p642
theorem p644 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (1, 11) (insert (3, 6) (∅))) := branch (1, 14) p626 p643
theorem p647 : Dead 21 39 (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅)))) (insert (4, 4) (insert (9, 6) (insert (3, 3) (insert (3, 6) (∅))))) := branch (0, 9) p645 p646
theorem p649 : Dead 21 39 (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅)))) (insert (9, 6) (insert (3, 3) (insert (3, 6) (∅)))) := branch (4, 4) p647 p648
theorem p652 : Dead 21 39 (insert (9, 6) (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅))))) (insert (3, 3) (insert (3, 6) (∅))) := branch (14, 1) p650 p651
theorem p653 : Dead 21 39 (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅)))) (insert (3, 3) (insert (3, 6) (∅))) := branch (9, 6) p649 p652
theorem p656 : Dead 21 39 (insert (3, 3) (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅))))) (insert (1, 6) (insert (12, 3) (insert (3, 6) (∅)))) := branch (1, 7) p654 p655
theorem p658 : Dead 21 39 (insert (3, 3) (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅))))) (insert (12, 3) (insert (3, 6) (∅))) := branch (1, 6) p656 p657
theorem p660 : Dead 21 39 (insert (3, 3) (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅))))) (insert (3, 6) (∅)) := branch (12, 3) p658 p659
theorem p661 : Dead 21 39 (insert (1, 11) (insert (6, 11) (insert (14, 3) (∅)))) (insert (3, 6) (∅)) := branch (3, 3) p653 p660
theorem p662 : Dead 21 39 (insert (6, 11) (insert (14, 3) (∅))) (insert (3, 6) (∅)) := branch (1, 11) p644 p661
theorem p663 : Dead 21 39 (insert (14, 3) (∅)) (insert (3, 6) (∅)) := branch (6, 11) p605 p662
theorem p666 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (insert (3, 11) (insert (8, 6) (insert (14, 1) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅))))))) := branch (9, 5) p664 p665
theorem p668 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (insert (8, 6) (insert (14, 1) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅)))))) := branch (3, 11) p666 p667
theorem p671 : Dead 21 39 (insert (8, 6) (insert (3, 6) (insert (14, 3) (∅)))) (insert (14, 1) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅))))) := branch (9, 3) p669 p670
theorem p672 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (insert (14, 1) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅))))) := branch (8, 6) p668 p671
theorem p675 : Dead 21 39 (insert (14, 1) (insert (3, 6) (insert (14, 3) (∅)))) (insert (3, 3) (insert (11, 4) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅)))))) := branch (6, 0) p673 p674
theorem p677 : Dead 21 39 (insert (14, 1) (insert (3, 6) (insert (14, 3) (∅)))) (insert (11, 4) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅))))) := branch (3, 3) p675 p676
theorem p680 : Dead 21 39 (insert (11, 4) (insert (14, 1) (insert (3, 6) (insert (14, 3) (∅))))) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅)))) := branch (6, 9) p678 p679
theorem p681 : Dead 21 39 (insert (14, 1) (insert (3, 6) (insert (14, 3) (∅)))) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅)))) := branch (11, 4) p677 p680
theorem p682 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (insert (6, 8) (insert (0, 19) (insert (19, 0) (∅)))) := branch (14, 1) p672 p681
theorem p685 : Dead 21 39 (insert (6, 8) (insert (3, 6) (insert (14, 3) (∅)))) (insert (9, 11) (insert (9, 8) (insert (0, 19) (insert (19, 0) (∅))))) := branch (1, 17) p683 p684
theorem p687 : Dead 21 39 (insert (6, 8) (insert (3, 6) (insert (14, 3) (∅)))) (insert (9, 8) (insert (0, 19) (insert (19, 0) (∅)))) := branch (9, 11) p685 p686
theorem p689 : Dead 21 39 (insert (6, 8) (insert (3, 6) (insert (14, 3) (∅)))) (insert (0, 19) (insert (19, 0) (∅))) := branch (9, 8) p687 p688
theorem p690 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (insert (0, 19) (insert (19, 0) (∅))) := branch (6, 8) p682 p689
theorem p693 : Dead 21 39 (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅)))) (insert (0, 13) (insert (14, 1) (insert (1, 13) (insert (6, 11) (insert (19, 0) (∅)))))) := branch (3, 3) p691 p692
theorem p695 : Dead 21 39 (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅)))) (insert (14, 1) (insert (1, 13) (insert (6, 11) (insert (19, 0) (∅))))) := branch (0, 13) p693 p694
theorem p698 : Dead 21 39 (insert (14, 1) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (11, 3) (insert (1, 13) (insert (6, 11) (insert (19, 0) (∅))))) := branch (3, 11) p696 p697
theorem p700 : Dead 21 39 (insert (14, 1) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (1, 13) (insert (6, 11) (insert (19, 0) (∅)))) := branch (11, 3) p698 p699
theorem p701 : Dead 21 39 (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅)))) (insert (1, 13) (insert (6, 11) (insert (19, 0) (∅)))) := branch (14, 1) p695 p700
theorem p704 : Dead 21 39 (insert (1, 13) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (3, 11) (insert (6, 11) (insert (19, 0) (∅)))) := branch (6, 8) p702 p703
theorem p707 : Dead 21 39 (insert (3, 11) (insert (1, 13) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅)))))) (insert (6, 11) (insert (19, 0) (∅))) := branch (8, 6) p705 p706
theorem p708 : Dead 21 39 (insert (1, 13) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (6, 11) (insert (19, 0) (∅))) := branch (3, 11) p704 p707
theorem p709 : Dead 21 39 (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅)))) (insert (6, 11) (insert (19, 0) (∅))) := branch (1, 13) p701 p708
theorem p712 : Dead 21 39 (insert (6, 11) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (11, 6) (insert (3, 13) (insert (19, 0) (∅)))) := branch (11, 9) p710 p711
theorem p714 : Dead 21 39 (insert (6, 11) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (3, 13) (insert (19, 0) (∅))) := branch (11, 6) p712 p713
theorem p716 : Dead 21 39 (insert (6, 11) (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅))))) (insert (19, 0) (∅)) := branch (3, 13) p714 p715
theorem p717 : Dead 21 39 (insert (0, 19) (insert (3, 6) (insert (14, 3) (∅)))) (insert (19, 0) (∅)) := branch (6, 11) p709 p716
theorem p718 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (insert (19, 0) (∅)) := branch (0, 19) p690 p717
theorem p721 : Dead 21 39 (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))) (insert (10, 9) (insert (0, 11) (insert (8, 6) (insert (11, 1) (insert (11, 0) (∅)))))) := branch (9, 11) p719 p720
theorem p723 : Dead 21 39 (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))) (insert (0, 11) (insert (8, 6) (insert (11, 1) (insert (11, 0) (∅))))) := branch (10, 9) p721 p722
theorem p726 : Dead 21 39 (insert (0, 11) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (8, 6) (insert (11, 1) (insert (11, 0) (∅)))) := branch (14, 5) p724 p725
theorem p727 : Dead 21 39 (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))) (insert (8, 6) (insert (11, 1) (insert (11, 0) (∅)))) := branch (0, 11) p723 p726
theorem p730 : Dead 21 39 (insert (8, 6) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (3, 14) (insert (11, 1) (insert (11, 0) (∅)))) := branch (9, 8) p728 p729
theorem p732 : Dead 21 39 (insert (8, 6) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (11, 1) (insert (11, 0) (∅))) := branch (3, 14) p730 p731
theorem p733 : Dead 21 39 (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))) (insert (11, 1) (insert (11, 0) (∅))) := branch (8, 6) p727 p732
theorem p736 : Dead 21 39 (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (13, 1) (insert (3, 11) (insert (11, 3) (insert (11, 0) (∅))))) := branch (3, 3) p734 p735
theorem p739 : Dead 21 39 (insert (13, 1) (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))))) (insert (3, 11) (insert (11, 3) (insert (11, 0) (∅)))) := branch (0, 11) p737 p738
theorem p740 : Dead 21 39 (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (3, 11) (insert (11, 3) (insert (11, 0) (∅)))) := branch (13, 1) p736 p739
theorem p743 : Dead 21 39 (insert (3, 11) (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))))) (insert (11, 3) (insert (11, 0) (∅))) := branch (6, 1) p741 p742
theorem p744 : Dead 21 39 (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (11, 3) (insert (11, 0) (∅))) := branch (3, 11) p740 p743
theorem p747 : Dead 21 39 (insert (11, 3) (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))))) (insert (11, 0) (∅)) := branch (3, 3) p745 p746
theorem p748 : Dead 21 39 (insert (11, 1) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (11, 0) (∅)) := branch (11, 3) p744 p747
theorem p749 : Dead 21 39 (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))) (insert (11, 0) (∅)) := branch (11, 1) p733 p748
theorem p752 : Dead 21 39 (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (3, 16) (insert (12, 8) (insert (0, 11) (insert (8, 6) (∅))))) := branch (6, 3) p750 p751
theorem p754 : Dead 21 39 (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (12, 8) (insert (0, 11) (insert (8, 6) (∅)))) := branch (3, 16) p752 p753
theorem p756 : Dead 21 39 (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (0, 11) (insert (8, 6) (∅))) := branch (12, 8) p754 p755
theorem p759 : Dead 21 39 (insert (0, 11) (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))))) (insert (8, 6) (∅)) := branch (3, 1) p757 p758
theorem p760 : Dead 21 39 (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (insert (8, 6) (∅)) := branch (0, 11) p756 p759
theorem p763 : Dead 21 39 (insert (8, 6) (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))))) (insert (11, 4) (∅)) := branch (8, 9) p761 p762
theorem p765 : Dead 21 39 (insert (8, 6) (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))))) (∅) := branch (11, 4) p763 p764
theorem p766 : Dead 21 39 (insert (11, 0) (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅))))) (∅) := branch (8, 6) p760 p765
theorem p767 : Dead 21 39 (insert (19, 0) (insert (3, 6) (insert (14, 3) (∅)))) (∅) := branch (11, 0) p749 p766
theorem p768 : Dead 21 39 (insert (3, 6) (insert (14, 3) (∅))) (∅) := branch (19, 0) p718 p767
theorem p769 : Dead 21 39 (insert (14, 3) (∅)) (∅) := branch (3, 6) p663 p768
theorem p770 : Dead 21 39 (∅) (∅) := branch (14, 3) p430 p769
theorem lower (S : Finset Pt) (hd : Dominates 21 S) : 40 ≤ S.card := by
 by_contra! h; exact p770 S hd (by omega) (empty_subset _) (by simp)
end WagonLP21
