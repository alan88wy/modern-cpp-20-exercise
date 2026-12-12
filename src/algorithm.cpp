// Vector
//
// Vector methods:
// 1. std::sort - sort the vector
// 2. std::find - find the first occurrence of the comparator
// 3. std::copy - copy the vector to another vector
// 4. std::max_element - find the maximum element in the vector
// 5. std::min_element - find the minimum element in the vector
// 6. std::count_if - count the number of elements that satisfy a condition
// 7. std::erase - erase the elements from the vector
// 8. std::for_each - apply a function to each element in the vector
//    8.1 for (auto& i : v) - iterate through the vector and modify the elements
//    8.2 for (auto const& i : v) - iterate through the vector and avoid copying the elements
//    8.3 for (i = 0; i < v.size(); i++) - iterate through the vector using index
// 9. Adding elements to the vector using push_back
//    Example: v.push_back(10); // add 10 to the end of the vector
// 10. Removing elements from the vector using erase
//     example: v.erase(v.begin() + 2); // erase the element at index 2
// 11. Getting the size of the vector using size()
// 12. Getting the capacity of the vector using capacity()
//     example: std::cout << "Capacity : " << v.capacity() << "\n";
// 13. Getting the maximum size of the vector using max_size()
// 14. Checking if the vector is empty using empty()
// 15. Clearing the vector using clear()
// 16. Resizing the vector using resize()
//     example: v.resize(10); // resize the vector to 10 elements
// 17. Reserving space in the vector using reserve()
// 18. Shrinking the vector using shrink_to_fit()
//     example: v.shrink_to_fit(); // shrink the vector to fit the size of the vector
// 19. Accessing elements in the vector using at() and operator[]
// 20. Accessing the first and last elements in the vector using front() and back()
// 21. Swapping two vectors using swap()
// 22. Inserting elements into the vector using insert()
//     example: v.insert(v.begin() + 2, 10); // insert 10 at index 2
// 23. Emplacing elements into the vector using emplace()
//     example: v.emplace(v.begin() + 2, 10); // emplace 10 at index 2
// 24. Emplacing elements at the end of the vector using emplace_back()
//     example: v.emplace_back(10); // emplace 10 at the end of the vector
// 25. Getting the data pointer of the vector using data()
//     example: int* ptr = v.data(); // get the data pointer of the vector
// 26. Getting the iterator to the beginning and end of the vector using begin() and end()
// 27. Getting the reverse iterator to the beginning and end of the vector using rbegin() and rend()
// 28. Getting the const iterator to the beginning and end of the vector using cbegin() and cend()
//     example: auto it = v.cbegin(); // get the const iterator to the beginning of the vector
//     result: it points to the first element of the vector
//     cannot modify the element pointed to by it
// 29. Getting the const reverse iterator to the beginning and end of the vector using crbegin() and crend()
// 30. Getting the iterator to the last element of the vector using end() - 1
// 31. Getting the iterator to the first element of the vector using begin()
// 32. Getting the iterator to the last element of the vector using rbegin()
// 33. Getting the iterator to the first element of the vector using rend() - 1
// 34. Getting the iterator to the last element of the vector using crbegin()
// 35. Getting the iterator to the first element of the vector using crend() - 1
// 36. Getting the iterator to the last element of the vector using cend() - 1
// 37. Getting the iterator to the first element of the vector using cbegin()
// 38. Getting the iterator to the last element of the vector using cend() - 1
// 39. Getting the iterator to the first element of the vector using cbegin()
// 40. Getting the iterator to the last element of the vector using cend() - 1
// 41. Getting the iterator to the first element of the vector using cbegin()
// 42. Getting the iterator to the last element of the vector using cend() - 1
// 43. Getting the iterator to the first element of the vector using cbegin()
// 44. Getting the iterator to the last element of the vector using cend() - 1


#include <iostream>
#include <algorithm>
#include <vector>

int main()
{

    std::vector<int> v = { 5,2,6,19,3,66,3,2};

    std::cout << "v : ";

    for (auto i : v)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    std::cout << "Sort : ";

    std::sort(v.begin(), v.end());

    for (auto i : v)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    /*
     * To sort a container in descending order, we pass in an additional argument called a comparator. 
     * There is a built-in comparator called std::greater, which does the comparisons using the operator > and 
     * allows the std::sort function to sort the data in ascending order.
    */

    v = { 5,2,6,19,3,66,3,2};

    std::sort(v.begin(), v.end());

    for (auto i : v)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    v.push_back(100);
    v.push_back(200);

    std::cout << "Total number of elements : " << v.size() << "\n";

    std::sort(v.begin(), v.end());

    for (auto i : v)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";
    
    std::sort(v.begin(), v.end(), std::greater());

    std::cout << "Sort (Reverse): ";

    for (auto i : v)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    // std::find - find the first occurrence of the comparator

    std::cout << "Find first occurrence of 3 in v : ";

    auto f = std::find(v.begin(), v.end(), 3);

    if (f != v.end())
    {
        std::cout << "Found 3 -> " << *f << "\n";
    } else {
        std::cout << "3 Not Found!\n";
    }
    
    // std::copy
    std::vector<int> dest(8);

    std::copy(v.begin(), v.end(), dest.begin());

    std::cout << "Copy from v to dest : ";

    for (auto i : dest)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    std::vector<int> dest4(4);

    std::copy(v.begin(), v.begin() + 4, dest4.begin());

    std::cout << "Copy first 4 elements : ";

    for (auto i : dest4)
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    auto it = std::max_element(v.begin(), v.end());

    std::cout << "Maximum : " << *it << "\n";

    it = std::min_element(v.begin(), v.end());

    std::cout << "Minimum : " << *it << "\n";

    // std::count_if

    auto getEven = std::count_if(v.begin(), v.end(), [](int x) { return x % 2 == 0;});

    std::cout << "Number of even elements : " << getEven << "\n";

    auto it2 = std::find(v.begin(), v.end(), 2);

    while (it2 != v.end())
    {
        v.erase(it2);

        it2 = std::find(v.begin(), v.end(), 2);
    }

    std::cout << "v after deleting no 2 from the list : ";

    for (auto i : v)  
    {
        std::cout << i << " ";
    }

    // The above can be done this way too
    // for (i = 0; i < v.size(); i++)
    // {
    //     std::cout << v[i] << " "; or
    //     std::cout << v.at(i) << " ";
    // }

    std::cout << "\n";

    std::cout << "v double each element : ";

    for (auto& i : v)
    {
        i *= 2;
    }

    for (auto const& i : v)   // This ensure value is not modified and also avoids copying the value
    {
        std::cout << i << " ";
    }

    std::cout << "\n";

    return 0;
}