struct Box[T] {
	list []T
}

fn f(value int) {
	mut b := Box[int]{
		list: [value]
	}
	for mut item in b.list {
		item = value
	}
	println(b.list)
}

fn main() {
	f(1)
}
