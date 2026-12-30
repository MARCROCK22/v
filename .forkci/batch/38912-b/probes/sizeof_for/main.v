struct Foo {
	a [5]i64
}

mut l := [Foo{}]
for mut o in l {
	println(sizeof(o))
}
