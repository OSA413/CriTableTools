use crate::{cri_table_field::CriTableField, cri_table_row::CriTableRow};

pub struct CriTable {
    pub name: String,
    pub fields: Vec<CriTableField>,
    pub rows: Vec<CriTableRow>,
}
