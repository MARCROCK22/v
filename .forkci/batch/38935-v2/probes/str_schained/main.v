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

fn schained_arr() []SChained {
	return [SChained(SNum(1))]
}

fn schained_map() map[string]SChained {
	return {
		'k': SChained(SNum(1))
	}
}

fn schained_opt() ?SChained {
	return SChained(SNum(1))
}

fn schained_fix() [1]SChained {
	return [SChained(SNum(1))]!
}

fn schained_arr2() [][]SChained {
	return [[SChained(SNum(1))]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := schained_arr()
		a := '${x}'
		b := '${schained_arr()}'
		println('SChained arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(schained_arr())
	}
	{
		x := schained_map()
		a := '${x}'
		b := '${schained_map()}'
		println('SChained map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(schained_map())
	}
	{
		x := schained_opt()
		a := '${x}'
		b := '${schained_opt()}'
		println('SChained opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(schained_opt())
	}
	{
		x := schained_fix()
		a := '${x}'
		b := '${schained_fix()}'
		println('SChained fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(schained_fix())
	}
	{
		x := schained_arr2()
		a := '${x}'
		b := '${schained_arr2()}'
		println('SChained arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(schained_arr2())
	}
	{
		x := wrap(SChained(SNum(1)))
		a := '${x}'
		b := '${wrap(SChained(SNum(1)))}'
		println('SChained gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
