import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	println(other.by().str())
	println('done')
}
