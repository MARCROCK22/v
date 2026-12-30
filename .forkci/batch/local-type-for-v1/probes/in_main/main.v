fn main() {
	struct Local {
		first  int
		second string
	}

	local := Local{
		first:  1
		second: 'two'
	}
	$for field in Local.fields {
		println(field.name)
		println(local.$(field.name))
	}
	$for field in local.fields {
		println(field.name)
	}
}
