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
	h := Holder{
		list: [up]
	}
	println(same(same(h).copy()).list[0]('x'))
}
