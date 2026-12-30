struct Jobs[T] {
mut:
	list []thread []T
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	mut j := Jobs[int]{}
	j.list << spawn pair(1)
	j.list << spawn pair(2)
	for r in j.list.wait() {
		println(r)
	}
}
