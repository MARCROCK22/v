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

fn stext_arr() []SText {
	return [SText('t')]
}

fn stext_map() map[string]SText {
	return {
		'k': SText('t')
	}
}

fn stext_opt() ?SText {
	return SText('t')
}

fn stext_fix() [1]SText {
	return [SText('t')]!
}

fn stext_arr2() [][]SText {
	return [[SText('t')]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := stext_arr()
		a := '${x}'
		b := '${stext_arr()}'
		println('SText arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stext_arr())
	}
	{
		x := stext_map()
		a := '${x}'
		b := '${stext_map()}'
		println('SText map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stext_map())
	}
	{
		x := stext_opt()
		a := '${x}'
		b := '${stext_opt()}'
		println('SText opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stext_opt())
	}
	{
		x := stext_fix()
		a := '${x}'
		b := '${stext_fix()}'
		println('SText fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stext_fix())
	}
	{
		x := stext_arr2()
		a := '${x}'
		b := '${stext_arr2()}'
		println('SText arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stext_arr2())
	}
	{
		x := wrap(SText('t'))
		a := '${x}'
		b := '${wrap(SText('t'))}'
		println('SText gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
