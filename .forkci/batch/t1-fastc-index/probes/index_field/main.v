struct Watch {
mut:
	ids [2]int
}

fn main() {
	mut w := Watch{}
	w.ids[1] = 7
	println(w.ids.index(7))
}
