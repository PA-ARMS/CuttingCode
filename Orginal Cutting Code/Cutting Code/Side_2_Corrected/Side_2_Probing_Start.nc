;__________________________________________________________________________________________
;                                 Program Start Setup
;__________________________________________________________________________________________
G21                                  ; Set units to millimeters
G90                                  ; Set absolute positioning
G54                                  ; Start in G54 coordinate system
$H                                   ; Home machine
$RST=#                               ; CRITICAL: Reset all WCS offsets (G54-G59, G28, G30, G92)
G4 P1                                ; Brief pause to ensure reset is processed
;__________________________________________________________________________________________
;                                 Front Jig Move to Install Location
;__________________________________________________________________________________________
G0 X-27.523 Y-18.942                 ; Move to start position
G4 P4                                ; Wait 4 seconds
G0 Z-33
;__________________________________________________________________________________________
;                                   End of Program
;__________________________________________________________________________________________
M30                                  ; Program end and rewind

