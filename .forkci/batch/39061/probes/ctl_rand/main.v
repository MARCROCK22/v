import crypto.rand as crand
import rand
import rand.seed
import math

fn main() {
	rand.seed(seed.time_seed_array(2))
	b := crand.bytes(4)!
	n := rand.intn(5)!
	println("${b.len} ${n < 5} ${math.sqrt(4)}")
}
