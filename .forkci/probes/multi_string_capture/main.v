mut o := 'a'
f := fn [mut o] () {
	a, b := o, 1
	println(a + b.str())
}
f()
