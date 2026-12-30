fn plain(x int) ![]int {
	return [x, x]
}
fn same[T](x T) T {
	return x
}
fn run() ! {
	println(same(1))
	println('${plain(2)![..1]}')
}
fn main() {
	run() or { panic(err) }
}
