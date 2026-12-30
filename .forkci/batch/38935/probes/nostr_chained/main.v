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

fn chained_arr() []Chained {
	return [Chained(Num(1))]
}

fn chained_map() map[string]Chained {
	return {
		'k': Chained(Num(1))
	}
}

fn chained_opt() ?Chained {
	return Chained(Num(1))
}

fn chained_fix() [1]Chained {
	return [Chained(Num(1))]!
}

fn chained_arr2() [][]Chained {
	return [[Chained(Num(1))]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := chained_arr()
		a := '${x}'
		b := '${chained_arr()}'
		println('Chained arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(chained_arr())
	}
	{
		x := chained_map()
		a := '${x}'
		b := '${chained_map()}'
		println('Chained map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(chained_map())
	}
	{
		x := chained_opt()
		a := '${x}'
		b := '${chained_opt()}'
		println('Chained opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(chained_opt())
	}
	{
		x := chained_fix()
		a := '${x}'
		b := '${chained_fix()}'
		println('Chained fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(chained_fix())
	}
	{
		x := chained_arr2()
		a := '${x}'
		b := '${chained_arr2()}'
		println('Chained arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(chained_arr2())
	}
	{
		x := wrap(Chained(Num(1)))
		a := '${x}'
		b := '${wrap(Chained(Num(1)))}'
		println('Chained gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
