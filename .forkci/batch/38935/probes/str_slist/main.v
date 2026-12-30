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

fn slist_arr() []SList {
	return [SList([1])]
}

fn slist_map() map[string]SList {
	return {
		'k': SList([1])
	}
}

fn slist_opt() ?SList {
	return SList([1])
}

fn slist_fix() [1]SList {
	return [SList([1])]!
}

fn slist_arr2() [][]SList {
	return [[SList([1])]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := slist_arr()
		a := '${x}'
		b := '${slist_arr()}'
		println('SList arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(slist_arr())
	}
	{
		x := slist_map()
		a := '${x}'
		b := '${slist_map()}'
		println('SList map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(slist_map())
	}
	{
		x := slist_opt()
		a := '${x}'
		b := '${slist_opt()}'
		println('SList opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(slist_opt())
	}
	{
		x := slist_fix()
		a := '${x}'
		b := '${slist_fix()}'
		println('SList fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(slist_fix())
	}
	{
		x := slist_arr2()
		a := '${x}'
		b := '${slist_arr2()}'
		println('SList arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(slist_arr2())
	}
	{
		x := wrap(SList([1]))
		a := '${x}'
		b := '${wrap(SList([1]))}'
		println('SList gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
