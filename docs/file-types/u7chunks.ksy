meta:
  id: u7chunks
  title: Ultima VII Map Chunks (u7chunks)
  application: Ultima VII
  endian: le
  bit-endian: be

seq:
  - id: chunks
    type: chunk
    repeat: expr
    repeat-expr: _io.size / sizeof<chunk>

types:
  chunk:
    seq:
      - id: chunk_cells
        type: chunk_cell
        repeat: expr
        repeat-expr: 16*16
  chunk_cell:
    seq:
      - id: flipped
        type: b1
      - id: frame
        type: b5
      - id: type
        type: b10
