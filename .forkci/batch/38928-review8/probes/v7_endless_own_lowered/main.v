const size = 3

struct Obj {
	list []Json = [Json{}]
	nums []int = [1, 2].map(it + size)
}

type Json = Obj | int

struct Item {
mut:
	k int
	j Json = Json{}
}

fn look(j Json) {
	if j is Obj {
		println('${j.list.len} ${j.nums}')
	} else {
		println("no obj")
	}
}

fn main() {
	mut i := Item{}
	look(i.j)
	look(Json{})
	i.j = 5
	println(i.j is int)
}
