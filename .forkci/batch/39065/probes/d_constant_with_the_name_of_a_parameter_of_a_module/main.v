import store

const items = [1]
const s = 'x'

fn main() {
	mut st := store.Stack[int]{}
	st.push(4)
	mut list := [5, 6]
	store.fill(mut list, 7)
	println(st.items)
	println(list)
	println(items)
	println(s)
}
