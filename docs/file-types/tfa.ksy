meta:
  id: tfa_dat
  title: Ultima VII Type Flags and Attributes (tfa.dat)
  application: Ultima VII
  file-extension: dat
  endian: le
  bit-endian: be

seq:
  - id: item_types
    type: item_type
    repeat: expr
    repeat-expr: 1024

types:
  item_type:
    seq:
      - id: has_sound
        type: b1
        doc: Plays a sound effect when active or animated
      - id: rotatable
        type: b1
        doc: Can be rotated 90 degrees
      - id: animated
        type: b1
      - id: solid
        type: b1
        doc: Blocks movement and can be stood on
      - id: water
        type: b1
      - id: size_z
        type: b3
      - id: item_class
        type: b4
        enum: item_class
      - id: hazard
        type: b1
        doc: Inflicts damage or status effects when stepped on
      - id: door
        type: b1
      - id: vehicle_part
        type: b1
        doc: Part of a vehicle
      - id: unclickable
        type: b1
        doc: Mouse clicks pass through
      - id: size_x
        type: b3
        doc: Size of item on the x-axis, minus 1
      - id: size_y
        type: b3
        doc: Size of item on the y-axis, minus 1
      - id: light
        type: b1
        doc: Emits light
      - id: translucent
        type: b1

enums:
  item_class:
    0: none
    1: unknown_records
    2: unknown_quality
    4: unknown_hp
    5: unknown_quality_flags
    6: container
    7: trigger
    8: spellbook
    9: vehicle
    10: reserved
    11: virtue_stone
    12: creature
    13: human
    14: unknown_building
