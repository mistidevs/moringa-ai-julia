import sys
import time

def mid_square_iter(seed, mid_size=4, max_iters=1000):
    """
    Run mid-square iterations starting from seed (any non-negative integer),
    printing each step and timing the entire process.
    """
    if seed < 0:
        raise ValueError("Seed must be a non-negative integer.")
    
    seen = set()
    number = seed

    start_time = time.time()

    print(f"Start seed: {number}")

    for i in range(1, max_iters + 1):
        sq = number * number
        s = str(sq)

        # ensure we have enough digits: pad if needed
        total_len = max(len(s), mid_size * 2)
        s = s.zfill(total_len)

        # compute middle portion
        start = (total_len - mid_size) // 2
        mid_digits = s[start:start + mid_size]

        number = int(mid_digits)
        print(
            f"#{i}: square = {sq} → padded \"{s}\" → middle{mid_size} = {mid_digits} → next = {number}"
        )

        if number == 0:
            print(f"Stopped: middle digits became zero at iteration {i}.")
            break

        if number in seen:
            print(f"Stopped: number {number} already seen — entering a cycle at iteration {i}.")
            break

        seen.add(number)

    end_time = time.time()
    elapsed = end_time - start_time
    print(f"Total time: {elapsed:.6f} seconds")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python mid_square.py <seed> [mid_size] [max_iters]")
    else:
        try:
            seed_val = int(sys.argv[1])

            mid_size_val = int(sys.argv[2]) if len(sys.argv) > 2 else 4
            max_iters_val = int(sys.argv[3]) if len(sys.argv) > 3 else 1000

            mid_square_iter(seed_val, mid_size_val, max_iters_val)
        except ValueError as e:
            print(f"Error: {e}")
