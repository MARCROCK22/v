import other

type Item = int

fn (i Item) str() string {
	return 'main(${int(i)})'
}

fn main() {
	println('${other.item()}'.replace('\n', ' '))
	println(other.item().str().replace('\n', ' '))
	println('${[other.item()]}'.replace('\n', ' '))
	println(Item(1))
}
