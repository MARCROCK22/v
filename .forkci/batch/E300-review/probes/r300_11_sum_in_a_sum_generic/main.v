struct Inner {
	low int
}

struct Circle {
	radius int
	inner  Inner
}

fn (c Circle) name() string {
	return 'circle'
}

struct Square {
	side int
}

enum Color {
	red
	green
}

type Shape = Circle | Color | Square

interface Figure {
	inner Inner
}

type Leaf = Circle | Square
type Tree = Color | Leaf

fn f[T](_ T, tree Tree) {
	if tree is Leaf {
		if tree is Circle {
			$for field in tree.fields {
				println(field.name)
			}
		}
	}
	println('end')
}

fn main() {
	f(1, Leaf(Circle{ radius: 4 }))
}
