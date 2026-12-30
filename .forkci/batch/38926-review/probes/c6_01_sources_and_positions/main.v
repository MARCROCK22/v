const names = [1]

fn main() {
	$for x in ['a', 'b'] {
		println(x)
	}
	$for x in 0 .. 3 {
		println(x)
	}
	$for x in 0..names.len {
		println(x)
	}
	$for x in {'a': 1} {
		println(x)
	}
	$for x in [1, 2]! {
		println(x)
	}
	$for x in map[string]int{} {
		println(x)
	}
	$for x in map[string]int.fields {
		println(x)
	}
	$for x in [3]int.fields {
		println(x)
	}
	$for x in []int.fields {
		println(x)
	}
	$for x in []string{} {
		println(x)
	}
	println(names)
}
