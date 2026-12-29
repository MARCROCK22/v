type Id = int
struct Holder[T] { value T }
fn Holder.second[T, U](h Holder[T], u U) U { return u }
fn Holder.first[T, U](h Holder[T], u U) T { return h.value }
fn wrap[W](w W) []W { return [w] }
fn outer[T](x T) string {
 h := Holder[string]{'q'}
 a := wrap(Holder.second(h, Id(1)))
 b := wrap(Holder.first(h, Id(1)))
 c := wrap(Holder.first(Holder[Id]{4}, x))
 d := wrap(Holder.second(Holder[Id]{4}, x))
 return '${typeof(a).name}${a} ${typeof(b).name}${b} ${typeof(c).name}${c} ${typeof(d).name}${d}'
}
fn main() { println(outer(1.5))
 println(outer('s')) }
