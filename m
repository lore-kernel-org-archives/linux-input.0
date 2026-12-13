Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198497;
	b=1BYFboyOXGBSMSktvcr0YEVQukMFGBvefrGtwCUckF8VAWX2617K6rO7IZNEs7cIjn8I
	 Ka1X75SrT28GbCa+JOzYROehpktNJwZ3vlSZInst6Wty1j+bnnFZKcWu5SK7VXuKlBICX
	 g4HlGG4kIVccFqzTE+/8n4L7g5iuhiQK1a7+9O2DY6Yqi1zS6DA8Jup5YaHQFULOLcGr9
	 KsPuQMLmvVWO4DNgtvAmQ2otrDmPM65/IlqIkhKVj/l3UdIVeGIgp+yg6zOsO++Na96IK
	 WI22Fubj4JhHpbWT6svmzpyNoE1aRsLxJ/qgpqIavBPABRdFUshyTBwZy00oOaCZ1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fgu0t9Y3uVDAwTTNhPPiPFw2I45USvOfRsINypKGK6U=;
	b=UmPFY4KiVt2coQAzV8xUmLddoeVj39p0WfY2dSke2hR9Y3uw08uRmJDZ7Rddf++DJeuW
	 9uUqsyOWOV/RVbYw4PKtGYI2MZSh+rOwJDzyvFjtHpHxC/j3BVkSL0by4WEX8Mgs5IYvE
	 DLzDuJ0rkz7knJ5eZuOwIWHEdJTXCx8ZXMez356o07BU4+HbB9ZQnZnWUrzDgblYZmaoD
	 1zEB7E3mAYdVY3Yc7lAnKP7JjME/5UmRPwdpx5LQsiCljUjnhdfs4EuRRwu6+pbJJIZkB
	 VGFxzqJid9GG1oQrlqSe+byvaZii04g+xNqo6IWyVlziE6fUw/oIMl1thuZc5xtoQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Upfh9Ok9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6E3606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Upfh9Ok9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1744D1F00936;
	Sun, 13 Dec 2026 21:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198497;
	bh=Fgu0t9Y3uVDAwTTNhPPiPFw2I45USvOfRsINypKGK6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Upfh9Ok9PdHkaSK0eW1ob3o+VfyHm6BWfN3c9rwqpS05RJgK6kQhFlMtYVdXJcdiK
	 gDZt9x0HoFiJKzPRGVsI7/iH0x5oWlmUK2MMyY5ERNJDr/nql5xArSJ2+/a1dNC/qB
	 Wczv+ySvei0ecMCN/0M8XWdPQSaRR3wOBRiaRMCd6C5nLLEFWXp7erU4Dlh5+OGorN
	 tiXhcGFsRUc+KvlFVCgdVqNh04Z3sSiFGhzFzzpQFfQNG8GgYYi1KR279hCKS2cqUb
	 ghXb2GsOB9iH/5kMNkiGHvAEItKgAic0w5Iq3H7xkxYpzEY3HJ+z1pFjbVdqvfwL0E
	 99CBzCToSGIpw==
Message-ID: <sashiko-outbox-267324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 14/20] HID: asus: add support for btn remapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-15-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-15-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:48:16 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: asus: hid_hw_power() in ally reset_resume self-deadlocks
  runtime PM
- [Medium] HID: asus: incomplete single-pair rollback in
  button_remap_store()
- [Low] HID: asus: unlocked read of turbo_support in
  ally_create_button_attributes()
- [Low] HID: asus: undisclosed writable macro sysfs ABI in commit
  message
- [Low] HID: asus: unnecessary heap allocations for remap and macro
  sysfs attrs
- [Low] HID: asus: apply button mappings after gamepad mode failure in
  ally init
--

commit 428806a14ebdbe5eeb4baf2161e4f722157b9a08
Author: Denis Benato <denis.benato@linux.dev>

> HID: asus: add support for btn remapping
>
> Add support for buttons remapping: the ability to assign different
> button events to each one of the physical button on the device.
>
> Each button exposes a remap_available sysfs attribute listing the
> valid remap target names for the current gamepad mode: M1 and M2
> can be remapped to anything at any time, while other buttons may
> only be remapped to gamepad codes in gamepad mode and keyboard,
> mouse and media codes in desktop mode.
>
> When the gamepad mode is changed the firmware automatically restores
> its internal defaults, so the software cache is refreshed to reflect
> the hardware state.
>
> Co-developed-by: Luke Jones <luke@ljones.dev>
> Signed-off-by: Luke Jones <luke@ljones.dev>
> Signed-off-by: Denis Benato <denis.benato@linux.dev>
> Signed-off-by: Jonathan LoBue <jlobue10@gmail.com>

[Severity: Low]
Should the commit message also describe the new writable macro sysfs
attribute?

Each button directory exposes a macro file alongside remap and
remap_available, and gamepad_mode_store() resets and notifies it on mode
changes.  Unlike remap, ally_remap_code_valid() accepts any code for
macro regardless of gamepad_mode.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 1b013562aff09..9808cc3599d48 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1035,12 +1040,215 @@ struct ally_turbo_config {
>  	struct ally_btn_turbo_params btn_m1;
>  };
> =20
> +struct button_remap_attr {
> +	struct device_attribute dev_attr;
> +	enum ally_button_id button_id;
> +	bool is_macro;
> +};
> +
> +#define to_button_remap_attr(x) container_of(x, struct button_remap_attr=
, dev_attr)
> +
>  struct ally_btn_sysfs_entry {
>  	struct attribute_group group;
> -	struct attribute *attrs[5];
> +	struct attribute *attrs[8];
>  	enum ally_button_id btn;
>  	struct device_attribute attr_turbo_period;
>  	struct device_attribute attr_toggle_period;
> +	struct button_remap_attr *remap_attr;
> +	struct button_remap_attr *macro_attr;
> +	struct device_attribute attr_remap_available;
> +};

[Severity: Low]
Can remap_attr and macro_attr be embedded directly in struct
ally_btn_sysfs_entry instead of being allocated separately?

This isn't a bug, but entries is already allocated as an array of
ALLY_BTN_MAX elements and embeds the sibling device_attribute fields by
value.  Embedding remap_attr and macro_attr removes 32 kzalloc_obj()
calls per probe, button_remap_attr_create(), the OOM unwind path, and
both kfree() loops in ally_create_button_attributes() and
ally_remove_button_attributes().

[ ... ]

> +			/*
> +			 * Send mapping to device with the caveat that first
> +			 * generation devices require individual button pair updates.
> +			 */
> +			if (ally_prefs.is_ally_x) {
> +				ret =3D ally_set_button_mapping(hdev, pair);
> +				if (ret < 0) {
> +					*target_map =3D old_code;
> +					hid_err(hdev, "Failed to set button mapping: %d\n", ret);
> +				}
> +			} else {
> +				mode_map =3D &ally_prefs.button_mappings;
> +				for (i =3D 0; i < ARRAY_SIZE(mode_map->button_pairs); i++) {
> +					mode_map->button_pairs[i].pair_index =3D i + 1;
> +					ret =3D ally_set_button_mapping(hdev,
> +								      &mode_map->button_pairs[i]);
> +					if (ret < 0)
> +						break;
> +				}
> +
> +				if (ret < 0) {
> +					*target_map =3D old_code;
> +
> +					/*
> +					 * Pairs are pushed one at a time. This pair
> +					 * already reached the hardware when a later
> +					 * pair is the one that failed: push it again
> +					 * to recover the mapping presented to the user.
> +					 */
> +					if (i > pair_idx - 1)
> +						ally_set_button_mapping(hdev, pair);
> +
> +					hid_err(hdev, "Failed to set button mapping: %d\n", ret);
> +				}
> +			}

[Severity: Medium]
Does the first-generation error path leave the MCU mapping table
incomplete or out of sync with ally_prefs.button_mappings?

On first-generation devices (!ally_prefs.is_ally_x), the forward path
pushes all 9 pairs sequentially, yet on a mid-loop failure the rollback
only re-sends the single modified pair when i > pair_idx - 1 (and skips
recovery altogether when 0 < i <=3D pair_idx - 1).  Re-pushing all 9 pairs
via ally_apply_button_mappings(hdev) would keep the hardware consistent
with the 9-pair update requirement.

The rollback ally_set_button_mapping() call also discards its return
value, so a second transfer failure silently leaves the MCU with the new
mapping while the cache reverts to old_code.  Finally, the comment above
the if/else says first-generation devices require individual pair
updates, which is the opposite of what the two branches do.

[ ... ]

> @@ -2499,11 +3306,11 @@ static void ally_btn_turbo_init_attrs(struct ally=
_btn_sysfs_entry *entry)
> =20
>  static struct ally_btn_sysfs_entry *ally_create_button_attributes(struct=
 hid_device *hdev)
>  {
> +	size_t entries_attr_index;
>  	int i, ret =3D 0;
> =20
>  	scoped_guard(mutex, &ally_prefs.lock)
> -		if (!ally_prefs.turbo_support)
> -			return NULL;
> +		entries_attr_index =3D ally_prefs.turbo_support ? 4 : 0;
> =20
>  	struct ally_btn_sysfs_entry *entries __free(kfree) =3D kzalloc_objs(*en=
tries, ALLY_BTN_MAX);
>  	if (!entries)
> @@ -2512,13 +3319,33 @@ static struct ally_btn_sysfs_entry *ally_create_b=
utton_attributes(struct hid_dev
>  	for (i =3D 0; i < ALLY_BTN_MAX; i++) {
>  		entries[i].btn =3D i;
> =20
> -		if (!ally_btn_param(i)) {
> -			hid_err(hdev, "Invalid button id %d for turbo attributes\n", i);
> -			ret =3D -EINVAL;
> +		if (ally_prefs.turbo_support) {
> +			if (!ally_btn_param(i)) {
> +				hid_err(hdev, "Invalid button id %d for turbo attributes\n", i);
> +				ret =3D -EINVAL;
> +				break;
> +			}
> +
> +			ally_btn_turbo_init_attrs(&entries[i]);
> +		}
> +
> +		entries[i].remap_attr =3D button_remap_attr_create(i, false);
> +		entries[i].macro_attr =3D button_remap_attr_create(i, true);
> +		if (!entries[i].remap_attr || !entries[i].macro_attr) {
> +			ret =3D -ENOMEM;
>  			break;
>  		}
> =20
> -		ally_btn_turbo_init_attrs(&entries[i]);
> +		sysfs_attr_init(&entries[i].attr_remap_available.attr);
> +		entries[i].attr_remap_available.attr.name =3D "remap_available";
> +		entries[i].attr_remap_available.attr.mode =3D 0444;
> +		entries[i].attr_remap_available.show =3D btn_remap_available_show;
> +
> +		entries[i].attrs[entries_attr_index + 0] =3D &entries[i].remap_attr->d=
ev_attr.attr;
> +		entries[i].attrs[entries_attr_index + 1] =3D &entries[i].macro_attr->d=
ev_attr.attr;
> +		entries[i].attrs[entries_attr_index + 2] =3D &entries[i].attr_remap_av=
ailable.attr;
> +		entries[i].attrs[entries_attr_index + 3] =3D NULL;

[Severity: Low]
Can this unlocked read of ally_prefs.turbo_support race with
ally_detect_capabilities() and go out of sync with entries_attr_index?

ally_detect_capabilities() updates ally_prefs.turbo_support under
ally_prefs.lock during probe.  If it changes from true to false between
the scoped_guard() and the loop, entries_attr_index is 4 while
ally_btn_turbo_init_attrs() is skipped, leaving attrs[0..3] NULL so
sysfs_create_group() creates empty button directories (and the opposite
transition overwrites the turbo attributes at attrs[0..3]).  Saving
turbo_support to a local variable inside the scoped_guard(), or testing
entries_attr_index !=3D 0, avoids both the data race and the mismatch.

[ ... ]

> @@ -3049,6 +3885,9 @@ static int hid_asus_ally_init(struct hid_device *hd=
ev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore turbo parameters: %d\n", ret);
>  		}
> +
> +		if (ally_prefs.initialized)
> +			ally_apply_button_mappings(hdev);
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: Low]
Should ally_apply_button_mappings() be skipped when
ally_set_gamepad_mode() fails?

Button mappings are mode-specific, so if ally_set_gamepad_mode() fails
during reset-resume while the cached mode is keyboard mode, calling
ally_apply_button_mappings() unconditionally pushes desktop mappings to a
controller that stayed in its reset default mode.

[Severity: High]
Does calling hid_hw_power(hdev, PM_HINT_FULLON) on the
hid_asus_ally_reset_resume() path self-deadlock runtime PM?

When runtime autosuspend is enabled on the USB device and a runtime
reset-resume runs, udev->dev is already in RPM_RESUMING while intf->dev
is still RPM_SUSPENDED:

rpm_resume(&udev->dev, 0)
  udev->dev.power.runtime_status =3D RPM_RESUMING
  usb_runtime_resume() -> usb_resume_both() -> ...
    hid_asus_ally_reset_resume()
      hid_asus_ally_init()
        ally_apply_button_mappings() -> ... -> asus_kbd_set_report()
          hid_hw_power(hdev, PM_HINT_FULLON)
            usbhid_power() -> usb_autopm_get_interface()
              rpm_resume(&intf->dev, RPM_GET_PUT)
                rpm_resume(&udev->dev, 0)  <-- blocks forever on wait_queue

Because parent udev->dev is RPM_RESUMING rather than RPM_ACTIVE,
rpm_resume(&intf->dev, RPM_GET_PUT) cannot take the no_callbacks fast
path and calls rpm_resume(&udev->dev, 0), which sleeps uninterruptibly on
udev->dev.power.wait_queue and wedges the device until reboot.  The same
hid_hw_power(hdev, PM_HINT_FULLON) call is also reached directly from
hid_asus_ally_reset_resume(), ally_gamepad_check_ready(), and
hid_asus_ally_init() itself; the reset-resume path and its restore
helpers need a no-PM report path that does not call hid_hw_power().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D14
