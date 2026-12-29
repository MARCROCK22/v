import datatypes
type Id = int
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(4), Id(2)]}
	mut q := datatypes.Queue[Id]{}
	q.push(h.get())
	q.push(h.value)
	println(q.len())
	println(q.pop()!)
	mut s := datatypes.Set[Id]{}
	s.add(h.get())
	println(s.exists(h.value))
	mut l := datatypes.LinkedList[Id]{}
	l.push(h.get())
	println(l.first()!)
	mut t := datatypes.BSTree[Id]{}
	t.insert(h.get())
	println(t.contains(h.value))
	mut st := datatypes.Stack[Id]{}
	st.push(h.arr[0])
	println(st.peek()!)
}
