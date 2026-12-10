// Reference: Units and Tolerance Forms
// Focus: physical unit suffixes, the prefix and infix tolerance forms,
//        the force and torque spelling families.

module main
{
    io GND
    io VOUT

    // Plain quantities: the unit rides the number with no space.
    let v_rail = 3.3V
    let c_bulk = 100uF
    let r_shunt = 10mΩ

    // The force family: newtons, gram-force, ounce-force, pound-force.
    // (gf wins the longest-match race over the mass gram; a force row
    // written in ounces spells ozf, because bare oz stays the mass family.)
    let f_latch = 100gf
    let f_seat = 4.4482216N             // = 1 lbf
    // The infix tolerance form (nominal ± deviation) belongs on an attribute
    // row, not a let binding:  force = 2.1ozf ± 0.7ozf

    // The torque family: the product form is one token, never a division.
    let t_detent = 3mN*m ~ 17mN*m       // range
    let t_dip = 144gf*cm ~ 432gf*cm     // gram-force centimetres (rotary DIP grades)

    // The prefix tolerance form stays a symmetric window.
    let v_tol = ±5%

    DC.SRC PWR(5V, 500mA)
    PWR.1 -> VOUT
    PWR.2 -> GND
}
