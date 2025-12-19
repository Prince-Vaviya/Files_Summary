for i in {1..16};
do 
    touch -d "2025-12-${i} 00:00:00" backup_test/backup${i}.cpp
    cat > backup_test/backup${i}.cpp << EOF
#include <iostream>
using namespace std;
int main() {
    cout << "This is backup${i}.cpp" << endl;
    return 0;
}
EOF
done