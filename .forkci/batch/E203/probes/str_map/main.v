import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	xs := {
		'a': other.box()
	}
	println(xs)
	println('${xs}')
	println(xs['a'])
	println(xs['a'].str())
}

fn show_twin_box() {
	xs := {
		'a': other.twin_box()
	}
	println(xs)
	println('${xs}')
	println(xs['a'])
	println(xs['a'].str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
