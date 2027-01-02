import holder

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	holder.run()
	println(Id(2))
}
