@[has_globals]
module main

enum Level {
	low
	mid
}

struct Point {
mut:
	x int
}

type Value = int | string

__global calls = number()
__global items = [1, 2]
__global table = map[string]int{}
__global level = Level.mid
__global point = make_point(4)
__global ratio = 2.5
__global slots = [3]int{init: 2}
__global maybe ?int
__global text string
__global scale f64
__global names []string
__global counts map[string]int
__global first Level
__global value Value
__global handler fn () int
__global nothing &Point = unsafe { nil }
__global small u8 = 250
__global (
	a = 4
	b []int
	c int = 7
)

fn number() int {
	return 21
}

fn make_point(x int) Point {
	return Point{x}
}

fn main() {
	calls++
	items << 3
	table['x'] = 3
	println('${calls} ${items} ${table} ${level} ${ratio} ${slots}')
	level = .low
	point.x++
	println('${level} ${point.x}')
	point = make_point(9)
	slots[1] = 7
	ratio *= 2
	println('${point.x} ${slots} ${ratio}')
	println('${maybe} ${text.len} ${scale} ${names} ${counts} ${first}')
	maybe = 5
	text += 'abc'
	scale += 0.5
	names << text
	counts['a']++
	value = 'v'
	handler = number
	println('${maybe} ${text} ${scale} ${names} ${counts} ${value} ${handler()}')
	println(nothing == unsafe { nil })
	small += 10
	println(small)
	b << a + c
	println(b)
}
