mut a := [1]
for mut x in a {
	println(typeof(x).name)
	y := x
	println(typeof(y).name)
}
