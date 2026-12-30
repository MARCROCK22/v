struct Receiver {
	n int = 7
}

fn (r Receiver) last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	r := Receiver{}
	big := i64(5000000000)
	println(r.last(1, big))
}
