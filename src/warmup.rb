def fib(n)

    return [] if n == 0
    return [0] if n == 1
    x0 = 0
    x1 = 1

    arr = [x0, x1] 

    while arr.length < n
        temp = x1
        x1 += x0
        x0 = temp

        arr << x1
    end
    return arr
end

def isPalindrome(n)
    if n < 10
        return true
    end

    str = n.to_s
    rev = str.reverse

    if n == rev.to_i
        return true
    else
        return false
    end
end

def nthmax(n, a)
    sort = a.uniq.sort.reverse
    return sort[n]
end

def freq(s)
    return "" if s.empty?
    usedMost = s.chars.tally.max_by{|char, count| count }[0]

    return usedMost
end

def zipHash(arr1, arr2)
    return {} if arr1.empty? && arr2.empty?
    return nil if arr1.length != arr2.length
    
    newHash = arr1.zip(arr2).to_h

    return newHash
end

def hashToArray(hash)
    keys = hash.keys
    vals = hash.values

    arr = []

    n = 0;
    while n < keys.length
        arr << [keys[n], vals[n]]
        n+=1
    end
    return arr
end
