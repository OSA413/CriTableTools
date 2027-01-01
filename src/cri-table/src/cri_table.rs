use common_binary::{binary_reader, endianness::Endianness, error::CommonBinaryError};

use crate::{UTF_SIGNATURE, cri_table_field::CriTableField, cri_table_row::CriTableRow};

pub struct CriTable {
    pub length: u32,
    pub unknown_byte: u8,
    pub encoding_type: u8,
    pub rows_position: u16,
    pub string_pool_position: u32,
    pub data_pool_position: u32,
    pub table_name_position: u32,
    pub table_name: String,
    pub field_count: u32,
    pub row_length: u16,
    pub row_count: u32,
    pub name: String,
    pub fields: Vec<CriTableField>,
    pub rows: Vec<CriTableRow>,
}

impl CriTable {
    pub fn is_utf_table(source: &Vec<u8>, pointer: usize) -> bool {
        // TODO: add boundary check
        // or add a function like binary_reader::string with length limit
        source[pointer..pointer + UTF_SIGNATURE.len()] == UTF_SIGNATURE.to_vec()
    }

    pub fn from_bytes(source: &Vec<u8>, pointer: usize) -> Result<CriTable, CommonBinaryError> {
        if !CriTable::is_utf_table(&source, pointer) {
            return Err(CommonBinaryError::ProvidedSourceIsNotOfExpectedFormat("Expected a UTF table".to_string()));
        }

        let length = binary_reader::u32::read(&source, pointer + 0x4, &Endianness::Big, "length of UTF table")? + 0x8;
        let unknown_byte = binary_reader::u8::read(&source, pointer + 0x8, "unknown_byte of UTF table")?;
        let encoding_type = binary_reader::u8::read(&source, pointer + 0x9, "encoding_type of UTF table")?;

        todo!();
    }
}