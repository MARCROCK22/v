fn num(v voidptr) string {
	return '${u64(v)}'
}

struct Item {
	x int
	n int
}

struct Box {
mut:
	p voidptr
}

fn set(mut p voidptr) {
	p = voidptr(2)
}

fn call(f fn (mut p voidptr)) string {
	mut p := voidptr(1)
	f(mut p)
	return num(p)
}

fn main() {
	println(call(set))
}
