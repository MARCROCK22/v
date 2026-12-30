struct Near {
	near int
}

struct Far {
	far int
}

struct Deep {
	part Far
}

struct Left {
	Deep
}

struct Right {
	part Near
}

struct Outer {
	Left
	Right
}

fn f[T](_ T) {
	outer := Outer{}
	println(typeof(outer.part).name)
	$for field in outer.part.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	f(1)
}
