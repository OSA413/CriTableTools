/*

Based on Skyth's CsbEditor and SonicAudioLib

Therefore the license:

Copyright (c) 2019 Skyth
Copyright (c) 2027 Oleg "OSA413" Sokolov

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

*/

#pragma endian big
import std.core;

enum CriFieldType: u8 {
    Name = 16,
    DefaultValue = 32,
    RowStorage = 64,
     
    Byte = 0,
    SByte = 1,
    UInt16 = 2,
    Int16 = 3,
    UInt32 = 4,
    Int32 = 5,
    UInt64 = 6,
    Int64 = 7,
    Single = 8,
    Double = 9,
    String = 10,
    Data = 11,
    Guid = 12,

    TypeMask = 15,
};

// In the original code there was a read of each row of packed fields, incrementing one row at a time and remembering each displacement of the fields relative to their rows
// For simplicity sake, and since row is of a fixed size, we won't accout for displacement of the fields
// instead we will read each row's packed field's flag every time to "put" row's value in to the structure
// But I guess that's what the SonicAudioLib's code does anyway
// The most confusing part is that in CriTable the "table" part is as in a database table, not an excel table

// Rows and Fields as in a database
struct CriTableFieldOfRow {
    u8 field_flag = parent.parent.fields[std::core::array_index()].flag;
    
    if ((field_flag & CriFieldType::RowStorage) == CriFieldType::RowStorage) {
        if ((field_flag & CriFieldType::Guid) == CriFieldType::Guid) {
            u128 value;
        } else if ((field_flag & CriFieldType::Data) == CriFieldType::Data) {
            u32 value_position;
            u32 value_length;
            u8 value[value_length] @ 0x8
                + parent.parent.data_pool_position
                + value_position;
        } else if ((field_flag & CriFieldType::String) == CriFieldType::String) {
            u32 value_position;
            char value[] @ 0x8
                + parent.parent.string_pool_position
                + value_position;
        } else if ((field_flag & CriFieldType::Double) == CriFieldType::Double) {
            double value;
        } else if ((field_flag & CriFieldType::Single) == CriFieldType::Single) {
            float value;
        } else if ((field_flag & CriFieldType::Int64) == CriFieldType::Int64) {
            s64 value;
        } else if ((field_flag & CriFieldType::UInt64) == CriFieldType::UInt64) {
            u64 value;
        } else if ((field_flag & CriFieldType::Int32) == CriFieldType::Int32) {
            s32 value;
        } else if ((field_flag & CriFieldType::UInt32) == CriFieldType::UInt32) {
            u32 value;
        } else if ((field_flag & CriFieldType::Int16) == CriFieldType::Int16) {
            s16 value;
        } else if ((field_flag & CriFieldType::UInt16) == CriFieldType::UInt16) {
            u16 value;
        } else if ((field_flag & CriFieldType::SByte) == CriFieldType::SByte) {
            s8 value;
        } else if ((field_flag & CriFieldType::Byte) == CriFieldType::Byte) {
            u8 value;
        }
    }
};

// Rows and Fields as in a database
struct CriTableField {
    u8 flag;
    
    // The following flag calculation is done as described here
    // https://learn.microsoft.com/en-us/dotnet/api/system.enum.hasflag?view=netframework-4.5.1#remarks
    // It's done in the reverse order becase '0x00001' returns true for '0x011111' as well as '0x0111'
    if ((flag & CriFieldType::Name) == CriFieldType::Name) {
        u32 string_position;
        char field_name[] @ 0x8
            + parent.string_pool_position
            + string_position;
    }
    
    // Default value section
    if ((flag & CriFieldType::DefaultValue) == CriFieldType::DefaultValue) {
        if ((flag & CriFieldType::Guid) == CriFieldType::Guid) {
            u128 default_value;
        } else if ((flag & CriFieldType::Data) == CriFieldType::Data) {
            u32 default_value_position;
            u32 default_value_length;
            u8 default_value[default_value_length] @ 0x8
                + parent.data_pool_position
                + default_value_position;
        } else if ((flag & CriFieldType::String) == CriFieldType::String) {
            u32 default_string_pointer;
            char default_value[] @ 0x8
                + parent.string_pool_position
                + default_string_pointer;
        } else if ((flag & CriFieldType::Double) == CriFieldType::Double) {
            double default_value;
        } else if ((flag & CriFieldType::Single) == CriFieldType::Single) {
            float default_value;
        } else if ((flag & CriFieldType::Int64) == CriFieldType::Int64) {
            s64 default_value;
        } else if ((flag & CriFieldType::UInt64) == CriFieldType::UInt64) {
            u64 default_value;
        } else if ((flag & CriFieldType::Int32) == CriFieldType::Int32) {
            s32 default_value;
        } else if ((flag & CriFieldType::UInt32) == CriFieldType::UInt32) {
            u32 default_value;
        } else if ((flag & CriFieldType::Int16) == CriFieldType::Int16) {
            s16 default_value;
        } else if ((flag & CriFieldType::UInt16) == CriFieldType::UInt16) {
            u16 default_value;
        } else if ((flag & CriFieldType::SByte) == CriFieldType::SByte) {
            s8 default_value;
        } else if ((flag & CriFieldType::Byte) == CriFieldType::Byte) {
            u8 default_value;
        }
    }
    
    // Please note that null values are not covered by this hexpat because it doesn't work with CPK anyway
    // If I understand correctly, Null values are exclusive to CPK
};

// UPD: I just remembered that you can "walk" the pointers with the nested structure.
// So it should be much easier to track the current offset of the fields whe you have
// the length of the array to equal to the fields array length.

// Rows and Fields as in a database
struct CriTableRow {
    CriTableFieldOfRow fields_of_row[parent.field_count];
};

struct CriTable {
    char magic[0x4];
    u32 length;
    u8 unknown_byte;
    u8 encoding_type;
    
    u16 row_position;
    u32 string_pool_position;
    u32 data_pool_position;
    u32 table_name_pointer;
    
    char table_name[] @ 0x8
        + string_pool_position
        + table_name_pointer;
        
    u16 field_count;
    u16 row_length;
    u32 row_count;
    
    CriTableField fields[field_count];
    CriTableRow rows[row_count];
};

CriTable table @ 0x0;