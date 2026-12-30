struct Point {
	x int
}

enum Color {
	red
	green
}

interface Named {
	name() string
}

fn (p Point) name() string {
	return 'p${p.x}'
}

type Num = int
type Text = string
type Pos = Point
type Tint = Color
type List = []int
type Dict = map[string]int
type Sum = Point | int
type SumAlias = Sum
type Iface = Named
type Ref = &Point
type Op = fn (int) int
type Pair = [2]int
type Chained = Num
type Maybe = ?int

fn (i Num) label() string {
	return 'n'
}

type SNum = int

fn (i SNum) str() string {
	return 'snum'
}

type SText = string

fn (i SText) str() string {
	return 'stext'
}

type SPos = Point

fn (i SPos) str() string {
	return 'spos'
}

type STint = Color

fn (i STint) str() string {
	return 'stint'
}

type SList = []int

fn (i SList) str() string {
	return 'slist'
}

type SPair = [2]int

fn (i SPair) str() string {
	return 'spair'
}

type SChained = SNum

fn inc(i int) int {
	return i + 1
}

fn text_arr() []Text {
	return [Text('t')]
}

fn text_map() map[string]Text {
	return {
		'k': Text('t')
	}
}

fn text_opt() ?Text {
	return Text('t')
}

fn text_fix() [1]Text {
	return [Text('t')]!
}

fn text_arr2() [][]Text {
	return [[Text('t')]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := text_arr()
		a := '${x}'
		b := '${text_arr()}'
		println('Text arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(text_arr())
	}
	{
		x := text_map()
		a := '${x}'
		b := '${text_map()}'
		println('Text map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(text_map())
	}
	{
		x := text_opt()
		a := '${x}'
		b := '${text_opt()}'
		println('Text opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(text_opt())
	}
	{
		x := text_fix()
		a := '${x}'
		b := '${text_fix()}'
		println('Text fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(text_fix())
	}
	{
		x := text_arr2()
		a := '${x}'
		b := '${text_arr2()}'
		println('Text arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(text_arr2())
	}
	{
		x := wrap(Text('t'))
		a := '${x}'
		b := '${wrap(Text('t'))}'
		println('Text gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
