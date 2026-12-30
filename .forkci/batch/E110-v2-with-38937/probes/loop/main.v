import m

fn main() {
	fns := [fn () int {
		return 99
	}]
	for first in fns {
		println(m.Box{}.n)
		println(first())
	}
}
