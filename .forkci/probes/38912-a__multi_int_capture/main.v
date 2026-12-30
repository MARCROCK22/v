mut o := 3
f := fn [mut o] () {
	a, b := o, 1
	o++
	println(a + b)
}
f()
