fn show(x int) {
	struct Local {
		inside int
	}

	$for field in Local.fields {
		println(field.name)
	}
	println(Local{}.inside)
	println(x)
}

fn main() {
	show(1)
}
