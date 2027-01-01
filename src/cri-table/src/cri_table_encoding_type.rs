pub enum CriTableEncodingType {
    // Again, I haven't seen a Sonic game using specifically ShiftJIS
    // If the real use of ShiftJIS is needed, then I'll have to find a crate for that
    // For simplicity purposes it's not done now, ASCII is used instead
    ShiftJIS = 0,
    Utf8 = 1,
}
