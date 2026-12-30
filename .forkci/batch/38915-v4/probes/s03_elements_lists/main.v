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
	lists := [List2([3, 1])]
	println('1 ' + lists.map(it.len).str())
	println('2 ' + lists.map(it[0]).str())
	println('3 ' + lists.map(it.sorted()).str())
	println('4 ' + lists.map(it.map(it + 1)).str())
	println('5 ' + lists.filter(3 in it).len.str())
}
