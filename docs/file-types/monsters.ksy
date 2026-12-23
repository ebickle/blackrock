meta:
  id: monsters
  title: Ultima VII Monsters (MONSTERS.DAT)
  application: Ultima VII
  file-extension: dat
  endian: le
  bit-endian: be

seq:
  - id: num_monsters
    type: u1
  - id: monsters
    type: monster
    repeat: expr
    repeat-expr: num_monsters

types:
  monster:
    seq:
      - id: type_id
        type: u2
      - id: sleep_immune
        type: b1
      - id: charm_immune
        type: b1
      - id: strength
        type: b6
      - id: curse_immune
        type: b1
      - id: paralysis_immune
        type: b1
      - id: dexterity
        type: b6
      - id: poison_immune
        type: b1
      - id: score1
        type: b1
        doc: Adds 1 to score when defeated
      - id: intelligence
        type: b6
      - id: alignment
        type: b2
        enum: alignment
      - id: combat
        type: b6
      - id: splits
        type: b1
        doc: Creature splits when damaged
      - type: b1
      - type: b1
      - type: b1
      - id: armor
        type: b4
      - id: reserved1
        size: 1
      - id: range
        type: b4
      - id: damage
        type: b4
      - id: can_fly
        type: b1
      - id: can_swim
        type: b1
      - id: can_walk
        type: b1
      - id: is_ethereal
        type: b1
      - id: no_corpse
        type: b1
      - id: score2
        type: b1
        doc: Adds 2 to score when defeated
      - id: is_invisible
        type: b1
      - id: can_see_invisible
        type: b1
      - size: 2
      - id: reserved2
        type: b4
      - id: bloodless
        type: b1
      - id: mute
        type: b1
      - id: reserved3
        type: b2
      - id: combat_behavior
        type: b3
        enum: combat_behavior
      - id: reserved4
        type: b5
      - id: equipment
        type: u1
      - id: reserved5
        size: 2
      - id: attack_sound
        type: u2
      - id: reserved6
        size: 6

enums:
  alignment:
    0: neutral
    1: good
    2: evil
    3: chaotic

  combat_behavior:
    0: fearful
    1: predatory
    2: aggressive
    3: tactical
    4: berserk
