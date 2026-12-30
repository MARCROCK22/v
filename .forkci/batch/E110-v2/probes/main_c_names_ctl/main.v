fn time() int {
	return 1
}

fn open() int {
	return 2
}

fn id() int {
	return 3
}

fn accept() int {
	return 4
}

fn near() int {
	return 5
}

fn index() int {
	return 6
}

struct Box {
	a int = time()
	b int = open()
	c int = id()
	d int = accept()
	e int = near()
	f int = index()
}

fn main() {
	println(Box{})
}
