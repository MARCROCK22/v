fn show[T](x T) {
	$if T is string {
		println(missing)
	}
	println(x)
}

fn main() {
	show(1)
}
