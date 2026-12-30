import value

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := value.Box[Item]{
		l: [Item{
			n: 4
		}, Item{}]
	}
	println('${b.l.len} ${b.l[0].n}')
	println(value.own())
}
