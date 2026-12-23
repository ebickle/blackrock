meta:
  id: tfa
  title: Ultima VII Type Flags and Attributes (TFA.DAT)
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
      - id: height
        type: b3
      - id: class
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
        doc: Number of additional tiles on the x-axis that the item takes up
      - id: size_y
        type: b3
        doc: Number of additional tiles on the x-axis that the item takes up
      - id: light
        type: b1
        doc: Emits light
      - id: translucent
        type: b1

enums:
  item_class:
    0: none
    1: unknown1
    2: unknown2
    3: unknown_quantity_stackable
    4: unknown4
    5: unknown5
    6: container
    7: unknown_egg_activate_on_approach
    8: spellbook
    9: unknown_barge_vehicle
    10: unknown10
    11: virtue_stone
    12: unknown_monster
    13: unknown_human
    14: unknown_building
