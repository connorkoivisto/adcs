# adcs

# Problem Formulation 

The satellite will be modeled as a decoupled 3-axis rotational body with the goal of detumbling. 
Each axis will be modeled as follows:

$\dot{\omega} = J^{-1} \tau$

This yields the transfer function $\frac{1}{Js}$

Next, the controller is formed using the loopshaping method with the following components:

$k_g = \frac{1}{|G(j \omega_L)|}$

$k_b(s) = \frac{\beta_b s + \omega_b}{s \sqrt{\beta_b^2 + 1}}$

$k_l(s) = \frac{\beta_l s + \omega_l}{s + \beta_l \omega_l}$

$k_r(s) = \frac{p}{s+p}$

The controller for each axis will be designed based on its moment of inertia and control input limits, and then will be passed into a control allocation algorithm.

# Controller Tuning


Initial Bode Plot of Plant With No Controller
<img width="1070" height="663" alt="image" src="https://github.com/user-attachments/assets/2a688b0d-6a78-4bd6-a64a-5fb6279ab3a2" />

Bode Plot of $L(s)$ with the following:
$\omega_l = 40$, 
$k_g = 1$,
$\beta_{b} = \sqrt{10}$,
$\beta_{l} = \sqrt{10}$

<img width="969" height="643" alt="image" src="https://github.com/user-attachments/assets/45f262cd-cbfb-4c4e-8378-056bfbacc0f7" />

To change the magnitude of the X-Axis at the loop frequency $k_{gx}$ will be set to $\frac{1}{2.7258}$

<img width="1411" height="954" alt="image" src="https://github.com/user-attachments/assets/75da7ca7-9431-48f9-80b0-cc84ccc6123c" />

Next, the slope a decade around the loop frequency was too shallow, so the derivative controller was removed.

<img width="1396" height="954" alt="image" src="https://github.com/user-attachments/assets/787b8073-c90f-48b0-ba69-d05c495705bf" />
This had the desired effect with a loss in phase margin; however, it remained within the acceptable range of $45 \text{\textdegree}$. 

To improve noise rejection, a low-pass filter was implemented to reduce gain at high frequency.
<img width="1411" height="955" alt="image" src="https://github.com/user-attachments/assets/f5347db8-f8c3-4672-be11-459bdf0db7a1" />

This resulted in a stable controller with good reference tracking, noise rejection, and response time.
