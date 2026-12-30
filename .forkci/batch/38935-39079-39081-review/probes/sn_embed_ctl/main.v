import other

struct Item2 {
	s string
}

fn (i Item2) str() string {
	return 'main item ${i.s}'
}

fn main() {
	println('${other.item()}'.replace('\n', ' '))
	println(other.item().str().replace('\n', ' '))
	println(Item2{'x'})
}
