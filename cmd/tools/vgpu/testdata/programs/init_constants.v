import strings

enum Level {
	low
	mid
	high
}

struct Point {
	x    int
	name string
}

fn (p Point) twice() int {
	return p.x * 2
}

type Value = int | string

const level = Level.mid
const names = []string{len: 2, init: 'n'}
const table = map[string]int{}
const more = base + 1
const base = number() * 2
const field = make_point(4).x
const doubled = make_point(4).twice()
const fallback = maybe(1) or { 7 }
const blocks = maybe(1) or {
	println('nothing')
	9
}
const size = if number() > 2 { 'big' } else { 'small' }
const count = words().len
const second = words()[1]
const joined = 'n' + number().str()
const large = number() > 4
const inverted = !large
const both = large && number() == 21
const less = 1 < 2
const inner = unsafe { number() }
const rows = [[1, 2], [3]]
const shouts = ['a'.to_upper(), 'c']
const flags = [true, false]
const fixed = [3]int{init: 4}
const pointer = &Point{1, 'p'}
const value = Value(3)
const values = [Value(3), 'x']
const points = {
	'a': make_point(3)
}
const increment = fn (x int) int {
	return x + 1
}
const source = number
const copies = [later, later]
const later = make_point(3)
const mask = ~u32(0)
const member = number() in [1, 21]
const mapped = ['b', 'a'].map(it + '!')
const digits = [u8(1), 2].hex()
const tail = 'abc'[1..]
const shifted = u64(1) << 40 | 3
const width = f32(1.5) * 2
const builder_size = strings.repeat(`a`, 3).len

const grouped = 1 + number()
// a comment
const ranked = [Level.high, .low]
const labels = {
	'one': 1
	'two': 2
}

fn make_point(x int) Point {
	return Point{x, 'made'}
}

fn maybe(n int) ?int {
	if n > 2 {
		return n
	}
	return none
}

fn number() int {
	return 21
}

fn words() []string {
	return ['x', 'y']
}

fn main() {
	println('${level} ${names} ${table} ${more} ${base} ${field} ${doubled} ${fallback}')
	println(blocks)
	println(blocks)
	println('${size} ${count} ${second} ${joined} ${large} ${inverted} ${both} ${less} ${inner}')
	println('${rows} ${shouts} ${flags} ${fixed} ${pointer.name} ${value} ${values}')
	println(points)
	println(increment(3))
	println(source())
	println(copies[1].name)
	println('${mask} ${member} ${mapped} ${digits} ${tail} ${shifted} ${width} ${builder_size}')
	println('${grouped} ${ranked} ${labels}')
}
