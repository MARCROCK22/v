struct Foo {
mut:
	x int
}

fn run(mut o Foo) {
	a, b := o, 1
	o.x = 7
	println(a.x + b)
}

mut o := Foo{
	x: 3
}
run(mut o)
