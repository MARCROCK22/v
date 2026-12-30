struct Box[T] {
	value T
}
@[params]
struct Options {
	size int = Box{value: 5}.value
}
interface Runner {
	run(o Options) int
}
struct Task {}
fn (t Task) run(o Options) int {
	return o.size
}
fn size_of(o Options) int {
	return o.size
}
println(size_of())
