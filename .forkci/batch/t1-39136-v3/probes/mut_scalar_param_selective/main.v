import mid

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	mid.run()
	println(Id('a'))
}
