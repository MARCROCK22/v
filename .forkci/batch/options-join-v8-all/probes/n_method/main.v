fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct App {
mut:
	n int
}

fn (mut a App) run(mut p voidptr) {
	mut x := a.n
	p = &x
	x++
	a.n = read(p)
	p = unsafe { nil }
}

fn main() {
	mut a := App{
		n: 3
	}
	mut p := voidptr(1)
	a.run(mut p)
	println(a.n)
	println(isnil(p))
}
