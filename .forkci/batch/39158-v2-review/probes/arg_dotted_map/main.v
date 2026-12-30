import value

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := value.Box[Item]{
		m: {
			'k': Item{
				n: 4
			}
		}
	}
	println(b.m['k'].n)
	println(value.own())
}
