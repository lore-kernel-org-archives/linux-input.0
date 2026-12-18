Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604244;
	b=o5dD431YydFfjG/I1G/vY9vYC/as7cqIhr/uioyeSg1lZvjPToybN1MiZslmaGJ1oacm
	 r9nQK5rMc8NKNL4W+0pA651lfWj+JnUiOPgRDob+puzixr6mMUrPnVdS+5PjykfsuHMFM
	 5BmyiqFA4szrxzopU2JEsf9+8nB4JI+uWcdkqBHYhUNH5YEnyGX4EfkuMizre714cSkr5
	 5J3UiC2PEy7KLJXok/FJGuBjsd6LeQOZttDCkIeWu4blr/GiEe4xunIlO98ffLvcEEnON
	 X635V78O7JgkX3FRVy8TsCalV81C6cENcdV2uzvXfOXREOLoQZGDTPTreonfULjZ+aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SJmzRSEQg92rmqvQghwS89CNtywHb4mEF8O9liZ6uB8=;
	b=AR8ZcU08ZDSJA54Oeqn/TrWsxkQ9oXKOmspxYznwXuj1mG9vMPFUprOr9+Bd/jQZAlaD
	 SqwPv5xh7sT22hpTTuxYSFvhf3xQ3pTc4aioEugHFjspJcwjgqq1Xf98oi8z3OcCQJGfw
	 a556cNxzOxPeYUe1zasrfVAYuenVzN81t5h1sx3jQEoJYWfojRlGXCKmBEEoyIWL1/2kv
	 /6s2WT5fka/cat5ltUc884XuBN/99/gJnQNbAYKdsHWjQW1XYoIU0RqlnvvhODD1YLCl7
	 h3Wa9xHjMA5x8MEriqgSXWWF3kDUmWDsAro0tUc+cFX5bwAGtDM5pvpZDx7eBYvZo9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjTM8A+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F54606A339
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjTM8A+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1964B1F000E8;
	Fri, 18 Dec 2026 14:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604244;
	bh=SJmzRSEQg92rmqvQghwS89CNtywHb4mEF8O9liZ6uB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DjTM8A+Vy++AFCS3o7Ux6Q3ZnOeZ/EHnndld9c4144yC72kE9rqtxw1XzL0BrJrWo
	 wiWNon3APIp1Rgpywm1ah8W1NlQwMHUoRqp7AgENdHv9Mg0wMUYj02fH1prcykLC9E
	 U7XS6c9pyy0buTF8kZ8xMpyov/3f0Ph0N+vfuBZQN/8JpFCI8z7/X1z7bUD2nkmv5v
	 Qe7JzpOBosbmIdGfPdVUfhWI0xiogPxEN3tC6dxAqNn3uNR2T8SYxa7BUJv967EmVF
	 DmbVMrbO/U5Mu2aZSpjyL3eBKbbXDTwK88WS5olLpq1dT/iRSAN5m0j86frWBKA0c6
	 GEAVwPN7W534g==
Message-ID: <sashiko-outbox-277935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 14/20] HID: asus: add support for btn remapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-15-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-15-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:30:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: asus: incomplete single-pair rollback in
  button_remap_store()
- [Low] HID: asus: undisclosed writable macro sysfs ABI in commit
  message
- [Low] HID: asus: unnecessary heap allocations for remap and macro
  sysfs attrs
- [Low] HID: asus: apply button mappings after gamepad mode failure in
  ally init
--

commit 2f4241a8a909a1b1aad7383a985f873f8b29d8ac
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
Should the commit message also mention the new writable macro sysfs
attribute?

ally_create_button_attributes() creates a 0644 macro file in each of the
16 button directories, ally_remap_code_valid() accepts any code for it
regardless of gamepad_mode, and gamepad_mode_store() resets and notifies
it alongside remap and remap_available.  Although commit "HID: asus:
document ROG Ally sysfs attributes" later documents the macro attribute,
this commit introduces the new userspace ABI without disclosing it.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index d412f067b324d..6d3f0ae179dd9 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1090,12 +1095,215 @@ struct ally_turbo_config {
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
Why are remap_attr and macro_attr heap-allocated separately instead of
being embedded directly in struct ally_btn_sysfs_entry?

Both attributes are always created for every entry and share the exact
lifetime of the entries array, just like attr_turbo_period,
attr_toggle_period, and attr_remap_available.  Embedding them by value
avoids 32 per-probe kzalloc_obj() calls, button_remap_attr_create(), and
the extra kfree() loops in ally_create_button_attributes() and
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
Does this rollback leave the MCU button mapping table incomplete or out
of sync with ally_prefs.button_mappings on first-generation devices?

When a USB transfer fails mid-loop in the !ally_prefs.is_ally_x branch,
the recovery path only re-sends the single modified pair (and skips
recovery entirely when 0 < i <=3D pair_idx - 1), instead of re-pushing all
9 pairs via ally_apply_button_mappings().

In addition, the return value of the rollback ally_set_button_mapping()
call is ignored, so a failed recovery transfer silently leaves the MCU
with the new mapping while the cache reverts to old_code.  The comment
above if (ally_prefs.is_ally_x) also contradicts the branches: Ally X
sends a single pair, whereas first-generation devices send all 9 pairs.

[ ... ]

> @@ -3116,6 +3955,9 @@ static int hid_asus_ally_init(struct hid_device *hd=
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
Can hid_asus_ally_init() push button mappings for the wrong mode if
ally_set_gamepad_mode() fails?

Earlier in hid_asus_ally_init(), a failed ally_set_gamepad_mode() only
logs a warning and does not prevent ally_apply_button_mappings() from
running.  On reset-resume when the cached mode differs from the MCU
default, a transient failure on CMD_SET_GAMEPAD_MODE would push mappings
for a mode the controller failed to enter; gating
ally_apply_button_mappings() on ally_set_gamepad_mode() succeeding avoids
that mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D14
