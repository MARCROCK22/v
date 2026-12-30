fn plain(x ?int) int {
	return x or { -1 }
}

mut o := ?int(3)
f := fn [mut o] () {
	a, b := o, 1
	println(plain(a) + b)
}
f()
