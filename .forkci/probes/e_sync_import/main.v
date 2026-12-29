import sync
import rand
struct S { a int }
fn main() {
	mut mu := sync.new_mutex()
	mu.lock() mu.unlock()
	_ := rand.intn(3) or { 0 }
	$for f in S.fields { println(f.name) }
}
