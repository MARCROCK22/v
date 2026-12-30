fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

struct Holder {
	list []fn (string) string
}

fn (h Holder) same[T](x T) T {
	return x
}

fn main() {
	list := [up]
	h := Holder{}
	println(h.same(list)[0]('x'))
}
