mut a := [1, 2]
for mut x in a {
	f := fn [x] () {
		println(x)
		y := x
		println(typeof(y).name)
	}
	f()
}
