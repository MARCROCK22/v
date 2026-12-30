struct Doc {
mut:
	list ?[]int
}

fn show(mut d Doc) {
	if d.list != none {
		p := &d.list
		println(*p)
	}
}

fn main() {
	mut d := Doc{
		list: [1, 2]
	}
	show(mut d)
}
