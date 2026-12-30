import knowns

fn next(n int) !knowns.Item {
	item := knowns.read(n)!
	return knowns.Item{item.n + 1}
}

fn main() {
	println((knowns.find(-1) or { knowns.Item{9} }).n)
	println((knowns.read(3) or { panic(err) }).n)
	knowns.read(-1) or { println(err) }
	println(next(4)!.n)
	next(-1) or { println(err) }
	if item := knowns.find(6) {
		println(item.n)
	}
	if item := knowns.read(-1) {
		println(item.n)
	} else {
		println('no')
	}
}
