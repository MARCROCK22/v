import m

fn main() {
	first := fn () int {
		return 99
	}
	boxes := {
		'a': m.Box{}
	}
	println(boxes['a'].n)
	println(first())
}
