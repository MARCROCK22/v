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

struct Setter {
	other voidptr
}

fn (s Setter) run(mut p voidptr) {
	p = s.other
}

fn main() {
	mut p := voidptr(1)
	Setter{
		other: voidptr(2)
	}.run(mut p)
	println(num(p))
}
