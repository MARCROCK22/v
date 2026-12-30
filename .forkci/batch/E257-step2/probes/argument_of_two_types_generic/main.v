struct First {
	x int
}

struct Second {
mut:
	x int
}

fn change[T](mut target T) {
	target.x = 7
}

fn main() {
	mut a := First{}
	change(mut a)
	mut b := Second{}
	change(mut b)
	println(a.x + b.x)
}
