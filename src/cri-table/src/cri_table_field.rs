use crate::cri_table_field_flag::CriTableFieldFlag;

pub enum CriFieldValue {
    Byte(u8),
    SByte(i8),
    UInt16(u16),
    Int16(i16),
    UInt32(u32),
    Int32(i32),
    UInt64(u64),
    Int64(i64),
    Single(f32),
    Double(f64),
    String(String),
    Data(Vec<u8>),
    Guid(u128),
}

pub enum CriFieldType {
    Byte,
    SByte,
    UInt16,
    Int16,
    UInt32,
    Int32,
    UInt64,
    Int64,
    Single,
    Double,
    String,
    Data,
    Guid,
}

impl CriFieldType {
    pub fn get_null_value(&self) -> CriFieldValue {
        match self {
            CriFieldType::Byte => CriFieldValue::Byte(0),
            CriFieldType::SByte => CriFieldValue::SByte(0),
            CriFieldType::UInt16 => CriFieldValue::UInt16(0),
            CriFieldType::Int16 => CriFieldValue::Int16(0),
            CriFieldType::UInt32 => CriFieldValue::UInt32(0),
            CriFieldType::Int32 => CriFieldValue::Int32(0),
            CriFieldType::UInt64 => CriFieldValue::UInt64(0),
            CriFieldType::Int64 => CriFieldValue::Int64(0),
            CriFieldType::Single => CriFieldValue::Single(0.0),
            CriFieldType::Double => CriFieldValue::Double(0.0),
            CriFieldType::String => CriFieldValue::String(String::new()),
            CriFieldType::Data => CriFieldValue::Data(vec![]),
            CriFieldType::Guid => CriFieldValue::Guid(0),
        }
    }
}

pub struct CriTableField {
    pub flag: CriTableFieldFlag,
    pub name: String,
    pub position: u32,
    pub length: u32,
    pub offset: u32,
    pub value: CriFieldValue,
}
