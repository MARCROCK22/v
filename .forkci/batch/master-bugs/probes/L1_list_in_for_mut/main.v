fn main() {
	mut a := [1, 2]
	for mut x in a {
		println([x])
		println(sizeof(x))
		println(typeof(x).name)
		b, c := x, 1
		println(b + c)
	}
}
