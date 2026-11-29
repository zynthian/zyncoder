#!/bin/bash
# ******************************************************************************
# ZYNTHIAN PROJECT: Zynthian Core Library
#
# Build the zyncoder library
#
# Copyright (C) 2019-2023 Fernando Moyano <jofemodo@zynthian.org>
#
# ******************************************************************************
#
# This program is free software; you can redistribute it and/or
# modify it under the terms of the GNU General Public License as
# published by the Free Software Foundation; either version 2 of
# the License, or any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU General Public License for more details.
#
# For a full copy of the GNU General Public License see the LICENSE.txt file.
#
# ******************************************************************************

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"

pushd $DIR
	if [ ! -d build ]; then
		mkdir build
	fi
	pushd build

		# Detect headphones amplifier kernel driver
		if lsmod | grep -wq "^snd_soc_tpa6130a2"; then
			export TPA6130_KERNEL_DRIVER_LOADED=1
		else
			export TPA6130_KERNEL_DRIVER_LOADED=0
		fi

		if [ "$1" == "debug" ]; then
			cmake -DCMAKE_BUILD_TYPE=Debug ..
		else
			cmake ..
		fi
		make
	popd
popd
