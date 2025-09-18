class PhoneBook
    def initialize
        @nameArray = Array.new()
        @numArray = Array.new()
        @isListedArray = Array.new()

    end

    def add(name, number, is_listed)
        if number.length != 12 && number[3] != '-' && number[7] != '-'
            return false
        end    

        n = 0
        while n < @nameArray.length
           if @nameArray[n] == name
            return false 
           end
           n+=1
        end

        @nameArray << name
        @numArray << number
        @isListedArray << is_listed

        return true
    end

    def lookup(name)
        n = 0
        while n < @nameArray.length
            if name == @nameArray[n]
                if @isListedArray[n] == true
                    return @numArray[n]
                end
            end
            n+=1
        end
        return nil
    end

    def lookupByNum(number)
        n = 0
        while n < @numArray.length
            if number == @numArray[n]
                if @isListedArray[n] == true
                    return @nameArray[n]
                end
            end
            n+=1
        end
        return nil
    end

    def namesByAc(areacode)
        n = 0
        searchArr = Array.new()

        while n < @numArray.length
            if areacode == @numArray[n][0, 3]
                searchArr << @nameArray[n]
            end
            n+=1
        end

        return searchArr
    end
end
