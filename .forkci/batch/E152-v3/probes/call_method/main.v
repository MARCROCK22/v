fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct App {
mut:
	calls int
}

fn (mut a App) set(mut p voidptr, other voidptr) {
	p = other
	a.calls++
}

fn run(mut p voidptr) {
	mut a := App{}
	mut x := 5
	a.set(mut p, &x)
	x = 6
	println(read(p))
	println(a.calls)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
