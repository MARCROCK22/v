fn same[T](x T) T {
	return x
}

fn maybe[T](x T) ?T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

struct Holder {
	list []fn (string) string
}

fn (h Holder) copy() Holder {
	return h
}

fn (h Holder) same[T](x T) T {
	return x
}

fn main() {
	h := Holder{}
	println(h.copy().same[int](3))
	println(h.copy().copy().same[string]('x'))
}
