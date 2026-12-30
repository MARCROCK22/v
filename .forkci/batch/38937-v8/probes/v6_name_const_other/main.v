import m

struct Circle {
	q int
}

type Shape = Circle | string

fn use(s Shape) string {
	return s.type_name()
}

fn main() {
	println(m.Box{}.v.all_after_last('.'))
}
