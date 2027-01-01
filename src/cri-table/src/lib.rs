pub mod cri_table_field;
pub mod cri_table_encoding_type;
pub mod cri_table_internal;
pub mod cri_table_field_flag;
pub mod cri_table;
pub mod cri_table_row;

pub const UTF_SIGNATURE: &[u8; 4] = b"@UTF";
pub const VERSION: &str = env!("CARGO_PKG_VERSION");
