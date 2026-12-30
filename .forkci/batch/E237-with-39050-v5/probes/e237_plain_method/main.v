fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn up(s string) string {
	return s.to_upper()
}

struct Holder {
	list []fn (string) string
}

fn (h Holder) all() []fn (string) string {
	return h.list
}

fn main() {
	h := Holder{
		list: [up]
	}
	println(h.all()[0]('x'))
}
