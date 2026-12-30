module m



pub struct Box {
pub:
	k int
	v []string = [1, 2].map(fn (n int) string {
		return 'n${n}'
	})
}
