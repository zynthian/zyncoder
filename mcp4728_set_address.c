/*
 * ******************************************************************
 * ZYNTHIAN PROJECT: Zynthian Core Library
 *
 * Utility for setting the I2C address of MCP4728 DAC chips
 *
 * Copyright (C) 2023-2024 Fernando Moyano <jofemodo@zynthian.org>
 *
 * ******************************************************************
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * For a full copy of the GNU General Public License see the LICENSE.txt file.
 *
 * ******************************************************************
 */

#include <stdint.h>
typedef uint8_t bool;

#include <MCP4728.h>

#define MCP4728_I2C_ADDR 0x60
#define MCP4728_LDAC_GPIO 24


int main() {
	struct chip * mcp4728_chip = mcp4728_initialize(2, 3, MCP4728_LDAC_GPIO, MCP4728_I2C_ADDR);
	mcp4728_setaddress(mcp4728_chip, 0x64);
	mcp4728_deinitialize(mcp4728_chip);
	return 0;
}
