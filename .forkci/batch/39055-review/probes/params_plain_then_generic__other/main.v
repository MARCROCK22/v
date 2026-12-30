fn same[T](value T) T {
	return value
}
fn make_text() string {
	return same('options')
}
@[params]
struct Options {
	text string = make_text()
}
interface Runner {
	run(o Options) string
}
struct Task {}
fn (t Task) run(o Options) string {
	return o.text
}
fn main() {
	println(same(1))
	r := Runner(Task{})
	println(r.run())
}
