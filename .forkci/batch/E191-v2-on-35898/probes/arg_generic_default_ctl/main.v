import value { Box }

struct Item {
	n int = 3
}

fn (i Item) text() string {
	return 'n${i.n}'
}

fn make[T](v T) Box[T] {
	return Box[T]{
		v: v
	}
}

fn main() {
	b := make[Item](Item{
		n: 4
	})
	println('${b.d.len} ${b.d[0].n}')
	println(value.own())
}
