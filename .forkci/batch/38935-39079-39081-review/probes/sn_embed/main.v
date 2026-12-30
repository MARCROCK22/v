import other

struct Item {
	s string
}

fn (i Item) str() string {
	return 'main item ${i.s}'
}

fn main() {
	println('${other.item()}'.replace('\n', ' '))
	println(other.item().str().replace('\n', ' '))
	println(Item{'x'})
}
