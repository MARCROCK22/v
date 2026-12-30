import unknown

fn main() {
	item := unknown.find(2) or { return }
	println(item.n)
	println(unknown.twice(3))
}
