fn show(a [][2]int) {
	println(a)
}

mut o := [1, 2]!
f := fn [mut o] () {
	show([o])
}
f()
