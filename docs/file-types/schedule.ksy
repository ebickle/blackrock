meta:
  id: schedule_dat
  title: Ultima VII NPC Schedules (schedule.dat)
  application: Ultima VII
  file-extension: dat
  endian: le
  bit-endian: be

seq:
  - id: num_schedules
    type: u2
  - id: schedules
    type: schedule
    repeat: expr
    repeat-expr: num_schedules

types:
  schedule:
    seq:
      - id: time
        type: b3
        doc: Multiply by three to get the hour of the day (5x3 = 15 = 3:00 PM)
      - id: work_type
        type: b5
        enum: work_type
      - id: x
        type: u1
        doc: X-coordinate within region
      - id: y
        type: u1
        doc: Y-coordinate within region
      - id: region
        type: u1
        doc: Region number

enums:
  work_type:
    0: combat
    1: horizontal_pace
    2: vertical_pace
    3: talk
    4: dance
    5: eat
    6: farm
    7: tend_shop
    8: miner
    9: hound
    10: stand
    11: loiter
    12: wander
    13: blacksmith
    14: sleep
    15: wait
    16: major_sit
    17: graze
    18: blake
    19: sew
    20: shy
    21: lab
    22: thief
    23: waiter
    24: special
    25: kid_games
    26: eat_at_inn
    27: duel
    28: preach
    29: patrol
    30: desk
    31: follow_avatar
    32: goto_item
    33: grab_item
    34: drop_item
    35: sit
    36: fill_bucket
    37: read
    38: pay_respects
    39: fill_water_trough
    40: archery
    41: fencing
    42: ready_hand
    43: pause
    44: move_item
    45: check_light
    46: tag
    47: hack_sit
    48: arrest
    49: goto_sch_d
    50: goto_rem_l
    51: check_shutters
    52: check_area
