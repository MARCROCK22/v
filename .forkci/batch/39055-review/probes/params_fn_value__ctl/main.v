fn same(value string) string {
	return value
}
@[params]
struct Options {
	text string = same('options')
}
fn show(o Options) string {
	return o.text
}
fn main() {
	f := show
	println(f())
}
