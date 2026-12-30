import shapes

fn size[T](_ T) int {
	$for shapes in T.fields {
		x := $zero(shapes.typ)
		return int(sizeof(x))
	}
	return 0
}

struct Pair {
	a i64
}

fn main() {
	println(size(Pair{}))
	println(shapes.Item{}.n)
}
