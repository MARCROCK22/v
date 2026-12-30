fn main() {
	struct Local {
		x int
	}

	$for item in Local.values {
		println(item.name)
	}
	$for item in Local.variants {
		println(item.typ)
	}
	$for item in Local.params {
		println(item.name)
	}
	println(Local{}.x)
}
