struct Receiver {
	n int = 7
}

fn (r Receiver) first[A, B](a A, rest ...B) A {
	return a
}

fn main() {
	r := Receiver{}
	x := if r.n > 0 { r.first[int, string](1, 'a', 'b') } else { 0 }
	println(x + 1)
	y := match r.n {
		7 { r.first[string, f64]('text', 1.5, 2.5) }
		else { 'other' }
	}
	println(y.len)
	z := if r.n > 0 { r.first[i64, u8](i64(5000000000), u8(1), u8(2)) } else { i64(0) }
	println(z)
}
