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

fn stint_arr() []STint {
	return [STint(Color.green)]
}

fn stint_map() map[string]STint {
	return {
		'k': STint(Color.green)
	}
}

fn stint_opt() ?STint {
	return STint(Color.green)
}

fn stint_fix() [1]STint {
	return [STint(Color.green)]!
}

fn stint_arr2() [][]STint {
	return [[STint(Color.green)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := stint_arr()
		a := '${x}'
		b := '${stint_arr()}'
		println('STint arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stint_arr())
	}
	{
		x := stint_map()
		a := '${x}'
		b := '${stint_map()}'
		println('STint map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stint_map())
	}
	{
		x := stint_opt()
		a := '${x}'
		b := '${stint_opt()}'
		println('STint opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stint_opt())
	}
	{
		x := stint_fix()
		a := '${x}'
		b := '${stint_fix()}'
		println('STint fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stint_fix())
	}
	{
		x := stint_arr2()
		a := '${x}'
		b := '${stint_arr2()}'
		println('STint arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(stint_arr2())
	}
	{
		x := wrap(STint(Color.green))
		a := '${x}'
		b := '${wrap(STint(Color.green))}'
		println('STint gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
