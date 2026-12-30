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

fn iface_arr() []Iface {
	return [Iface(Named(Point{1}))]
}

fn iface_map() map[string]Iface {
	return {
		'k': Iface(Named(Point{1}))
	}
}

fn iface_opt() ?Iface {
	return Iface(Named(Point{1}))
}

fn iface_fix() [1]Iface {
	return [Iface(Named(Point{1}))]!
}

fn iface_arr2() [][]Iface {
	return [[Iface(Named(Point{1}))]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := iface_arr()
		a := '${x}'
		b := '${iface_arr()}'
		println('Iface arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(iface_arr())
	}
	{
		x := iface_map()
		a := '${x}'
		b := '${iface_map()}'
		println('Iface map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(iface_map())
	}
	{
		x := iface_opt()
		a := '${x}'
		b := '${iface_opt()}'
		println('Iface opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(iface_opt())
	}
	{
		x := iface_fix()
		a := '${x}'
		b := '${iface_fix()}'
		println('Iface fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(iface_fix())
	}
	{
		x := iface_arr2()
		a := '${x}'
		b := '${iface_arr2()}'
		println('Iface arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(iface_arr2())
	}
	{
		x := wrap(Iface(Named(Point{1})))
		a := '${x}'
		b := '${wrap(Iface(Named(Point{1})))}'
		println('Iface gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
