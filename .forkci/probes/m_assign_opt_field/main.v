import other
import value { Value }

struct Ho { mut: x ?Value }
fn main() { other.touch() mut h := Ho{} h.x = Value{} println(h.x?.n) }
