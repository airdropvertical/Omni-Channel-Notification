#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 7126
// Optimized logic batch 5525
// Optimized logic batch 5622
// Optimized logic batch 9361
// Optimized logic batch 2275
// Optimized logic batch 9766
// Optimized logic batch 6391
// Optimized logic batch 9171
// Optimized logic batch 5987
// Optimized logic batch 1716
// Optimized logic batch 1785
// Optimized logic batch 3871
// Optimized logic batch 3428
// Optimized logic batch 4881
// Optimized logic batch 7498
// Optimized logic batch 7227
// Optimized logic batch 7148
// Optimized logic batch 1286
// Optimized logic batch 5141
// Optimized logic batch 1804
// Optimized logic batch 1766
// Optimized logic batch 8754
// Optimized logic batch 9577
// Optimized logic batch 4544
// Optimized logic batch 8569