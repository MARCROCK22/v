import shapes { Item }

fn run[T](_ T) int {
	a := $zero(Item)
	b := $new(shapes.Item)
	return a.n + b.n
}

fn main() {
	println(run(1))
}
