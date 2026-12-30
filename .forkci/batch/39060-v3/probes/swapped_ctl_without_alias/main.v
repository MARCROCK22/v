import lib

fn make() lib.Pair[string, int] {
	return lib.Pair[string, int]{
		a: 'x'
		b: 1
	}
}

fn main() {
	mut p := make()
	println(p.names[bool]())
	println(make().names[bool]())
	println(p.by_mut(true))
	println(p.first[bool]())
}
