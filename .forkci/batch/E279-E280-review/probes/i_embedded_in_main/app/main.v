import lib

interface Source {
	lib.Base
	size() int
}

fn main() {
	list := []Source{}
	mut n := lib.used()
	for s in list {
		n += s.get().value + s.size()
	}
	println(n)
}
