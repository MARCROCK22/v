struct P {
	list []int
}

fn main() {
	a := [1]
	b := [10, 20]
	c := [100, 200, 300]
	p := P{
		list: [
			a[0]
				+ b[1]
				+ c[2]
		]
	}
	println(p.list)
}
