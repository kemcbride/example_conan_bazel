# With all the files popualted, we build the project with the following commands:
#
#
#SFML project - m anually required installs
# libudev-dev libgl-dev libgl1-mesa-dev
# libx11-dev libx11-xcb-dev libfontenc-dev libice-dev libsm-dev libxau-dev libxaw7-dev
# Actually this list is crazy long. I'm going to change the conan setting to allow it to
# install the crap via the package manager, aka conan
# # NVM fails with perms issues anyways blahhh
# libxcomposite-dev libxcursor-dev libxdamage-dev libxi-dev libxfixes-dev libxinerama-dev libxkbfile-dev libxmuu-dev
# libxrandr-dev libxres-dev libxss-dev libxtst-dev libxv-dev libxxf86vm-dev libxcb-glx0-dev libxcb-render0-dev libxcb-render-util0-dev
#  libxcb-xkb-dev libxcb-icccm4-dev libxcb-image0-dev libxcb-keysyms1-dev libxcb-randr0-dev libxcb-shape0-dev libxcb-sync-dev 
# libxcb-xfixes0-dev libxcb-xinerama0-dev libxcb-dri3-dev libxcb-cursor-dev uuid-dev libxcb-dri2-0-dev libxcb-dri3-dev libxcb-present-dev 
# libxcb-composite0-dev libxcb-ewmh-dev libxcb-res0-dev
# libxcb-util-dev libxcb-util0-dev
# pkg-conf (not part of sfml, but needed for conan)

conan install . --build=missing

bazel --bazelrc=./conan/conan_bzl.rc build --config=conan-config //main:demo

# Run the code with:
#
bazel --bazelrc=./conan/conan_bzl.rc run --config=conan-config //main:demo
