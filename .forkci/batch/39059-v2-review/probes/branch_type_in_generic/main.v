struct Receiver {
	n int = 7
}

fn (r Receiver) first[A, B](a A, rest ...B) A {
	return a
}

fn choose[T](a T, other T) T {
	r := Receiver{}
	x := if r.n > 0 { r.first(a, 'a', 'b') } else { other }
	return match r.n {
		7 { r.first(x, true, false) }
		else { other }
	}
}

fn main() {
	println(choose(5, 0) + 1)
	println(choose('text', '').len)
	println(choose(i64(5000000000), i64(0)))
}
