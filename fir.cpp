#include <fstream>
#include <array>
#include <iomanip>

int main() {
    std::ifstream in("input.csv");
    std::ofstream out("output.csv");
    if (!in || !out) return 1;

    std::array<double, 8> history{};
    double x;
    out << std::setprecision(17);

    while (in >> x) {
        for (int i = 7; i > 0; --i)
            history[i] = history[i - 1];
        history[0] = x;

        double y = 0;
        for (double sample : history)
            y += sample / 8.0;

        out << y << '\n';
    }
}
