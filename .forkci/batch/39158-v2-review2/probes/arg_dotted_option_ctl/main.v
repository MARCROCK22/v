import value

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := value.Box[Item]{
		o: Item{
			n: 4
		}
	}
	println((b.o or { Item{} }).n)
	println(value.own())
}
