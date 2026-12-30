;; Disassembled with BadBoy Disassembler: https://github.com/daid/BadBoy

INCLUDE "include/hardware.inc"
INCLUDE "include/macros.inc"
INCLUDE "include/charmaps.inc"
INCLUDE "include/constants.inc"

SECTION "bank08", ROMX[$4000], BANK[$08]

INCLUDE "data/map/headers.asm"

INCLUDE "data/metatiles.asm"

INCLUDE "data/xptable.asm"

INCLUDE "data/scriptPointers.asm"
    db   $69, $2a, $18, $68, $ea, $17, $2a, $a3        ;; 08:5999 ????????
    db   $4b, $a6, $0f, $4b, $66, $19, $4b, $26        ;; 08:59a1 ????????
    db   $0f, $4a, $e6, $19, $4a, $a6, $0f, $6b        ;; 08:59a9 ????????
    db   $63, $4f, $1c, $25, $68, $46, $6c, $52        ;; 08:59b1 ????????
    db   $1a, $29, $e8, $59, $ea, $52, $1a, $86        ;; 08:59b9 ????????
    db   $92, $15, $b3, $00, $14, $f6, $00, $19        ;; 08:59c1 ????????
    db   $a1, $00, $19, $e5, $00, $13, $a8, $00        ;; 08:59c9 ????????
    db   $13, $e4, $06, $15, $64, $05, $19, $28        ;; 08:59d1 ????????
    db   $04, $15, $30, $04, $2b, $ec, $4d, $75        ;; 08:59d9 ????????
    db   $1e, $4c, $75, $14, $2c, $b3, $4d, $34        ;; 08:59e1 ????????
    db   $0e, $6c, $b4, $4c, $0d, $2c, $b0, $4d        ;; 08:59e9 ????????
    db   $31, $0e, $6c, $b1, $4c, $0d, $2c, $ad        ;; 08:59f1 ????????
    db   $4d, $2e, $0e, $6c, $ae, $4c, $0d             ;; 08:59f9 ???????

gfxBlankTiles08:
    dw   `00000000                                     ;; 08:5a00 $00 $00
    dw   `00000000                                     ;; 08:5a02 $00 $00
    dw   `00000000                                     ;; 08:5a04 $00 $00
    dw   `00000000                                     ;; 08:5a06 $00 $00
    dw   `00000000                                     ;; 08:5a08 $00 $00
    dw   `00000000                                     ;; 08:5a0a $00 $00
    dw   `00000000                                     ;; 08:5a0c $00 $00
    dw   `00000000                                     ;; 08:5a0e $00 $00

    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:5a10 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:5a18 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:5a20 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:5a28 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:5a30 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:5a38 ????????

;@gfximg name=player width=2 height=38
gfxPlayer:
    INCBIN "player.bin"                                ;; 08:5a40

;@gfximg name=chest width=2 height=3
gfxChest:
    INCBIN "chest.bin"                                 ;; 08:5f00

;@gfximg name=hand_spark width=2 height=5
gfxHand:
    INCBIN "hand_spark.bin"                            ;; 08:5f60

;@gfximg name=chocobo width=2 height=24
gfxChocobo:
    INCBIN "chocobo.bin"                               ;; 08:6000

;@gfximg name=minecart width=2 height=6
gfxMinecart:
    INCBIN "minecart.bin"                              ;; 08:6300
;@gfximg name=cloud width=2 height=2
    INCBIN "cloud.bin"                                 ;; 08:63c0

;@gfximg name=moogle width=2 height=12
gfxMoogle:
    INCBIN "moogle.bin"                                ;; 08:6400
;@gfximg name=chocobo2 width=2 height=12
    INCBIN "chocobo2.bin"                              ;; 08:6580

;@gfximg name=statusbar width=16 height=3
gfxStatusBar:
    INCBIN "statusbar.bin"                             ;; 08:6700
;@gfximg name=font width=16 height=6
    INCBIN "font.bin"                                  ;; 08:6a00

;@gfximg name=attack/sword width=2 height=6
gfxAttackSword:
    INCBIN "attack/sword.bin"                          ;; 08:7000

;@gfximg name=attack/axe width=2 height=6
gfxAttackAxe:
    INCBIN "attack/axe.bin"                            ;; 08:70c0

;@gfximg name=attack/morning_star width=2 height=6
gfxAttackMorningStar:
    INCBIN "attack/morning_star.bin"                   ;; 08:7180

;@gfximg name=attack/sickle width=2 height=6
gfxAttackSickle:
    INCBIN "attack/sickle.bin"                         ;; 08:7240

;@gfximg name=attacks1 width=6 height=1
data_08_7300:
    INCBIN "attacks1.bin"                              ;; 08:7300

;@gfximg name=attacks2 width=14 height=1
data_08_7360:
    INCBIN "attacks2.bin"                              ;; 08:7360

;@gfximg name=attack/mattok width=2 height=6
gfxAttackMattok:
    INCBIN "attack/mattok.bin"                         ;; 08:7440

;@gfximg name=attacks3 width=2 height=4
data_08_7500:
    INCBIN "attacks3.bin"                              ;; 08:7500

data_08_7580:
    db   $00, $00, $00, $00, $00, $00, $01, $01        ;; 08:7580 ????????
    db   $06, $07, $05, $06, $0b, $0c, $0b, $0c        ;; 08:7588 ????????
    db   $00, $00, $00, $00, $00, $00, $80, $80        ;; 08:7590 ????????
    db   $60, $e0, $a0, $60, $d0, $30, $d0, $30        ;; 08:7598 ????????
    db   $0b, $0c, $05, $06, $06, $07, $01, $01        ;; 08:75a0 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:75a8 ????????
    db   $d0, $30, $a0, $60, $60, $e0, $80, $80        ;; 08:75b0 ????????
    db   $00, $00, $00, $00, $00, $00, $00, $00        ;; 08:75b8 ????????
    db   $00, $00, $03, $03, $0c, $0f, $11, $1e        ;; 08:75c0 ????????
    db   $27, $38, $2f, $30, $4f, $70, $5f, $60        ;; 08:75c8 ????????
    db   $00, $00, $c0, $c0, $30, $f0, $88, $78        ;; 08:75d0 ????????
    db   $e4, $1c, $f4, $0c, $f2, $0e, $fa, $06        ;; 08:75d8 ????????
    db   $5f, $60, $4f, $70, $2f, $30, $27, $38        ;; 08:75e0 ????????
    db   $11, $1e, $0c, $0f, $03, $03, $00, $00        ;; 08:75e8 ????????
    db   $fa, $06, $f2, $0e, $f4, $0c, $e4, $1c        ;; 08:75f0 ????????
    db   $88, $78, $30, $f0, $c0, $c0, $00, $00        ;; 08:75f8 ????????

;@gfximg name=effect/snowman width=2 height=2
gfxSnowman:
    INCBIN "effect/snowman.bin"                        ;; 08:7600

;@gfximg name=attack/ice width=2 height=10
gfxAttackIce:
    INCBIN "attack/ice.bin"                            ;; 08:7640

;@gfximg name=attack/fire width=2 height=6
gfxAttackFire:
    INCBIN "attack/fire.bin"                           ;; 08:7780

;@gfximg name=attacks4 width=2 height=8
data_08_7840:
    INCBIN "attacks4.bin"                              ;; 08:7840

;@gfximg name=attacks5 width=1 height=1
data_08_7940:
    INCBIN "attacks5.bin"                              ;; 08:7940

;@gfximg name=attacks6 width=2 height=2
data_08_7950:
    INCBIN "attacks6.bin"                              ;; 08:7950

;@gfximg name=attacks7 width=2 height=2
data_08_7990:
    INCBIN "attacks7.bin"                              ;; 08:7990

;@gfximg name=attacks8 width=2 height=31
data_08_79d0:
    INCBIN "attacks8.bin"                              ;; 08:79d0

;@gfximg name=attacks9 width=2 height=5
data_08_7db0:
    INCBIN "attacks9.bin"                              ;; 08:7db0

entryPointTableBank08:
    call_to_bank_target scanRoomForNpcPlacementOptions

; Make a list of all possible NPC placement options in y=[02,0c] and x=[02,10]
; Input A = spawning NPC collision flags
; This function is 231 bytes long
scanRoomForNpcPlacementOptions:

; Save collision bit check information based on NPC spawn type into B
; This remapping is done to save time and space later
    and  A, $07
    cp   A, $01
    jr   Z, .land
    cp   A, $05
    jr   Z, .water
    ld   B, $00 ; simply signifies not water or land
    jr   .typing_done
.water:
    ld   B, $80 ; water top tile bit checked from LSB of metatile attributes
    jr   .typing_done
.land:
    ld   B, $20 ; land top tile bit checked from LSB of metatile attributes
.typing_done:

; Get player position in DE
    call getPlayerNearestTilePosition

; Store the player position in HRAM scratch space for easy access
; This may be overwritten by the last position placement option,
; but if that happens this data will no longer be necessary.
    ld   HL, hScratch
    ld   A, D
    ld   [HL+], A
    ld   [HL], E
    ld   E, B

; Backup stack pointer, stack operations will be used to speed up processing
    ld   [wStackPointerBackupLow], SP

; Disable interrupts and load in the scratch location
; into the stack pointer for fast writes.
; Start the stack pointer at the end of the buffer.
    di
    ld   SP, wSpawnPlacementScratch+331

; Load pointer to appropriate starting point in metatile attribute cache.
; There are 8x10 (rows by columns) metatiles on screen, but only the inner
; 6x8 are considered for potential spawn locations. So set the array to:
; 2 bytes per metatile * (6 rows * 10 columns + 8 columns) + 1 for MSB = 137
    ld   HL, wMetatileAttributeCache+137

; B = starting row to check (1 metatile up from the bottom)
; C = 0 to speed up assumptions in loop instructions
    ld   BC, $0c00

.loop_outer:
; Loop over each relevant metatile row.

; D is used for processing flags throughout the procedure.
; The bit flags are described below
; Bits 3/4 and 6/7 are intentionally duplicated for speed improvements
;
; bit 0: current metatile bottom half clear
; bit 1: current metatile top half clear
; bit 2: bottom position passed y prox check
; bit 3: top position passed y prox check
; bit 4: rightward metatile bottom half clear
; bit 5: rightward metatile top half clear
; bit 6: bottom position passed y prox check
; bit 7: top position passed y prox check
    ld   D, C ; Reset flags. C guaranteed to be 0 at this point

; Load player y position into C
    ldh  A, [hScratch]
    ld   C, A

; Do proximity checks in y direction
.start_y_prox_check:
    ld   A, C
    sub  A, B ; subtract candidate placement y position from player y position
    bit  7, A ; check for carry or if player position was FF (8px off top edge)
    jr   Z, .verify_y_distance
    cpl ; complement then increment to turn a negative number positive
    inc  A
.verify_y_distance:
    cp   A, $04
    bit  0, B ; currently considering a placement at the top of the tile?
; NOTE: bit command does not affect the carry flag from the previous cp
    jr   Z, .check_above ; this is the bottom of the tile, branch logic
    jr   C, .y_prox_check_complete ; too close, end the proximity check
    set  3, D ; top placement position is sufficiently distant from the player
    jr   .y_prox_check_complete
.check_above:
    dec  B ; check one position placement position higher next
    jr   C, .start_y_prox_check ; too close, loop the proximity check
    set  2, D ; bottom placement position is sufficiently distant from the player
    jr   .start_y_prox_check ; restart loop
.y_prox_check_complete:
    inc  B ; reset B from the y proximity check

; Set both top and bottom nibble to have the same y proximity flags
    ld   A, D
    swap A
    or   A, D
    ld   D, A

    ld   C, $10 ; starting x metatile position on the right

.loop_inner:
; Loop over each relevant metatile in the current row.
; For each metatile, we analyze its collision flags then check
; 4 potential placement positions in the following order:
; -- bottom left (spawn sprite is centered on the metatile)
; -- top left (spawn sprite is 8px offset up from the metatile)
; -- bottom right (spawn sprite is 8px offset right from the metatile)
; -- top right (spawn sprite is 8px offset up & right from the metatile)

; Analyze the metatile collision flags and set algorithm flags accordingly
; - Land:  The metatile bottom/top halves are separately considered, but if
;          either is blocked, then spawns cannot be horizontally centered
; - Water: The metatile bottom/top halves are separately considered
; - Air:   The whole metatile is either clear or blocked
    ld   A, E ; Load tile type
    and  A, A
    jr   NZ, .land_water_collision_check
    ld   A, [HL-] ; air metatiles check the upper byte of the attributes
    and  A, $04 ; check if metatile is clear for air units
    jr   Z, .finish_collision_check
    set  1, D ; top half clear
    inc  D ; bottom half clear, faster than set 0, D
    jr   .finish_collision_check
.land_water_collision_check:
    dec  HL ; land/water metatiles check the lower byte of the attributes
    and  A, [HL] ; check if top is clear
    jr   Z, .check_bottom ; if not, skip to the bottom
    set  1, D ; top half clear
.check_bottom:
    ld   A, E
    rrca
    and  A, [HL] ; check if bottom is clear
    jr   Z, .finish_collision_check
    inc  D ; bottom half clear, faster than set 0, D
.finish_collision_check:
    dec  HL ; move metatile attr pointer down for next loop iteration

; Passed the collision test, now check for proximity to player.
; NPC cannot be placed within 4 tile positions of the player.
; Given sprites are 2 tiles wide, this translate to requiring
; NPCs to be at least 1 metatile apart from the player.
    ld   A, D
    and  A, $03
    jr   Z, .positions_blocked ; all metatile positions blocked

; Check if only the top/bottom of a land tile is set
; If so, the center of the tile is blocked
    cp   A, $03
    jr   NC, .proximity_test ; both top/bottom are open, proceed as normal
    bit  5, E ; signifies land tile
    jr   NZ, .prepare_for_right_column ; land tile, skip to the right x position
.proximity_test:
    bit  0, D ; is the section of tile collision free?
    jr   Z, .check_next ; if not, go to the next position
    bit  2, D ; is this position already over a metatile away in the y direction?
    jr   NZ, .write_spawn_placement_option ; yes, shortcut checking x-direction
    ldh  A, [hScratch+1] ; load player x position
    sub  A, C ; subtract candidate placement x position from player x position
    bit  7, A ; check for carry or if player position was FF (8px off left edge)
    jr   Z, .verify_x_distance ; if so, skip ahead
    cpl ; complement then increment to turn a negative number positive
    inc  A
.verify_x_distance:
    cp   A, $04
    jr   C, .check_next ; too close, try next position
.write_spawn_placement_option:
    push BC ; all tests passed, use the SP to write to wSpawnPlacementScratch
.check_next:
    bit  0, B ; currently considering a placement at the top of the tile?
    jr   NZ, .continue_x ; if so, see if we can move right next
    dec  B ; otherwise move to considering top of tile
    rrc  D ; roll flags to the right to consider the top section in the loop
    ld   A, B
    dec  A
    jr   Z, .continue_x ; if this is y position 1, skip it by original design
    jr   .proximity_test ; start over at new y position
.continue_x:
    bit  0, C ; currently considering a placement on the right side of the tile?
    jr   NZ, .complete_check ; if so, we're already done
; Otherwise, roll back B and D to their original state
    inc  B
    rlc  D
.prepare_for_right_column:
    inc  C ; move to the right side of the tile
    ld   A, D
    swap D ; now swap D flag nibbles
    or   A, $f0
    and  A, D ; and the two metatiles' collision results
; This code also moves this inner_loop's collision results into the upper
; nibble for the next iteration of inner_loop to use
    ld   D, A
    jr   .proximity_test ; start over at new x position
.complete_check:
; Roll back B, C, and D to original positions
    inc  B
    dec  C
    rlc  D
    jr   .finish_proximity_check
.positions_blocked:
; In this case, just ensure collision results are stored in the
; upper nibble of D for the next iteration of inner_loop
    swap D
.finish_proximity_check:

; Reset current metatile collision flags for next loop iteration
    res  0, D
    res  1, D

; Move left by two (since we consider spawn positions in quads)
    dec  C
    dec  C
    jr   NZ, .loop_inner

; Move up by two (since we consider spawn positions in quads)
    dec  B
    dec  B
    jr   Z, .all_done

; Reduce metatile attr pointer by 4 to move to the next row above
    ld   A, L
    sub  A, $04
    ld   L, A
    jp   NC, .loop_outer
    dec  H
    jp   .loop_outer

.all_done:

; Store ending stack pointer into DE
    ld   HL, SP+0
    ld   D, H
    ld   E, L

; Restore stack pointer and reenable interrupts
    ld   HL, wStackPointerBackupLow
    ld   A, [HL+]
    ld   H, [HL]
    ld   L, A
    ld   SP, HL
    ei

; Determine number of bytes written via SP
    ld   HL, wSpawnPlacementScratch+331
    call sub_HL_DE

; Divide by two, this is the number of possible positions (max 165)
    ld   A, L
    rr   H
    rra
    ld   [wSpawnPlacementScratch], A ; store result in first byte of buffer
    ret

ds 199 ; Free space
