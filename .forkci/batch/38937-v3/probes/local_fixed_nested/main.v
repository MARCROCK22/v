import m

struct Mine {
	box m.Box
}

fn main() {
	size := "loc"
	items := [1.5]
	x := "x"
	it := "it"
	find := "f"
	twice := 5
	println(Mine{}.box.v)
	println("${size} ${items} ${x} ${it} ${find} ${twice}")
}
