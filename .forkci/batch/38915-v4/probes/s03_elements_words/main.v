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
	words := [Word('b'), Word('a')]
	println('1 ' + words.map(it.len).str())
	println('2 ' + words.map(it.to_upper()).join(' '))
	println('3 ' + words.map(it + 'x').str())
	println('4 ' + words.sorted().str())
	println('5 ' + words.sorted(a > b).str())
	println('6 ' + words.filter(it == 'a').len.str())
	println('7 ' + words.any(it == Word('a')).str())
	println('8 ' + words.map('${it}').join(' '))
}
