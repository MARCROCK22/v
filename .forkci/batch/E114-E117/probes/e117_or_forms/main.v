import unknowns

fn next(n int) !unknowns.Item {
	item := unknowns.read(n)!
	return unknowns.Item{item.n + 1}
}

fn main() {
	println((unknowns.find(-1) or { unknowns.Item{9} }).n)
	println((unknowns.read(3) or { panic(err) }).n)
	unknowns.read(-1) or { println(err) }
	println(next(4)!.n)
	next(-1) or { println(err) }
	if item := unknowns.find(6) {
		println(item.n)
	}
	if item := unknowns.read(-1) {
		println(item.n)
	} else {
		println('no')
	}
}
