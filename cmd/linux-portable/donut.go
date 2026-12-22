package main

import (
	"math"
	"strings"
)

func renderDonut(angle float64, width, height int) string {
	if width < 1 || height < 1 {
		return ""
	}
	const (
		radiusMajor = 1.0
		radiusMinor = 0.42
		camera      = 4.8
	)
	zBuffer := make([]float64, width*height)
	pixels := make([]rune, width*height)
	for i := range pixels {
		pixels[i] = ' '
	}
	shades := []rune(".,-~:;=!*#$@")
	cosA, sinA := math.Cos(angle), math.Sin(angle*0.73)
	cosB, sinB := math.Cos(angle*0.61), math.Sin(angle*0.61)

	for theta := 0.0; theta < 2*math.Pi; theta += 0.075 {
		ct, st := math.Cos(theta), math.Sin(theta)
		for phi := 0.0; phi < 2*math.Pi; phi += 0.035 {
			cp, sp := math.Cos(phi), math.Sin(phi)
			ring := radiusMajor + radiusMinor*ct
			x := ring * cp
			y := ring * sp
			z := radiusMinor * st

			// Rotate around the X and Z axes.
			xr := x*cosB - y*sinB
			yr := x*sinB + y*cosB
			yr2 := yr*cosA - z*sinA
			zr := yr*sinA + z*cosA

			depth := 1 / (camera + zr)
			scale := float64(width) * 0.72
			xp := int(float64(width)/2 + scale*depth*xr)
			yp := int(float64(height)/2 - scale*depth*yr2*0.48)
			if xp < 0 || xp >= width || yp < 0 || yp >= height {
				continue
			}

			nx := ct * cp
			ny := ct * sp
			nz := st
			nxr := nx*cosB - ny*sinB
			nyr := nx*sinB + ny*cosB
			nyr2 := nyr*cosA - nz*sinA
			nzr := nyr*sinA + nz*cosA
			light := -0.35*nxr + 0.55*nyr2 + 0.75*nzr
			if light < 0 {
				continue
			}
			index := yp*width + xp
			if depth <= zBuffer[index] {
				continue
			}
			zBuffer[index] = depth
			shade := int(light * float64(len(shades)-1))
			if shade >= len(shades) {
				shade = len(shades) - 1
			}
			pixels[index] = shades[shade]
		}
	}

	lines := make([]string, height)
	for y := 0; y < height; y++ {
		lines[y] = string(pixels[y*width : (y+1)*width])
	}
	return strings.Join(lines, "\n")
}
