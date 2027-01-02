import ids

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	ids.run()
	println(Id(1))
}
