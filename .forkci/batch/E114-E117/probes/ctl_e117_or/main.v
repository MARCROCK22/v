import knowns

fn main() {
	item := knowns.find(2) or { return }
	println(item.n)
}
