Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572635;
	b=TfPnXd32y9mPMktM5iCnVKWGbye+PnCWryJmFOGOznaX2Gmu0UKaDKGgzz1uRYpnPTlG
	 0bIPw3UM6YZeUa8EWe5wk5NvsEAkUqDXQDa6bwnkZdivu7V+7b/PaDRqhrZMvRLjE7EfL
	 TB5kU30PulkbAsWpOx12Iqi4CO2VROROgWDobwDUFF7Ri4vZtFLEFhDns3+89G8PgPrif
	 OmqyNsmDB4nRBmhh3x+hJfkmUVgE75nHEDldkEybjEEZrZKBlGXiWiFFBpddabzLKugaT
	 A5seqbcYr72Hpxk1Ew9oXfuRgvQwoXOpqgUbRkzvy6W6ge5CFFqA/TnpwOKvLPA0jxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PRbLVLsxRqzqy6/UtP1wNZ4lQmVs2B+MbHCY1zAg9Ck=;
	b=GlXjm3Pv2FO7o3OjO8tibZUdCbtifQ/rIQym0SVP/VfeadTnJFhNOysztN4JRVStrt0F
	 S4gfIiYOyoZxtFtSx3LRTSKNwzsVcLhXwmJqGUQRK4mMK1rMKLQ/O6TklUCwiCPNdVcrw
	 B5084yg3jojhpyXcVsKuIwDgj5ylnt+oPqAywOb4MXcYspqwHnfLEqLMnZ8cEar+CSrsN
	 ncTJ8PIn11P0zNvwOgxJZkJaUnim2I7g9ZQdFY2KgbI5XCrx935YmLCtJv8inq1vJwN6m
	 7o+LpsIUNfUOLbzaWGVToYJbus9ZCb21mzC9kmfX8ArEGTN3SEtUE5H7cxRTHsTzHhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXJyqvZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16647606A31D;
	Fri, 18 Dec 2026 05:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXJyqvZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0EDC1F000DB;
	Fri, 18 Dec 2026 05:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572634;
	bh=PRbLVLsxRqzqy6/UtP1wNZ4lQmVs2B+MbHCY1zAg9Ck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PXJyqvZvrt9bUZRBzg0v6kQuT2+xF9dSJstnaFByYRvqfv75uSTmFe79g5bdn5iwQ
	 A5+Np+0oY2ubLcqNAgq+4j+1DvKIYwXl5b3Qr5r8btkbYwZh+b9eYqXhpuwh//zxV1
	 3g4nMpCb94mDDxs10RNuwUeDJUoTrN1WmrgzX2Jqugpe9F3dLHC/l85WW7PU+/Npqc
	 EyvOW7aYsfXVdCGKZDLDAWVscOkNXnrOYTByPbzW+VgaN2xiG5DpIxCz9DUH2Qyy4x
	 w5c+PBFgBFp92HFJH8ALnfouDH+y5oPv7R1jYbyA8/MlCjJqsJXwtkhl0IWHanCJp6
	 +MM7uh2DlRDZg==
Message-ID: <sashiko-outbox-276780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-5-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-5-derekjohn.clark@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:43:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hid-msi: removing SYNC_TO_ROM breaks userspace
  persistence ABI
- [Medium] HID: hid-msi: commit_store() wedged on -EAGAIN after RGB
  rollback
- [Medium] HID: hid-msi: LED_UNREGISTERING persists after rollback,
  breaking LED
- [Low] HID: hid-msi: improper Cc: stable tag for new ABI and untagged
  prereqs
--

commit 228fe3731b7e0b2cf1b19982cf984006ef3129e9
Author: Derek J. Clark <derekjohn.clark@gmail.com>

> HID: hid-msi: Add a commit attribute for MCU settings
>
> Four write paths end with SYNC_TO_ROM, the command that copies the MCU
> working copy to its internal flash: the M-key store behind button_m1
> and button_m2, rumble_intensity_left/right, and the RGB state write
> behind effect, speed and enabled.
>
> Changes without SYNC_TO_ROM survive until the MCU is power cycled, so a
> write on every change adds unnecessary wear on the internal flash. Add a
> write-only attribute, commit, that issues SYNC_TO_ROM on demand and drop
> it from those four paths. The name matches the write-only commit
> attributes documented upstream, qat_svn/commit in 7.1 and
> /sys/bus/cxl/devices/regionZ/commit in v6.0. The attribute lives in its
> own group so a device whose gamepad interface never comes up can still
> flush RGB settings to flash, and it refuses with -EAGAIN while an RGB
> update or a resync is pending, since a queued write has not reached the
> MCU. The replay path that clears the pending state arrives with
> "HID: hid-msi: Defer RGB updates while the MCU is suspended".
>
> This changes how userspace interacts, though it isn't a critical
> difference. Users who want the changes to persist will need to do an
> additional step, but most users are using userspace tools that set the
> last configured state on startup already. Every store currently reaches
> the flash, causing excess wear, and the life of the chip outweighs
> userspace ABI stability in this case.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216152341.uRF5WbXf-lkp=
@intel.com/
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216210153.HjZRsIlx-lkp=
@intel.com/
>
> Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
> Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
> Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>

[Severity: Low]
Should this commit carry Cc: stable@vger.kernel.org?  It introduces a new
sysfs ABI attribute alongside an intentional userspace persistence change,
and it relies on earlier series prerequisites -- commit "HID: hid-msi: Queue
the RGB work item on system_dfl_wq" and commit "HID: hid-msi: Keep RGB state
in driver memory" -- that are not tagged for stable.  Per
Documentation/process/stable-kernel-rules.rst, implicit series prerequisites
only work when those earlier patches are also marked for stable inclusion.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index e75e1e9330fdf..0086108a80d9b 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -860,6 +861,49 @@ static ssize_t reset_store(struct device *dev, struc=
t device_attribute *attr,
>  }
>  static DEVICE_ATTR_WO(reset);
> =20
> +static ssize_t commit_store(struct device *dev, struct device_attribute =
*attr,
> +			    const char *buf, size_t count)
> +{

[ ... ]

> +	flush_delayed_work(&drvdata->rgb_queue);
> +
> +	guard(mutex)(&drvdata->rom_mutex);
> +
> +	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
> +	if (smp_load_acquire(&drvdata->rgb_dirty))
> +		return -EAGAIN;

[Severity: Medium]
Can commit_store() become wedged returning -EAGAIN indefinitely if
device_add_group() for claw_rgb_attr_group fails in cfg_setup_fn()?

claw_led_brightness_set() does not check drvdata->rgb_registered, so a
brightness or multi_intensity write landing before rollback sets rgb_dirty
true, and claw_rgb_queue_fn() returns early while rgb_registered is false:

kworker (cfg_setup_fn)              userspace
led_classdev_multicolor_register()
                                    brightness store
                                      claw_led_brightness_set()
                                        rgb_dirty =3D true
                                        mod_delayed_work(&rgb_queue)
device_add_group() fails
led_classdev_multicolor_unregister()
goto try_commit
  device_add_group(&claw_commit_attr_group)
                                    commit_store()
                                      flush_delayed_work(&rgb_queue)
                                        claw_rgb_queue_fn()
                                          !rgb_registered -> return
                                      if (rgb_dirty)
                                        return -EAGAIN  <-- wedged

Every later commit write then fails with -EAGAIN, preventing userspace from
committing gamepad settings as well until a resume retry registers RGB.
Clearing rgb_dirty and cancelling rgb_queue on rollback, or gating
claw_led_brightness_set() and the rgb_dirty check on rgb_registered, would
avoid this.

[ ... ]

> @@ -926,12 +970,6 @@ static int claw_mkey_store(struct device *dev, const=
 char *buf, u8 mkey)
>  					    (u8 *)&report, sizeof(report), 25);
>  		if (ret)
>  			return ret;
> -		/* MCU will not send ACK until the USB transaction completes. ACK is s=
ent
> -		 * immediately after and will hit the stale state machine, before the =
next
> -		 * command re-arms the state machine. Timeout 0 ensures no deadlock wa=
iting
> -		 * for ACK that ill never come.
> -		 */
> -		ret =3D claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NUL=
L, 0, 0);
>  	}
> =20
>  	return ret;

[Severity: Medium]
Does removing CLAW_COMMAND_TYPE_SYNC_TO_ROM from claw_mkey_store(),
rumble_intensity_left_store(), rumble_intensity_right_store(), and
claw_write_rgb_state() break the userspace persistence ABI?

Existing userspace tools and udev rules built against 93ff13ed1c4b ("HID:
hid-msi: Add M-key mapping attributes"), f27e2e3c80ed ("HID: hid-msi: Add
RGB control interface"), and 95547c53f1c6 ("HID: hid-msi: Add Rumble
Intensity Attributes") will silently lose flash persistence across MCU power
cycles unless updated to write to the new commit attribute.  This drops
automatic persistence from infrequent one-shot M-key and rumble writes as
well as RGB updates, and the commit message also omits that standard LED
class brightness and multi_intensity stores flow through
claw_write_rgb_state() and lose persistence too.

Could flash wear be mitigated without breaking existing userspace, for
example by rate-limiting flash syncs or making deferred commit opt-in?

[ ... ]

> @@ -1862,14 +1886,14 @@ static void cfg_setup_fn(struct work_struct *work)
>  						       &drvdata->led_mc);
>  		if (ret) {
>  			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret=
);
> -			goto update_kobjects;
> +			goto try_commit;
>  		}
> =20
>  		ret =3D device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_=
group);
>  		if (ret) {
>  			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
>  			led_classdev_multicolor_unregister(&drvdata->led_mc);
> -			goto update_kobjects;
> +			goto try_commit;
>  		}

[Severity: Medium]
Does led_classdev_multicolor_unregister() leave LED_UNREGISTERING set in
drvdata->led_mc.led_cdev.flags across a later retry in cfg_setup_fn()?

led_classdev_unregister() sets LED_UNREGISTERING and neither it nor
led_classdev_register_ext() clears the flag.  When cfg_resume_fn() later
reschedules cfg_setup_fn() and re-registers the same drvdata->led_mc,
claw_led_brightness_set() still hits LED_UNREGISTERING and silently drops
every subsequent brightness and multi_intensity write until unbind and
reprobe.  Clearing LED_UNREGISTERING before re-registering (or checking
drvdata->rgb_registered instead in claw_led_brightness_set()) would prevent
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D5
