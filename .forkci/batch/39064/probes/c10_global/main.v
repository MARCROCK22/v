import store

const items = [store.Item{}]

fn main() {
	store.grow_first()
	store.grow(mut store.items[0])
	println(store.items[0].n + items[0].n)
}
