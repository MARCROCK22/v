import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn list() []Id {
	return [Id(9)]
}

fn main() {
	for s in other.texts() {
		println(s)
	}
	println('${other.list()} ${other.list().str()}')
	println('${other.by_name()} ${other.by_name().str()}')
	println('${other.pair()} ${other.pair().str()}')
	println('${other.keys()}')
	println('${list()} ${list().str()}')
}
