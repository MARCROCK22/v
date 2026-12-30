import known

fn main() {
	item := known.find(2) or { return }
	println(item.n)
	println(known.twice(3))
}
