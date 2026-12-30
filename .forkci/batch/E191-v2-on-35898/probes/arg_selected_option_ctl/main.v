import value { Box }

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := Box[Item]{
		o: Item{
			n: 4
		}
	}
	println((b.o or { Item{} }).n)
	println(value.own())
}
