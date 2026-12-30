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

fn dict_arr() []Dict {
	return [Dict({'a': 1})]
}

fn dict_map() map[string]Dict {
	return {
		'k': Dict({'a': 1})
	}
}

fn dict_opt() ?Dict {
	return Dict({'a': 1})
}

fn dict_fix() [1]Dict {
	return [Dict({'a': 1})]!
}

fn dict_arr2() [][]Dict {
	return [[Dict({'a': 1})]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := dict_arr()
		a := '${x}'
		b := '${dict_arr()}'
		println('Dict arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(dict_arr())
	}
	{
		x := dict_map()
		a := '${x}'
		b := '${dict_map()}'
		println('Dict map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(dict_map())
	}
	{
		x := dict_opt()
		a := '${x}'
		b := '${dict_opt()}'
		println('Dict opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(dict_opt())
	}
	{
		x := dict_fix()
		a := '${x}'
		b := '${dict_fix()}'
		println('Dict fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(dict_fix())
	}
	{
		x := dict_arr2()
		a := '${x}'
		b := '${dict_arr2()}'
		println('Dict arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(dict_arr2())
	}
	{
		x := wrap(Dict({'a': 1}))
		a := '${x}'
		b := '${wrap(Dict({'a': 1}))}'
		println('Dict gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
