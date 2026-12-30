mut o := [1, 2]!
f := fn [mut o] () {
	a := [o]
	println(a)
}
f()
