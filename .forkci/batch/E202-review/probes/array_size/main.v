import m

const limit = 3

fn main() {
	println(m.get())
	mut a := [limit]int{}
	a[limit - 1] = 4
	println(a)
}
