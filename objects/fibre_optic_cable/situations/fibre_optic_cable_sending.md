---
tags: [situation]
---

# Fibre-optic cable: Sending light

<!-- BEGIN GENERATED: links -->
**Object:** [Fibre-optic cable](../fibre_optic_cable.md)

**Conditions:** steady wavelength and power; same loss throughout; no amplifier; losses at connectors, joins and bends ignored

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| light guided by the fibre | along the fibre | [Critical angle](../../../physics/optics/reflection/critical_angle/critical_angle.md) | [Numerical aperture of an optical fibre](../../../physics/optics/optical_fibres/fibre_numerical_aperture/fibre_numerical_aperture.md) |
| loss of optical power | less power along the fibre | [Power loss in an optical fibre](../../../physics/optics/optical_fibres/fibre_loss/fibre_loss.md) | – |

**Other rules:** [Snell's law](../../../physics/optics/refraction/snells_law/snells_law.md), [Fibre V number](../../../physics/optics/optical_fibres/fibre_v_number/fibre_v_number.md), [Laser gain needed to start](../../../physics/optics/lasers/laser_threshold/laser_threshold.md), [Approximate LED wavelength](../../../physics/optics/light_sources_and_detectors/led_wavelength/led_wavelength.md), [Photodiode response](../../../physics/optics/light_sources_and_detectors/photodiode_response/photodiode_response.md)

**Results:** [Fibre-optic cable: length set by power loss](../results/fibre_optic_cable_length/fibre_optic_cable_length.md)

**Missing rules:** signal spreading; losses at connectors, joins and bends
<!-- END GENERATED: links -->

Light stays in a wide fibre by total internal reflection. Narrow single-mode fibres need wave optics. **Don't count the critical angle and numerical aperture as separate effects**: they describe the same guiding.

Use the correct loss for the light's wavelength. Real cables also lose power at joins, connectors and tight bends. Even when enough power arrives, a signal can spread out and limit the data rate.
