import value { Box }

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := Box[Box[Item]]{
		v: Box[Item]{
			v: Item{
				n: 4
			}
		}
	}
	println(b.v.v.n)
	println(value.own())
}
