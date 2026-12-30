import value { Box }

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn main() {
	b := Box[Item]{}
	println('${b.d.len} ${b.d[0].n}')
	println(value.own())
}
