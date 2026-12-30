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

fn pair_arr() []Pair {
	return [Pair([1, 2]!)]
}

fn pair_map() map[string]Pair {
	return {
		'k': Pair([1, 2]!)
	}
}

fn pair_opt() ?Pair {
	return Pair([1, 2]!)
}

fn pair_fix() [1]Pair {
	return [Pair([1, 2]!)]!
}

fn pair_arr2() [][]Pair {
	return [[Pair([1, 2]!)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := pair_arr()
		a := '${x}'
		b := '${pair_arr()}'
		println('Pair arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pair_arr())
	}
	{
		x := pair_map()
		a := '${x}'
		b := '${pair_map()}'
		println('Pair map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pair_map())
	}
	{
		x := pair_opt()
		a := '${x}'
		b := '${pair_opt()}'
		println('Pair opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pair_opt())
	}
	{
		x := pair_fix()
		a := '${x}'
		b := '${pair_fix()}'
		println('Pair fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pair_fix())
	}
	{
		x := pair_arr2()
		a := '${x}'
		b := '${pair_arr2()}'
		println('Pair arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pair_arr2())
	}
	{
		x := wrap(Pair([1, 2]!))
		a := '${x}'
		b := '${wrap(Pair([1, 2]!))}'
		println('Pair gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
