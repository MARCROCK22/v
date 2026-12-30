type Id = int
type Ids = []int

fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	println(t.wait())
}

fn main() {
	run(Id(1))
	run(Ids([1]))
}
