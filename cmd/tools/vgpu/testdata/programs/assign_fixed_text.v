struct A {
	a int
}

struct B {
	x [2]A
	y []A
	m map[string]A
}

struct C {
	b B
	c [2]B
}

struct D {
	c []C
}

struct E {
	f [2][]A
	w [2]int
	z [2]string = ['a\nb', 'c']!
	m map[string]B
}

fn main() {
	println(E{
		m: {
			'b': B{}
		}
	})
	println([E{}])
	println([A{}, A{}]!)
	println(B{
		y: [A{}]
		m: {
			'a': A{}
		}
	})
	println(C{})
	println(D{ c: [C{}] })
}
