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

fn num_arr() []Num {
	return [Num(1)]
}

fn num_map() map[string]Num {
	return {
		'k': Num(1)
	}
}

fn num_opt() ?Num {
	return Num(1)
}

fn num_fix() [1]Num {
	return [Num(1)]!
}

fn num_arr2() [][]Num {
	return [[Num(1)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := num_arr()
		a := '${x}'
		b := '${num_arr()}'
		println('Num arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(num_arr())
	}
	{
		x := num_map()
		a := '${x}'
		b := '${num_map()}'
		println('Num map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(num_map())
	}
	{
		x := num_opt()
		a := '${x}'
		b := '${num_opt()}'
		println('Num opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(num_opt())
	}
	{
		x := num_fix()
		a := '${x}'
		b := '${num_fix()}'
		println('Num fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(num_fix())
	}
	{
		x := num_arr2()
		a := '${x}'
		b := '${num_arr2()}'
		println('Num arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(num_arr2())
	}
	{
		x := wrap(Num(1))
		a := '${x}'
		b := '${wrap(Num(1))}'
		println('Num gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
