import other
import time

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn waits() []time.Duration {
	return [time.second]
}

fn main() {
	println(other.list())
	println('${other.by()} ${other.pair()}')
	b := other.box()
	println('${b.ids} ${b.by} ${b.pair}')
	println(other.box().ids)
	println('${other.box().by} ${other.box().pair}')
	println(b.by.str())
	x := other.list()
	y := other.by()
	z := other.pair()
	println('${x} ${y} ${z}')
	println([Id(5)])
	println(waits().str() == '[' + time.second.str() + ']')
	println('${waits()}' == '[' + time.second.str() + ']')
	other.show()
}
