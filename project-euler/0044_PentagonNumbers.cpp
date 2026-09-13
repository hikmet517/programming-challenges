#include <iostream>
#include <set>


using namespace std;

class Pentagonal
{
    int last_pentagon = 0;
    int last_index = 0;
    set<int> pentagonals;

    int pentagonal(int i)
    {
        return i * (3 * i - 1) / 2;
    }

  public:
    void generate(int max_num)
    {
        while (last_pentagon < max_num)
        {
            last_index++;
            last_pentagon = pentagonal(last_index);
            pentagonals.insert(last_pentagon);
        }
    }

    bool is_pentagonal(int num)
    {
        generate(num);
        auto it = pentagonals.lower_bound(num);
        if (num == *it)
        {
            return true;
        }
        return false;
    }

    set<int>::const_iterator begin() const noexcept
    {
        return pentagonals.cbegin();
    }

    set<int>::const_iterator end() const noexcept
    {
        return pentagonals.cend();
    }
};


int main()
{
    constexpr int MAX_PENTAGONAL = 1000000;

    // generate some pentagonals
    Pentagonal p;
    p.generate(MAX_PENTAGONAL);

    // find the pair
    for (auto it_i = p.begin(); it_i != p.end(); it_i++)
    {
        for (auto it_j = p.begin(); it_j != it_i; it_j++)
        {
            int sum = *it_i + *it_j;
            int diff = abs(*it_i - *it_j);
            if (p.is_pentagonal(sum) && p.is_pentagonal(diff))
            {
                cout << *it_i << ", " << *it_j << ", diff: " << diff << "\n";
                return 0;
            }
        }
    }

    return 1;
}
