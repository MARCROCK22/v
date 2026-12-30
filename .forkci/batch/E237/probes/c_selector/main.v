fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

struct Holder {
	list []fn (string) string
}

fn main() {
	h := Holder{
		list: [up]
	}
	println(same(h).list[0]('x'))
}
