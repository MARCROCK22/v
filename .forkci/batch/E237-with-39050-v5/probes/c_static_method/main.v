fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

struct Holder {
	list []fn (string) string
}

fn Holder.all() []fn (string) string {
	return [up]
}

fn main() {
	println(Holder.all()[0]('x'))
}
