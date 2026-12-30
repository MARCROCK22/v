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
	colors := [Color3(Color.red), Color3(Color.green)]
	println('1 ' + colors.map(it.str()).join(' '))
	println('2 ' + colors.map(it == .red).str())
	println('3 ' + colors.filter(it == .green).len.str())
	println('4 ' + colors.map(int(it)).str())
}
