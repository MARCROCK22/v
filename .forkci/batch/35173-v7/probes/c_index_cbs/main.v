fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cbs []fn () string = [fn () string { return show(4) }]
}
fn main() {
	println(Hold{}.cbs[0]())
}
