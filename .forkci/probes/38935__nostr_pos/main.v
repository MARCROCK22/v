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

fn pos_arr() []Pos {
	return [Pos(Point{1})]
}

fn pos_map() map[string]Pos {
	return {
		'k': Pos(Point{1})
	}
}

fn pos_opt() ?Pos {
	return Pos(Point{1})
}

fn pos_fix() [1]Pos {
	return [Pos(Point{1})]!
}

fn pos_arr2() [][]Pos {
	return [[Pos(Point{1})]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := pos_arr()
		a := '${x}'
		b := '${pos_arr()}'
		println('Pos arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pos_arr())
	}
	{
		x := pos_map()
		a := '${x}'
		b := '${pos_map()}'
		println('Pos map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pos_map())
	}
	{
		x := pos_opt()
		a := '${x}'
		b := '${pos_opt()}'
		println('Pos opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pos_opt())
	}
	{
		x := pos_fix()
		a := '${x}'
		b := '${pos_fix()}'
		println('Pos fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pos_fix())
	}
	{
		x := pos_arr2()
		a := '${x}'
		b := '${pos_arr2()}'
		println('Pos arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(pos_arr2())
	}
	{
		x := wrap(Pos(Point{1}))
		a := '${x}'
		b := '${wrap(Pos(Point{1}))}'
		println('Pos gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
