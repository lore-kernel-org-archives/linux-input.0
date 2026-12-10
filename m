Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927158;
	b=2JFtQUMsA0MuUdWzxXmPD/gTixBbwdndfw1vSKd3EN6uiST/AmPfHvXnhl/CkDWNSL5B
	 pbWzQgSHY0B8q4U1E7x5vAAK+KFYWf63tVR1boNkvIYfs8XUMxyX4o5JLWx0Sc6EgwD9o
	 wh0Zc1noTolaOGh0X4T3uIVz1F36Iur5QAcubTegE55eUSfMkqfKwClFc+gI/txYFtQ3L
	 mepNFNNRfnLahOCK4Crc6h+JGkJWSRoXYZHflclRIjZ76htBWJPjn/Odi9VIhpU9JVTLo
	 aUe+ITg2Dfzk8O5HPdzbNF2A3oUC0FE6z+XZFPfsrIqBt9ZbvW1B2Qwkc+VtmL/5YAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9lGKnj2Okgyr1pzfOI8BaXlxgECHEnFNjpTdDlH1BrE=;
	b=qy0ixEJ6YJQyWSQM7FwsaNIjh+ylH1lDcVsMi2OFYTAs92smp7gvcoO7pKLWg6EI8aHT
	 8owOvweAA8q8bKzPmi/jPJ3ifihcyOktzSXNq5wDzeg/dmHM195sXiZ+QWQ+Pl1N/PriQ
	 KIIv4TNiI/nkMzWbZz70iq9N+3dRMVwmQYE4+wNxiK7U4r7YEh45sQgfzM7hnWWwhrH00
	 2jO6wJ4b0241sSegpmtpUJ2n8svZZvK0hD9yBbEVVLF6L3LZqhl+Lj/7cvoRzjxEQqRvw
	 rnespISdeLLvjl4TsCAtgqYZS+JxCZnoE8mnIg6VbGvshJZYgEwb/P53x3H3VEomjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzO90aWh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3E0606A330
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzO90aWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62571F00936;
	Thu, 10 Dec 2026 18:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927157;
	bh=9lGKnj2Okgyr1pzfOI8BaXlxgECHEnFNjpTdDlH1BrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kzO90aWhrrnw5RCbalv4Br/NjDAv7zKi3UAaVZND9YOlvb1F2RO1BlXIBaPpBIg4T
	 k+HjMBv9pFpn1CLlsIVf2bV+dNXpRVqcp1BM2cgCdJlSr/hJ6MSGV1sNJLN4ZhTPYX
	 NpaUd4AjyO+Sqiyg92alAeeC4Z6srQxShGQ8xdSAvXnwcUEwNbOez/CdPpVm+gkSjF
	 phpIavWCaqb/XAAdkU1RRxA1Bsam6pU9oj3tKdIqoJT85a8loMQSQnlizpnmifZAQZ
	 WtdnfktPj1jIXfTr9sd18yc++ACZ4qMuMeao3WDzdJBSwFywUWlwU4ws1a9B7lsRcF
	 u5zqNZlI5pI9w==
Message-ID: <sashiko-outbox-261843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 13/19] HID: asus: add support for btn remapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-14-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-14-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:25:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] HID: asus: ally_prefs.lock held across hid_hw_power() deadlocks
  reset_resume
- [Medium] HID: asus: incomplete single-pair rollback in
  button_remap_store()
- [Low] HID: asus: unlocked read of turbo_support in
  ally_create_button_attributes()
- [Low] HID: asus: mixed cleanup helpers and goto in
  button_remap_store()
- [Low] HID: asus: heap-allocate button remap attributes instead of
  embedding
--

commit b719312128bcd3daa2d571b355b610648f728ed3
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for btn remapping

This commit adds per-button remap, macro, and remap_available sysfs
attributes for ROG Ally handhelds, updates the cached button mappings on
gamepad mode switches, and restores them on device initialization.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 2dbd25539e7ae..48dc33b0c0158 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -962,12 +967,215 @@ struct ally_turbo_config {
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
ally_btn_sysfs_entry instead of being separately heap-allocated?

Both attributes are created unconditionally for every entry, share the exact
same lifetime as the entries array, and sit right next to three embedded
struct device_attribute fields.  Embedding them eliminates 32 kzalloc_obj()
allocations per probe, the extra OOM unwind path, and the per-entry kfree()
loops in ally_create_button_attributes() and ally_remove_button_attributes(=
).

[ ... ]

> +static ssize_t button_remap_store(struct device *dev,
> +				  struct device_attribute *attr,
> +				  const char *buf, size_t count)
> +{

[ ... ]

> +	guard(mutex)(&ally_prefs.lock);

[Severity: High]
Can holding ally_prefs.lock across ally_set_button_mapping() deadlock with
USB runtime resume?

When USB autosuspend is enabled on the ROG Ally device,
ally_set_button_mapping() reaches asus_kbd_set_report() ->
hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface() ->
rpm_resume(&udev->dev, 0) while ally_prefs.lock is held.  In the opposite
direction, a runtime reset-resume enters hid_asus_ally_reset_resume() and
hid_asus_ally_init() while udev->dev is in RPM_RESUMING, and both acquire
ally_prefs.lock:

CPU0                              CPU1
----                              ----
lock(&ally_prefs.lock)
                                  udev->dev enters RPM_RESUMING
rpm_resume(&udev->dev, 0)
  wait on udev->dev.power.wait_queue
                                  lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: button_remap_store() -> ally_set_button_mapping() ->
      asus_kbd_set_report() -> hid_hw_power() -> rpm_resume()
CPU1: usb_runtime_resume() -> hid_reset_resume() -> asus_reset_resume() ->
      hid_asus_ally_reset_resume() / hid_asus_ally_init()

This also deadlocks on a single thread if button_remap_store() synchronously
drives usb_runtime_resume() -> hid_reset_resume(), re-entering
ally_prefs.lock (and nested hid_hw_power() calls during reset-resume also
wait on udev->dev.power.wait_queue).  The same lock order appears in
gamepad_mode_store() across ally_set_gamepad_mode().

Acquiring hid_hw_power(hdev, PM_HINT_FULLON) before locking ally_prefs.lock
in sysfs store handlers, and sending raw feature reports without
hid_hw_power() on the reset-resume path, avoids both deadlocks.

[ ... ]

> +	/*
> +	 * Send mapping to device with the caveat that first
> +	 * generation devices require individual button pair updates.
> +	 */
> +	if (ally_prefs.is_ally_x) {
> +		ret =3D ally_set_button_mapping(hdev, pair);
> +		if (ret < 0)
> +			goto err_restore;
> +	} else {
> +		mode_map =3D &ally_prefs.button_mappings;
> +		for (i =3D 0; i < ARRAY_SIZE(mode_map->button_pairs); i++) {
> +			mode_map->button_pairs[i].pair_index =3D i + 1;
> +			ret =3D ally_set_button_mapping(hdev,
> +						      &mode_map->button_pairs[i]);
> +			if (ret < 0) {
> +				/*
> +				 * Pairs are pushed one at a time. This pair
> +				 * already reached the hardware when a later
> +				 * pair is the one that failed.
> +				 */
> +				if (i > pair_idx - 1)
> +					goto err_restore_hw;
> +				goto err_restore;
> +			}
> +		}
> +	}
> +	sysfs_notify(&dev->kobj, ally_button_names[btn_attr->button_id],
> +		     btn_attr->is_macro ? "macro" : "remap");
> +	return count;
> +
> +err_restore_hw:
> +	*target_map =3D old_code;
> +
> +	/* Try to recover the mapping presented to the user. */
> +	ally_set_button_mapping(hdev, pair);
> +	goto err_out;

[Severity: Medium]
Does err_restore_hw leave first-generation ROG Ally hardware inconsistent
with the rolled-back mapping cache?

err_restore_hw is only reachable from the !ally_prefs.is_ally_x branch,
which pushes all 9 button pairs, yet err_restore_hw sends only the single
modified pair via ally_set_button_mapping(hdev, pair) instead of re-sending
all 9 pairs (for example via ally_apply_button_mappings(hdev)).

The comment above the if/else also contradicts the code: it says
first-generation devices require individual button pair updates, while the
is_ally_x branch sends a single pair and the else branch sends all 9.

> +
> +err_restore:
> +	*target_map =3D old_code;
> +
> +err_out:
> +	hid_err(hdev, "Failed to set button mapping: %d\n", ret);
> +	return ret;
> +}

[Severity: Low]
button_remap_store() mixes scope-based guard(mutex)(&ally_prefs.lock) with
goto error labels (err_restore_hw, err_restore, and err_out), and keeps
ally_prefs.lock held across sysfs_notify() and hid_err() unlike the sibling
store callbacks in this driver.  Wrapping the locked update and rollback in
scoped_guard(mutex, &ally_prefs.lock) avoids mixing guard() with goto and
releases the lock before sysfs_notify() and hid_err().

ally_create_button_attributes() also mixes __free(kfree) on entries with
goto ally_btn_err_cleanup, which this patch extends with per-entry kfree()
loops.

[ ... ]

> @@ -2441,11 +3241,11 @@ static void ally_btn_turbo_init_attrs(struct ally=
_btn_sysfs_entry *entry)
> =20
>  static struct ally_btn_sysfs_entry *ally_create_button_attributes(struct=
 hid_device *hdev)
>  {
> +	size_t entries_attr_index;
>  	int i, ret;
> =20
>  	scoped_guard(mutex, &ally_prefs.lock)
> -		if (!ally_prefs.turbo_support)
> -			return NULL;
> +		entries_attr_index =3D ally_prefs.turbo_support ? 4 : 0;
> =20
>  	struct ally_btn_sysfs_entry *entries __free(kfree) =3D kzalloc_objs(*en=
tries, ALLY_BTN_MAX);
>  	if (!entries)
> @@ -2454,13 +3254,33 @@ static struct ally_btn_sysfs_entry *ally_create_b=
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
> +				goto ally_btn_err_cleanup;
> +			}
> +
> +			ally_btn_turbo_init_attrs(&entries[i]);
> +		}
> +
> +		entries[i].remap_attr =3D button_remap_attr_create(i, false);
> +		entries[i].macro_attr =3D button_remap_attr_create(i, true);
> +		if (!entries[i].remap_attr || !entries[i].macro_attr) {
> +			ret =3D -ENOMEM;
>  			goto ally_btn_err_cleanup;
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
Can this unlocked read of ally_prefs.turbo_support race with a concurrent
probe and corrupt entries[i].attrs?

ally_detect_capabilities() writes ally_prefs.turbo_support under
ally_prefs.lock.  Here, entries_attr_index is computed under the lock, then
ally_prefs.turbo_support is re-read unlocked inside the loop.  If
turbo_support flips from true to false between the two reads,
entries_attr_index is 4 while attrs[0..3] remain NULL, causing
sysfs_create_group() to stop at index 0 and expose empty button directories.
Capturing turbo_support into a local bool inside the scoped_guard (or
testing entries_attr_index !=3D 0) avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D13
