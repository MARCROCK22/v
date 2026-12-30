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

fn tint_arr() []Tint {
	return [Tint(Color.green)]
}

fn tint_map() map[string]Tint {
	return {
		'k': Tint(Color.green)
	}
}

fn tint_opt() ?Tint {
	return Tint(Color.green)
}

fn tint_fix() [1]Tint {
	return [Tint(Color.green)]!
}

fn tint_arr2() [][]Tint {
	return [[Tint(Color.green)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := tint_arr()
		a := '${x}'
		b := '${tint_arr()}'
		println('Tint arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(tint_arr())
	}
	{
		x := tint_map()
		a := '${x}'
		b := '${tint_map()}'
		println('Tint map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(tint_map())
	}
	{
		x := tint_opt()
		a := '${x}'
		b := '${tint_opt()}'
		println('Tint opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(tint_opt())
	}
	{
		x := tint_fix()
		a := '${x}'
		b := '${tint_fix()}'
		println('Tint fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(tint_fix())
	}
	{
		x := tint_arr2()
		a := '${x}'
		b := '${tint_arr2()}'
		println('Tint arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(tint_arr2())
	}
	{
		x := wrap(Tint(Color.green))
		a := '${x}'
		b := '${wrap(Tint(Color.green))}'
		println('Tint gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
