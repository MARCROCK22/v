import m

enum Ei8 as i8 {
	a = m.size
	b
}

enum Eu8 as u8 {
	a = m.size
	b
}

enum Ei16 as i16 {
	a = m.size
	b
}

enum Eu16 as u16 {
	a = m.size
	b
}

enum Ei32 as i32 {
	a = m.size
	b
}

enum Eu32 as u32 {
	a = m.size
	b
}

enum Ei64 as i64 {
	a = m.size
	b
}

enum Eu64 as u64 {
	a = m.size
	b
}


fn main() {
	println(i8(Ei8.b))
	println(u8(Eu8.b))
	println(i16(Ei16.b))
	println(u16(Eu16.b))
	println(i32(Ei32.b))
	println(u32(Eu32.b))
	println(i64(Ei64.b))
	println(u64(Eu64.b))
}
