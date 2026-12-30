fn main() {
	struct Local {
		x int
	}

	$for attr in Local.attributes {
		println(attr.name)
	}
	$for method in Local.methods {
		println(method.name)
	}
	println(Local{}.x)
}
