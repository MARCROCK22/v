struct Circle {
	r int
}

struct Square {
	a int
}

type Shape = Circle | Square
type Shape2 = Shape
type Shape3 = Shape2

type Text = string
type Word = Text

type Call = fn (int) int
type Call2 = Call

type Table = map[string]int
type Table2 = Table

type Two = [2]int
type Two2 = Two

type List = []int
type List2 = List

enum Color {
	red
	green
}

type Color2 = Color
type Color3 = Color2

fn inc(x int) int {
	return x + 1
}

fn main() {
	shapes := [Shape3(Shape(Circle{1})), Shape3(Shape(Square{2}))]
	println('1 ' + shapes.map(it is Circle).str())
	println('2 ' + shapes.filter(it is Circle).len.str())
	println('3 ' + shapes.map(match it {
		Circle { it.r }
		Square { it.a }
	}).str())
}
