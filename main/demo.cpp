#include <iostream>
#include <SFML/Window.hpp>
#include "glog/logging.h"
#include <fmt/core.h>


using namespace std;

// Note - this is using SFML 2.6, so look at those tutorials
int main(void) {
	cout << "Hello world!" << endl;

	fmt::print("{} - The C++ Package Manager!\n", "Conan");

	google::InitGoogleLogging("glog");
	LOG(ERROR) << "GLog installed and printing output";

	sf::Window window(sf::VideoMode({800, 600}), "My window");

	while (window.isOpen()) {
		sf::Event event;
		while (window.pollEvent(event)) {
			if (event.type == sf::Event::Closed)
				window.close();
		}
	}

	cout << "Window was closed, bye!" << endl;
	return 0;
}
