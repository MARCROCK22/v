mut o := 1
f := fn [mut o] () {
	println(dump(dump(o)))
}
f()
