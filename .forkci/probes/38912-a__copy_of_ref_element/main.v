struct Foo {
mut:
	x int
}

mut a := [&Foo{
	x: 1
}]
for mut o in a {
	mut c := o
	c.x = 5
	println(typeof(c).name)
}
println(a[0].x)
