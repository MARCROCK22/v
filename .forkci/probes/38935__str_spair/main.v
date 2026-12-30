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

fn spair_arr() []SPair {
	return [SPair([1, 2]!)]
}

fn spair_map() map[string]SPair {
	return {
		'k': SPair([1, 2]!)
	}
}

fn spair_opt() ?SPair {
	return SPair([1, 2]!)
}

fn spair_fix() [1]SPair {
	return [SPair([1, 2]!)]!
}

fn spair_arr2() [][]SPair {
	return [[SPair([1, 2]!)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := spair_arr()
		a := '${x}'
		b := '${spair_arr()}'
		println('SPair arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spair_arr())
	}
	{
		x := spair_map()
		a := '${x}'
		b := '${spair_map()}'
		println('SPair map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spair_map())
	}
	{
		x := spair_opt()
		a := '${x}'
		b := '${spair_opt()}'
		println('SPair opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spair_opt())
	}
	{
		x := spair_fix()
		a := '${x}'
		b := '${spair_fix()}'
		println('SPair fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spair_fix())
	}
	{
		x := spair_arr2()
		a := '${x}'
		b := '${spair_arr2()}'
		println('SPair arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(spair_arr2())
	}
	{
		x := wrap(SPair([1, 2]!))
		a := '${x}'
		b := '${wrap(SPair([1, 2]!))}'
		println('SPair gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
