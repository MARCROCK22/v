// vfmt off
mut o := 1
f := fn [mut o] () {
	println(dump((o)))
}
f()
