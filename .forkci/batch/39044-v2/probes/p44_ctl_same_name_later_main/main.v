fn main() {
	mut a := [1, 2]
	for mut x in a {
		x += 1
	}
	x := 'text'
	println([x])
	println(x + '!')
	for y in a {
		println([y])
	}
}
