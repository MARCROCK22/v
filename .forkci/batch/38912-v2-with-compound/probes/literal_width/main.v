fn main() {
	mut a := ?u8(250)
	if a != none {
		a += 10
		println(a)
	}
	mut b := ?i64(1)
	if b != none {
		b <<= 40
		println(b)
	}
	mut f := ?f32(1.5)
	if f != none {
		f *= 2
		println(f)
	}
	mut u := ?u32(8)
	if u != none {
		u >>= 2
		u ^= 3
		println(u)
	}
}
