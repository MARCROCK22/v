struct Foo {
	a [5]i64
}

mut o := Foo{}
f := fn [mut o] () {
	println(sizeof(o))
}
f()
