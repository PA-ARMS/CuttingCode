;__________________________________________________________________________________________
;                                   Program Start Setup
;__________________________________________________________________________________________
G21                                  ; Set units to millimeters
G90                                  ; Set absolute positioning
G54                                  ; Start in G54 coordinate system
$H                                   ; Home machine
$RST=#                               ; CRITICAL: Reset all WCS offsets (G54-G59, G28, G30, G92)
G4 P0.5                              ; Brief pause to ensure reset is processed
;__________________________________________________________________________________________
;                                   Spindle Startup Sequence (Optimized)
;__________________________________________________________________________________________
M3 S5000                             ; Start spindle at 5000 RPM
G4 P3                                ; Reduced wait time (3 seconds)
S8000                                ; Increase to 8000 RPM
G4 P1                                ; Reduced wait time (1 second)
S5000                                ; Decrease to 5000 RPM
G4 P1                                ; Reduced wait time (1 second)
;__________________________________________________________________________________________
;                                   Y-Axis Probing
;__________________________________________________________________________________________
G0 X-41.003 Y-31.160                 ; Move to probing start position
G0 Z-11.500                          ; Lower to probe height
G91                                  ; Switch to incremental mode
G38.2 Y20 F30                        ; Probe Y axis (incremental 20mm move)
G90                                  ; Back to absolute mode
G0 Z-0.5                             ; Move Z Axis to Safe Location
;__________________________________________________________________________________________
;                                   X-Axis Probing
;__________________________________________________________________________________________
G0 X-23.173 Y-13.663                 ; Move to probing location for X axis
G0 Z-11.500                          ; Lower to probe height
G91                                  ; Switch to incremental mode
G38.2 X-20 F30                       ; Probe X axis (incremental -20mm move)
G90                                  ; Back to absolute mode
G0 Z-0.5                             ; Move Z Axis to Safe Location
;__________________________________________________________________________________________
;                                   Z-Axis Probing
;__________________________________________________________________________________________
G0 X-35.105 Y-20.783                 ; Move to probing location for Z axis
G0 Z-3.600                           ; Lower to probe height
G91                                  ; Switch to incremental mode
G38.2 Z-20 F30                       ; Probe Z axis (incremental -20mm move)
G90                                  ; Back to absolute mode
G0 Z-0.5                             ; Move Z Axis to Safe Location
;__________________________________________________________________________________________
;                                   Set All G55 Offsets (Batch Operation)
;__________________________________________________________________________________________
G20                                  ; Switch to inches for all offset calculations
G10 L20 P2 Y-0.5208                  ; Set Y offset in G55 (-13.229 mm)
G10 L20 P2 X0.5207                   ; Set X offset in G55 (13.225 mm)
G10 L20 P2 Z0.0                      ; Set Z offset in G55
G21                                  ; Switch back to millimeters
;__________________________________________________________________________________________
;                                   Move To G55 Home Position
;__________________________________________________________________________________________
G55                                  ; Switch to new work origin 
G0 X0 Y0                             ; Ending at new home position for milling operations 
;__________________________________________________________________________________________
;                                   End of Program
;__________________________________________________________________________________________
M5                                   ; Stop spindle
M30                                  ; Program end and rewind



