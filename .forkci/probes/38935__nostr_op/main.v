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

fn op_arr() []Op {
	return [Op(inc)]
}

fn op_map() map[string]Op {
	return {
		'k': Op(inc)
	}
}

fn op_opt() ?Op {
	return Op(inc)
}

fn op_fix() [1]Op {
	return [Op(inc)]!
}

fn op_arr2() [][]Op {
	return [[Op(inc)]]
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	{
		x := op_arr()
		a := '${x}'
		b := '${op_arr()}'
		println('Op arr same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(op_arr())
	}
	{
		x := op_map()
		a := '${x}'
		b := '${op_map()}'
		println('Op map same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(op_map())
	}
	{
		x := op_opt()
		a := '${x}'
		b := '${op_opt()}'
		println('Op opt same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(op_opt())
	}
	{
		x := op_fix()
		a := '${x}'
		b := '${op_fix()}'
		println('Op fix same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(op_fix())
	}
	{
		x := op_arr2()
		a := '${x}'
		b := '${op_arr2()}'
		println('Op arr2 same=' + (a == b).str() + ' ' + a + ' / ' + b)
		println(x)
		println(op_arr2())
	}
	{
		x := wrap(Op(inc))
		a := '${x}'
		b := '${wrap(Op(inc))}'
		println('Op gen same=' + (a == b).str() + ' ' + a + ' / ' + b)
	}
}
