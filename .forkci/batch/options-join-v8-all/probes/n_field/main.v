fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct Item {
	a int
mut:
	n int
}

fn run(mut p voidptr) {
	mut item := Item{
		a: 1
		n: 2
	}
	p = &item.n
	item.n++
	println(read(p))
	println(item)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
