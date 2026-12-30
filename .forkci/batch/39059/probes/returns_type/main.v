struct Receiver {
	n int = 7
}

fn (r Receiver) last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	r := Receiver{}
	n := r.last(1, 2)
	s := r.last('a', 'b')
	println(n + 1)
	println(s.to_upper())
}
