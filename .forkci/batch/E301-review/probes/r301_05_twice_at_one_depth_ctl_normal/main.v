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
	println(outer.part)
	println('end')
}

fn main() {
	f(1)
}
