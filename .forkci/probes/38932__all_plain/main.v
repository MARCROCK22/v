import plain
import strings

fn never(x plain.Item) plain.Item {
	mut b := strings.new_builder(4)
	b.write_string(x.n.hex())
	return plain.deep(plain.Item{b.str().len})
}

fn never2(x plain.Item) string {
	return [x.n, 2].map(it * 3).str() + '${x}'
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(3))
}
