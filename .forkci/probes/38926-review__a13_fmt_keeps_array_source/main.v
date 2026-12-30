fn main() {
	$for x in ['a', 'b'] {
		println(x)
	}
	$for y in (Point).fields {
		println(y)
	}
}
