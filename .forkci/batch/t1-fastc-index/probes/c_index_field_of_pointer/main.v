struct Watch {
mut:
	ids [3]int
}

fn find(w &Watch, id int) int {
	return if w.ids[0] > 0 { w.ids.index(id) } else { -1 }
}

fn main() {
	w := Watch{
		ids: [1, 2, 3]!
	}
	println(find(&w, 3))
}
