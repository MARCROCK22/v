import value

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := value.Box[Item]{
		v: Item{
			n: 4
		}
	}
	println(b.v.text())
	println(value.own())
}
