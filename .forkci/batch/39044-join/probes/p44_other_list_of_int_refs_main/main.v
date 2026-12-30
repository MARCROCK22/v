fn main() {
	mut a := [1, 2]
	mut refs := [][]&int{}
	for mut x in a {
		refs << [x]
	}
	println(*refs[0][0])
}
