package com.ttjie.effi.dto;

public class FenceSet {
    private double lat;
    private double lon;


    public FenceSet() { }

    public FenceSet(double lon, double lat) {
        this.lon = lon;
        this.lat = lat;
    }

    public double getLat() {
        return lat;
    }

    public double getLon() {
        return lon;
    }

    public void setLat(double lat) {
        this.lat = lat;
    }

    public void setLon(double lon) {
        this.lon = lon;
    }

    @Override
    public String toString() {
        return "FenceSet{" +
                "lat=" + lat +
                ", lon=" + lon +
                '}';
    }
}
