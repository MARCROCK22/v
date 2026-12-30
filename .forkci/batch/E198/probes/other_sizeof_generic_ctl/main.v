fn last[T](v T) T {
	a := [2]T{init: v}
	return a[a.len - 1]
}

fn main() {
	println(last(u16(7)))
}
