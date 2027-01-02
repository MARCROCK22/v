import other

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	println('${other.maybe_id(true)}')
	println('${other.maybe_id(false)}')
	x := other.maybe_id(true)
	println('${x}')
	println(x)
	println(other.maybe_id(true))
	println(Id('a'))
}
