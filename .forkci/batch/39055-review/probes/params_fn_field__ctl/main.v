fn same(value string) string {
	return value
}
@[params]
struct Options {
	text string = same('options')
}
struct Handler {
	run fn (Options) string = show
}
fn show(o Options) string {
	return o.text
}
fn main() {
	h := Handler{}
	println(h.run())
}
