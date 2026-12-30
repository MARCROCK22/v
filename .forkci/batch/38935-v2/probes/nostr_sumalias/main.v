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

fn sumalias_arr() []SumAlias {
	return [SumAlias(Sum(1))]
}

fn sumalias_map() map[string]SumAlias {
	return {
		'k': SumAlias(Sum(1))
	}
}

fn sumalias_opt() ?SumAlias {
	return SumAlias(Sum(1))
}

fn sumalias_fix() [1]SumAlias {
	return [SumAlias(Sum(1))]!
}

fn sumalias_arr2() [][]SumAlias {
	return [[SumAlias(Sum(1))]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := sumalias_arr()
		a := '${x}'
		b := '${sumalias_arr()}'
		println('SumAlias arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sumalias_arr())
	}
	{
		x := sumalias_map()
		a := '${x}'
		b := '${sumalias_map()}'
		println('SumAlias map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sumalias_map())
	}
	{
		x := sumalias_opt()
		a := '${x}'
		b := '${sumalias_opt()}'
		println('SumAlias opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sumalias_opt())
	}
	{
		x := sumalias_fix()
		a := '${x}'
		b := '${sumalias_fix()}'
		println('SumAlias fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sumalias_fix())
	}
	{
		x := sumalias_arr2()
		a := '${x}'
		b := '${sumalias_arr2()}'
		println('SumAlias arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sumalias_arr2())
	}
	{
		x := wrap(SumAlias(Sum(1)))
		a := '${x}'
		b := '${wrap(SumAlias(Sum(1)))}'
		println('SumAlias gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
