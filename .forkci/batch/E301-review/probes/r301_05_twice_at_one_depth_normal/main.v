struct Near {
	near int
}

struct Far {
	far int
}

struct Left {
	part Near
}

struct Right {
	part Far
}

struct Outer {
	Left
	Right
}

fn f(_ int) {
	outer := Outer{}
	$for field in outer.part.fields {
		println(field.name)
	}
	println(outer.Left.part.near)
	println('end')
}

fn main() {
	f(1)
}
