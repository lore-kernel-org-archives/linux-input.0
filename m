Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304178;
	b=M9HfAqAwBRbyzq31siJJuUSncSRWpLNsXO9OPhc/Vx6ttaNm2tk0t6zTOsG++c6h/eRc
	 zmnA5MIsIxV9yg0dJUb00Ii5l2PXnNsq0aVTVDEAJx6fFpBIwzTPt3pm2vKdjA8CDLm0k
	 S+Nz23OTUUjhOtdIEV28x9IPQvIf0pNSMF7jSumENmcP3RMOqPhdR1PwNuIo596P6RLYC
	 WJiDCBAtfWRk+ZwMNw1GXpGOMEBRn9G7+ahCerSvoeWWZr7ZXmK7F9H9rSdcnZgJxY8FK
	 VK5q6uCJv/FWAQpGu29gQsQyXGYBQU0OKUpmaLdSWZA2rpiVg6kJmRAzot7XKwjHwEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=So5YhPB3PejwjS4tShQ6GrrS/zTM7RwNUqymhYD8ZEM=;
	b=Un9AYfJOilt1IEfk/5nGROEW/HNl0GnnRACc3kz5t13LDGQqhY0LlRBMXN8qAzCgpE9R
	 i1zDnaJhHF1KwETmB/1HfSTutKupnmbBJ9639ifHcYYd1PNYN6RH0NR4WmrMRoH6hZu9o
	 dnDIRczZC7sCwmBiCiXzNFeYEpaaB7XtYH01Ex8LHHinzc/KnR1Acy67GT79K+LA8tdRF
	 +5uZPNw1XO5wcw/1BeCHbo5DZnDsN3ob0Eylh3ADIPdgZCSFWQ5FriK1WeFt6fWu64xRr
	 5Sh2aVmClvAKvBTrln1aeDojGpGIgFCwKwd+Bf7k1lQwuW5Cx09DYpLujk8aScs5CQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0cJzv60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08EC606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0cJzv60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0961F01565;
	Tue, 15 Dec 2026 03:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304178;
	bh=So5YhPB3PejwjS4tShQ6GrrS/zTM7RwNUqymhYD8ZEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C0cJzv60LgjD8kGIpEQBLDl224WQc3gewuqD25HqISplOt3SbYm+/bsxBeCd3h8lJ
	 oISVyl3g74tRJStTx2IZMw4Jornv2mgMu0jNYFpRfSg+cT7hS5lxkZ8PZF7pYAvnzJ
	 mId4HhdBSOGQ+/OyUe8cpN2Lbd3R3CuV+ynoHwmoyLGrEJtdZoXGCvLHzKyXeJ9OD9
	 u9XHCaHXSkxKU1gUoOYV3lhlb1HXtVngShwDVzf5w8XozTiSieLtvEPj4PJQuO59gF
	 L0f28Kn67Q/G02bOP8ylMjNptPGK4IUT031Vex1jPkq08cVJ/L5uQV31KWL+OlmOQ/
	 +uFajV3UhVg4A==
Message-ID: <sashiko-outbox-269904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 14/20] HID: asus: add support for btn remapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-15-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-15-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:09:37 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: asus: incomplete single-pair rollback in
  button_remap_store()
- [Low] HID: asus: undisclosed writable macro sysfs ABI in commit
  message
- [Low] HID: asus: unnecessary heap allocations for remap and macro
  sysfs attrs
- [Low] HID: asus: unlocked read of turbo_support in
  ally_create_button_attributes()
- [Low] HID: asus: apply button mappings after gamepad mode failure in
  ally init
--

commit 639de8e7b20dae3bdf709f2be7651805f28b58fa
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

ally_create_button_attributes() creates a writable macro file alongside
remap and remap_available in each of the 16 button directories.  Unlike
remap, ally_remap_code_valid() accepts any target for macro regardless of
the active gamepad mode, and gamepad_mode_store() resets macro mappings to
NONE and notifies userspace on mode switches.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 5b938536ddf89..757a353677b12 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1103,12 +1108,215 @@ struct ally_turbo_config {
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
Could remap_attr and macro_attr be embedded directly in struct
ally_btn_sysfs_entry instead of being heap-allocated separately?

ally_create_button_attributes() allocates the array of entries with
kzalloc_objs() and then makes 32 additional kzalloc_obj() calls via
button_remap_attr_create(), duplicating btn in button_id even though both
attributes are created unconditionally and freed right before kfree(entries=
).

Embedding them by value like attr_turbo_period, attr_toggle_period, and
attr_remap_available removes button_remap_attr_create(), the extra
allocation-failure rollback, and both kfree() loops.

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
On first-generation devices (!ally_prefs.is_ally_x), can a mid-loop transfer
failure leave the MCU mappings out of sync with ally_prefs.button_mappings?

The forward path pushes all 9 pairs sequentially, but on error it only
re-pushes the single modified pair when i > pair_idx - 1 instead of
re-applying the full 9-pair table (for example via
ally_apply_button_mappings()).

If a transfer fails with 0 < i <=3D pair_idx - 1, pairs 0..i-1 were sent
without completing the sequence and no recovery runs.  The rollback
ally_set_button_mapping() call also discards its return value, so a failed
recovery silently leaves the MCU and software cache out of sync.

Also, the comment above the if (ally_prefs.is_ally_x) check says
first-generation devices require individual pair updates, which is backwards
from the two branches.

[ ... ]

> @@ -2579,11 +3386,11 @@ static void ally_btn_turbo_init_attrs(struct ally=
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
> @@ -2592,13 +3399,33 @@ static struct ally_btn_sysfs_entry *ally_create_b=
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
Can reading ally_prefs.turbo_support without ally_prefs.lock race with
ally_detect_capabilities() and mismatch entries_attr_index?

CPU0                              CPU1
ally_create_button_attributes()
  lock(&ally_prefs.lock)
  entries_attr_index =3D 4
  unlock(&ally_prefs.lock)
                                  ally_detect_capabilities()
                                    lock(&ally_prefs.lock)
                                    ally_prefs.turbo_support =3D false
                                    unlock(&ally_prefs.lock)
  if (ally_prefs.turbo_support)   <-- unlocked read, skips attrs[0..3]
  attrs[4..6] =3D remap/macro/...   <-- attrs[0] is NULL

If turbo_support flips from true to false between the two reads during a
concurrent probe, attrs[0..3] stay NULL and sysfs_create_group() creates
empty button directories.  Capturing turbo_support into a local bool inside
the existing scoped_guard() block avoids both the data race and the mismatc=
h.

[ ... ]

> @@ -3136,6 +3972,9 @@ static int hid_asus_ally_init(struct hid_device *hd=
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
Should ally_apply_button_mappings() be skipped when ally_set_gamepad_mode()
fails earlier in hid_asus_ally_init()?

If CMD_SET_GAMEPAD_MODE fails transiently on reset-resume while the cached
mode is desktop mode, hid_asus_ally_init() only warns and still pushes
desktop-mode mappings to an MCU that never switched modes.  Gating the call
on ally_set_gamepad_mode() succeeding avoids that mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D14
