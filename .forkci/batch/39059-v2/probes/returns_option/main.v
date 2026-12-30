struct Receiver {
	n int = 7
}

fn (r Receiver) last[T](list ...T) ?T {
	if list.len == 0 {
		return none
	}
	return list[list.len - 1]
}

fn main() {
	r := Receiver{}
	n := r.last(1, 2) or { 0 }
	println(n)
	if s := r.last('a') {
		println(s)
	}
}
