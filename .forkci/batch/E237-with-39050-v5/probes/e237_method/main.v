fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn up(s string) string {
	return s.to_upper()
}

struct Holder {}

fn (h Holder) same[T](x T) T {
	return x
}

fn main() {
	h := Holder{}
	list := [up]
	println(h.same(list)[0]('x'))
}
