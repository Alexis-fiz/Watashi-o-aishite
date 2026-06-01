if (!instance_exists(target)) { instance_destroy(); exit; }
if (!instance_exists(owner))  { instance_destroy(); exit; }
if (!owner.joined)            { instance_destroy(); exit; }

time_accumulated += delta_time / 1000;
progress = scr_beam_progress(self);
if (scr_beam_has_reached_target(self)) {
    progress = 1;
}
