meta:
  id: occlude_dat
  title: Ultima VII Type Occlusions (occlude.dat)
  application: Ultima VII
  file-extension: dat
  endian: le
  bit-endian: be

seq:
  - id: type_occlusions
    type: type_occlusion
    repeat: expr
    repeat-expr: 1024

types:
  type_occlusion:
    seq:
      - id: occluded
        type: b1
