import m

fn new_of[T]() &T {
	return &T{}
}

fn main() {
	x := new_of[m.Box]()
	println(x.s())
	$for f in m.Box.fields {
		print(f.name + " ")
	}
	println("")
}
