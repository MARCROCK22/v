import m

enum Small as i8 {
	low = m.low
	high = m.high
}

enum Byte as u8 {
	last = m.last
}

enum Word as u32 {
	last = m.last32
}

fn main() {
	println("${int(Small.low)} ${int(Small.high)} ${int(Byte.last)} ${u64(Word.last)}")
}
