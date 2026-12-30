fn main() {
	$for field in array.fields {
		println(field.name)
	}
	$for field in map.fields {
		println(field.name)
	}
	$for field in string.fields {
		println(field.name)
	}
	$for method in int.methods {
		println(method.name)
	}
	$for method in rune.methods {
		println(method.name)
	}
	text := 'abc'
	$for method in text.methods {
		println(method.name)
	}
}
