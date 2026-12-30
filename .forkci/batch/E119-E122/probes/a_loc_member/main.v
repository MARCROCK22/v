struct Doc {
mut:
	list ?[]int
}

fn main() {
	mut d := Doc{
		list: [1, 2]
	}
	if d.list != none {
		p := &d.list
		println(*p)
	}
}
