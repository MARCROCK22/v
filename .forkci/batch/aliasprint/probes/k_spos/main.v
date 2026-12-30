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

fn spos_arr() []SPos {
	return [SPos(Point{1})]
}

fn spos_map() map[string]SPos {
	return {
		'k': SPos(Point{1})
	}
}

fn spos_opt() ?SPos {
	return SPos(Point{1})
}

fn spos_fix() [1]SPos {
	return [SPos(Point{1})]!
}

fn spos_arr2() [][]SPos {
	return [[SPos(Point{1})]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := spos_arr()
		a := '${x}'
		b := '${spos_arr()}'
		println('SPos arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spos_arr())
	}
	{
		x := spos_map()
		a := '${x}'
		b := '${spos_map()}'
		println('SPos map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spos_map())
	}
	{
		x := spos_opt()
		a := '${x}'
		b := '${spos_opt()}'
		println('SPos opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spos_opt())
	}
	{
		x := spos_fix()
		a := '${x}'
		b := '${spos_fix()}'
		println('SPos fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spos_fix())
	}
	{
		x := spos_arr2()
		a := '${x}'
		b := '${spos_arr2()}'
		println('SPos arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spos_arr2())
	}
	{
		x := wrap(SPos(Point{1}))
		a := '${x}'
		b := '${wrap(SPos(Point{1}))}'
		println('SPos gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
