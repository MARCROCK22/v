import util

fn show[T](x T) {
	println(util.wrap(x).str())
	println(util.same(x).str())
	println(util.text(x))
	println(util.Box[T]{x}.text())
}

fn main() {
	show(1)
	show(true)
	println(util.text(2))
}
