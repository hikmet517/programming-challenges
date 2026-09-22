#include <bits/stdc++.h>

using namespace std;


vector<int> num_to_digits(int num)
{
    vector<int> res;
    do
    {
        int digit = num % 10;
        res.push_back(digit);
        num /= 10;
    } while (num != 0);
    reverse(begin(res), end(res));
    return res;
}


int fact(int num)
{
    int res = 1;
    for (int i = 1; i <= num; i++)
    {
        res *= i;
    }
    return res;
}


int digit_fact_sum(int num)
{
    int sum = 0;
    for (auto i : num_to_digits(num))
    {
        sum += fact(i);
    }
    return sum;
}


int cycle(int start)
{
    unordered_set<int> nums{start};
    int num = start;
    while (1)
    {
        int new_num = digit_fact_sum(num);
        if (nums.find(new_num) != nums.end())
        {
            return nums.size();
        }
        else
        {
            nums.insert(new_num);
        }
        num = new_num;
    }
    return -1;
}


int main()
{
    int sum = 0;
    for (int i = 100; i < 1000000; i++)
    {
        int res = cycle(i);
        if (res == 60)
        {
            cout << i << "\n";
            sum++;
        }
    }
    cout << "solution: " << sum << "\n";

    return 0;
}
