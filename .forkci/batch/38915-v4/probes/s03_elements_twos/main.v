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
	twos := [Two2([1, 2]!)]
	println('1 ' + twos.map(it[0]).str())
	println('2 ' + twos.map(it.len).str())
}
