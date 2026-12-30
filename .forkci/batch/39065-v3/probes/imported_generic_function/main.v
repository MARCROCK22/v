import store

fn main() {
	own := store.Limits{}
	store.grow(&own)
	println(own.size)
	println(store.limits.size)
}
