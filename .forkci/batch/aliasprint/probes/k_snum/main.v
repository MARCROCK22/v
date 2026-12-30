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

fn snum_arr() []SNum {
	return [SNum(1)]
}

fn snum_map() map[string]SNum {
	return {
		'k': SNum(1)
	}
}

fn snum_opt() ?SNum {
	return SNum(1)
}

fn snum_fix() [1]SNum {
	return [SNum(1)]!
}

fn snum_arr2() [][]SNum {
	return [[SNum(1)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := snum_arr()
		a := '${x}'
		b := '${snum_arr()}'
		println('SNum arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(snum_arr())
	}
	{
		x := snum_map()
		a := '${x}'
		b := '${snum_map()}'
		println('SNum map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(snum_map())
	}
	{
		x := snum_opt()
		a := '${x}'
		b := '${snum_opt()}'
		println('SNum opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(snum_opt())
	}
	{
		x := snum_fix()
		a := '${x}'
		b := '${snum_fix()}'
		println('SNum fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(snum_fix())
	}
	{
		x := snum_arr2()
		a := '${x}'
		b := '${snum_arr2()}'
		println('SNum arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(snum_arr2())
	}
	{
		x := wrap(SNum(1))
		a := '${x}'
		b := '${wrap(SNum(1))}'
		println('SNum gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
