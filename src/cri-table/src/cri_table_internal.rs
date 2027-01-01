pub struct CriTableHeader {
    length: u32,
    unknown_byte: u8,
    encoding_type: u8,
    rows_position: u16,
    string_pool_position: u32,
    data_pool_position: u32,
    table_name_position: u32,
    table_name: String,
    field_count: u32,
    row_length: u16,
    row_count: u32,
}
