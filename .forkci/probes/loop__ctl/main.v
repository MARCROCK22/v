import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	mut t := 0 for i := 0; i < 3; i++ { v := Value{} if i == 1 { continue } t += v.n } for _ in 0 .. 2 { t += Value{}.n } println(t)
}
