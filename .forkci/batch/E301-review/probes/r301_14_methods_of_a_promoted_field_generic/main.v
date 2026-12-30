struct Part {
	n int
}

fn (p Part) twice() int {
	return p.n * 2
}

struct Base {
	part Part
}

struct Outer {
	Base
}

fn f[T](n T) {
	outer := Outer{
		Base: Base{
			part: Part{
				n: 3
			}
		}
	}
	$for method in outer.part.methods {
		println(method.name)
		println(outer.part.$method())
	}
	println('end')
}

fn main() {
	f(1)
}
