struct Foo {
	x int
}

fn plain(x ?Foo) int {
	r := x or { return -1 }
	return r.x
}

fn run(mut o ?Foo) {
	f := fn [mut o] () {
		println(plain(o))
	}
	f()
}

mut o := ?Foo(Foo{
	x: 3
})
run(mut o)
