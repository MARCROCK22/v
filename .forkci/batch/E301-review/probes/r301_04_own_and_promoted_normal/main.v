struct Near {
	near int
}

struct Far {
	far int
}

struct Base {
	part Far
}

struct Outer {
	Base
	part Near
}

fn f(_ int) {
	outer := Outer{}
	$for field in outer.part.fields {
		println(field.name)
	}
	println(outer.part.near)
	println('end')
}

fn main() {
	f(1)
}
