fn main() {
	mut a := [1, 2]
	mut flat := []&int{}
	mut pairs := [][]&int{}
	for mut x in a {
		flat << x
		flat << [x]
		pairs << [x, x]
		one := []&int([x])
		println(*one[0])
	}
	println(flat.len)
	println(*flat[0] + *flat[1])
	println(*pairs[1][0] + *pairs[1][1])
}
