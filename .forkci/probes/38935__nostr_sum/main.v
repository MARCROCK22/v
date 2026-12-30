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

fn sum_arr() []Sum {
	return [Sum(1)]
}

fn sum_map() map[string]Sum {
	return {
		'k': Sum(1)
	}
}

fn sum_opt() ?Sum {
	return Sum(1)
}

fn sum_fix() [1]Sum {
	return [Sum(1)]!
}

fn sum_arr2() [][]Sum {
	return [[Sum(1)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := sum_arr()
		a := '${x}'
		b := '${sum_arr()}'
		println('Sum arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sum_arr())
	}
	{
		x := sum_map()
		a := '${x}'
		b := '${sum_map()}'
		println('Sum map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sum_map())
	}
	{
		x := sum_opt()
		a := '${x}'
		b := '${sum_opt()}'
		println('Sum opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sum_opt())
	}
	{
		x := sum_fix()
		a := '${x}'
		b := '${sum_fix()}'
		println('Sum fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sum_fix())
	}
	{
		x := sum_arr2()
		a := '${x}'
		b := '${sum_arr2()}'
		println('Sum arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(sum_arr2())
	}
	{
		x := wrap(Sum(1))
		a := '${x}'
		b := '${wrap(Sum(1))}'
		println('Sum gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
