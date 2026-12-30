struct Base {
	name int = 2
}

struct Other {
	name string = 'o'
}

struct Own {
	Base
}

fn main() {
	println(Own{}.name + 1)
	println(Own{}.Base.name + 1)
	println(Other{}.name + 'x')
}
