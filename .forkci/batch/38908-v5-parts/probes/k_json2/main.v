import x.json2
type Id = int
type Meters = f64
type Name = string
struct Holder[T] { value T arr []T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) all() []T { return h.arr }
struct Rec { id Id m Meters ids []Id }
fn main() {
	h := Holder[Id]{value: 3, arr: [Id(4), Id(2)]}
	m := Holder[Meters]{value: 3.5, arr: [Meters(4.5), Meters(2)]}
	s := Holder[Name]{value: 'a"b', arr: [Name('x')]}
	r := Holder[Rec]{value: Rec{h.value, m.get(), h.all()}}
	println(json2.encode(h.value))
	println(json2.encode(h.get()))
	println(json2.encode(h.all()))
	println(json2.encode(m.value))
	println(json2.encode(m.get()))
	println(json2.encode(s.get()))
	println(json2.encode(s.all()))
	println(json2.encode(r.get()))
	println(json2.encode({'k': h.get()}))
	println(json2.encode([s.get()]))
}
