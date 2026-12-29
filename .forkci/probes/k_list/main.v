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

fn list_arr() []List {
	return [List([1])]
}

fn list_map() map[string]List {
	return {
		'k': List([1])
	}
}

fn list_opt() ?List {
	return List([1])
}

fn list_fix() [1]List {
	return [List([1])]!
}

fn list_arr2() [][]List {
	return [[List([1])]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := list_arr()
		a := '${x}'
		b := '${list_arr()}'
		println('List arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(list_arr())
	}
	{
		x := list_map()
		a := '${x}'
		b := '${list_map()}'
		println('List map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(list_map())
	}
	{
		x := list_opt()
		a := '${x}'
		b := '${list_opt()}'
		println('List opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(list_opt())
	}
	{
		x := list_fix()
		a := '${x}'
		b := '${list_fix()}'
		println('List fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(list_fix())
	}
	{
		x := list_arr2()
		a := '${x}'
		b := '${list_arr2()}'
		println('List arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(list_arr2())
	}
	{
		x := wrap(List([1]))
		a := '${x}'
		b := '${wrap(List([1]))}'
		println('List gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
