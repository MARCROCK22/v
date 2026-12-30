struct A {
	n int
}

fn show[T](x T) {
	$for item in A.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	println(A{}.n)
	show(1)
}
