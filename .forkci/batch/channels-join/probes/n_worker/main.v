fn main() {
	jobs := chan int{cap: 4}
	done := chan int{}
	spawn fn [jobs, done] () {
		mut sum := 0
		for {
			n := <-jobs or { break }
			sum += n
		}
		done <- sum
	}()
	for i in 0 .. 100 {
		jobs <- i
	}
	jobs.close()
	x := <-done
	println(x)
}
