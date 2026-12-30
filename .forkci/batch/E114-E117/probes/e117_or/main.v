import unknowns

fn main() {
	item := unknowns.find(2) or { return }
	println(item.n)
}
