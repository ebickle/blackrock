meta:
  id: u7map
  title: Ultima VII Map (u7map)
  application: Ultima VII
  endian: le
  bit-endian: be

seq:
  - id: regions
    type: region
    repeat: expr
    repeat-expr: 12*12

types:
  region:
    seq:
      - id: chunk_ids
        type: u2
        repeat: expr
        repeat-expr: 16*16
