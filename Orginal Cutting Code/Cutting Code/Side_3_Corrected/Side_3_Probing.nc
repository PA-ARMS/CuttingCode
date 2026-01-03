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
;                                 Spindle Startup Sequence
;__________________________________________________________________________________________
M3 S5000                             ; Start spindle at 5000 RPM
G4 P5                                ; Wait 5 seconds for spindle to reach speed
S8000                                ; Increase to 8000 RPM
G4 P2                                ; Wait 2 seconds
S5000                                ; Decrease to 5000 RPM
G4 P2                                ; Wait 2 seconds

;__________________________________________________________________________________________
;                                   Y-Axis Probing
;__________________________________________________________________________________________
G0 X-50.000 Y-222.500                ; Move to probing start position
G4 P1                                ; Brief pause to ensure position
G0 Z-35.820                          ; Lower to probe height
G4 P1                                ; Brief pause before probe
G55                                  ; Switch to G55 for probing
G91                                  ; Switch to incremental mode
G38.2 Y-5 F30                        ; Probe Y axis (with error detection)
G90                                  ; Back to absolute mode
G4 P0.5                              ; Brief pause after probe contact
G20                                  ; Switch to inches for offset
G10 L20 P2 Y0.5208                   ; Set Y offset in G55 (-13.229 mm)
G21                                  ; Switch back to millimeters
G54                                  ; Switch back to G54
G4 P1                                ; Ensure coordinate change is processed
G0 Z-0.5                             ; Move Z Axis to Safe Location
;__________________________________________________________________________________________
;                                   X-Axis Probing
;__________________________________________________________________________________________
G0 X-38.00 Y-239.820                 ; Move to probing location for X axis
G4 P1                                ; Brief pause to ensure position
G0 Z-35.820                          ; Lower to probe height
G4 P1                                ; Brief pause before probe
G55                                  ; Switch to G55 for probing
G91                                  ; Switch to incremental mode
G38.2 X-5 F30                        ; Probe X axis (with error detection)
G90                                  ; Back to absolute mode
G4 P0.5                              ; Brief pause after probe contact
G20                                  ; Switch to inches for offset
G10 L20 P2 X0.5207                   ; Set X offset in G55 (13.225 mm)
G21                                  ; Switch back to millimeters
G54                                  ; Switch back to G54
G4 P1                                ; Ensure coordinate change is processed
G0 Z-0.5                             ; Move Z Axis to Safe Location
;__________________________________________________________________________________________
;                                   Z-Axis Probing
;__________________________________________________________________________________________
G0 X-47.173 Y-234.658                ; Move to probing location for Z axis
G4 P1                                ; Brief pause to ensure position
G0 Z-30.00                           ; Lower to probe height
G4 P1                                ; Brief pause before probe
G55                                  ; Switch to G55 for probing
G91                                  ; Switch to incremental mode
G38.2 Z-5 F30                        ; Probe Z axis (with error detection)
G90                                  ; Back to absolute mode
G4 P0.5                              ; Brief pause after probe contact
G20                                  ; Switch to inches for offset
G10 L20 P2 Z0.6880                   ; Set Z offset in G55 (17.475 mm)
G21                                  ; Switch back to millimeters
G54                                  ; Switch back to G54
G4 P1                                ; Ensure coordinate change is processed
;__________________________________________________________________________________________
;                                   Move To G55 Home Position
;__________________________________________________________________________________________
G0 Z-0.5                             ; Raise Z to higher safe height
G4 P1                                ; Brief pause before Moving to new Home Position
G55                                  ; Switch to new work origin 
G0 X0 Y0                             ; Ending at new home position for milling operations 

;__________________________________________________________________________________________
;                                   End of Program
;__________________________________________________________________________________________
M5                                   ; Stop spindle
M30                                  ; Program end and rewind

