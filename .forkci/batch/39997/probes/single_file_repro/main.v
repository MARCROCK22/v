struct Watch {
	ids [2]int
}

fn find(w &Watch, id int) int {
	return w.ids.index(id)
}

fn main() {
	a := [10, 20, 10]!
	i := a.index(20)
	l := a.last_index(10)
	ok := a.contains(20)
	miss := a.contains(99)
	w := Watch{
		ids: [7, 9]!
	}
	println(i)
	println(l)
	println(ok)
	println(miss)
	println(find(&w, 9))
	println(find(&w, 5))
}
