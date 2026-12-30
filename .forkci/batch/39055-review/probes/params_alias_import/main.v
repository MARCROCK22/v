import one as uno

struct Options {
	text string = 'main'
}

fn main() {
	a := uno.Runner(uno.Task{})
	println(a.run())
	println(Options{}.text)
}
