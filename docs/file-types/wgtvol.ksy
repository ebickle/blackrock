meta:
  id: wgtvol_dat
  title: Ultima VII Type Weights and Volumes (wgtvol.dat)
  application: Ultima VII
  file-extension: dat
  endian: le
  bit-endian: be

seq:
  - id: type_weight_volumes
    type: type_weight_volume
    repeat: expr
    repeat-expr: 1024

types:
  type_weight_volume:
    seq:
      - id: weight
        type: u1
      - id: volume
        type: u1
