import generics
import strings

fn never(x generics.Item) generics.Item {
	mut b := strings.new_builder(4)
	b.write_string(x.n.hex())
	return generics.deep(generics.Item{b.str().len})
}

fn never2(x generics.Item) string {
	return [x.n, 2].map(it * 3).str() + '${x}'
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(3))
}
