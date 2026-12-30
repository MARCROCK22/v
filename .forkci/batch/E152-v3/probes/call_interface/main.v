fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

interface Setter {
	set(mut p voidptr, other voidptr)
}

struct App {}

fn (a App) set(mut p voidptr, other voidptr) {
	p = other
}

fn run(mut p voidptr) {
	mut x := 5
	s := Setter(App{})
	s.set(mut p, &x)
	x = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
