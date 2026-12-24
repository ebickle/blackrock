meta:
  id: u7chunks
  title: Ultima VII Map Chunks (u7chunks)
  application: Ultima VII
  endian: le
  bit-endian: be

seq:
  - id: chunks
    type: chunk
    repeat: eos

types:
  chunk:
    seq:
      - id: chunk_cells
        type: chunk_cell
        repeat: expr
        repeat-expr: 256
  chunk_cell:
    seq:
      - id: flipped
        type: b1
      - id: frame
        type: b5
      - id: type
        type: b10
