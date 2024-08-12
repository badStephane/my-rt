use crate::utils::ray::Ray;
use crate::utils::hittable::{Hittable, HitRecord};
use std::ops::Range;

pub struct HittableList {
    pub objects: Vec<Box<dyn Hittable>>,
}

// Rest of the implementation...
