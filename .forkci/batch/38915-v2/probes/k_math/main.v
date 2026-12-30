import math
import time
type Id = int
type Meters = f64
struct Holder[T] { value T }
fn (h Holder[T]) get() T { return h.value }
fn main() {
	h := Holder[Id]{3}
	m := Holder[Meters]{3.5}
	d := Holder[time.Duration]{1500 * time.millisecond}
	n := 7
	println(math.max(h.value, 2))
	println(math.max(h.get(), 9))
	println(math.max(h.get(), n))
	println(math.max(n, h.get()))
	println(math.min(m.value, 2.5))
	println(math.max(m.get(), 9.5))
	println(math.abs(h.get()))
	println(math.max(d.get(), time.second))
	println(math.min(d.value, 2 * time.second))
	println(math.max(d.value * 2, time.second))
	println(math.max(time.second, d.get() * 3))
}
