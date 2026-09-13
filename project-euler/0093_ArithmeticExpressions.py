from typing import Iterable, Optional, List, Set, Tuple
from itertools import combinations_with_replacement, combinations, permutations

OPS = ["+", "-", "*", "/"]
NUMS = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]


def longest_init_sequence(lst: List) -> int:
    if len(lst) > 0 and lst[0] == 1:
        seq = 1
        for i in range(1, len(lst)):
            if lst[i] - lst[i - 1] == 1:
                seq += 1
            else:
                break
        return seq
    return 0


# eval expressions written in reverse-polish notation
def eval_symbols(symbols: Iterable) -> Optional[float]:
    s = []
    for c in symbols:
        if c in OPS:
            if len(s) >= 2:
                second = s.pop()
                first = s.pop()
                if c == "+":
                    s.append(first + second)
                elif c == "-":
                    s.append(first - second)
                elif c == "*":
                    s.append(first * second)
                elif c == "/":
                    if second != 0:
                        s.append(first / second)
                    else:
                        return None
            else:
                return None
        elif c in NUMS:
            s.append(ord(c) - ord("0"))

    if len(s) == 1:
        return s.pop()
    else:
        return None


def eval_perms(symbols: Iterable) -> Set[float]:
    s = set()
    for p in permutations(symbols):
        res = eval_symbols(p)
        if res:
            s.add(res)
    return s


def main():
    max_generated = []
    max_seq = 0
    max_nums = set()
    for nums in combinations(NUMS, 4):
        generated = set()
        print("nums:", nums)
        for ops in combinations_with_replacement(OPS, 3):
            symbols = nums + ops
            # print("symbols:", symbols)
            generated |= eval_perms(symbols)
        filtered = []
        for f in generated:
            x = round(f)
            if x > 0 and abs(f - x) < 0.0000001:
                filtered.append(x)
        filtered.sort()
        seq = longest_init_sequence(filtered)
        if seq > max_seq:
            max_seq = seq
            max_nums = nums
            max_generated = filtered
        print("seq:", seq)
        print(filtered)
    print("================================")
    print("nums:", max_nums)
    print("sequence: ", max_seq)
    print(max_generated)


if __name__ == "__main__":
    main()
