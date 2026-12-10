Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926750;
	b=t7RTCyOkaFNOWsLXe+pGZBRNARmsj3dm2tam0+4xWQswzK4yZHazzr66BYvB8qoKkjzX
	 AegsE+lD9LiDRd93jPC1P8PAi+criTVTrXTMCVBUylbW+WH8/vkw5ClxHxit9rD/9FAJV
	 ZgHavorBi1Ill4lWYFSqmyR3xavCs1uey5utBja9r4WfRng0NTA+skoKgbZ4fVU0Pn7dM
	 yHnntn/KCHnJEaqPHyBEi51sP1y6aL4sCQnXFjywliHr/HsSEycaiQNRvW06zWUP3iHCi
	 DMYoajT+89xqskNR/5wNe69Stq6EiDuF8fqxnKWH109QJIccu1Mt/Q9s8Gjid2aSPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LJZ9HXbVMY3mwdsBNrmGXb/aMNK9/AFnqLyjfdqxfnI=;
	b=j+7RJ13F1MGOMcBVHTmcfJaqnDfxEhmXvikGoTIwZS+d5809aGHm/es7DI2Nq1b8V8EO
	 YsJdduQuRwZ7bzCEstSCE8a13E5aQ3leY3TZ2OWPfq939/rAslkFINsYw583XV0b98OQV
	 pBtwhCk5+kAIdvSb8rfjBBWQ+n+W0YdxngnZB89zLH3xPNGaLKI1H8xTRsKPiyDL8innP
	 rnMRXUYlVbdW2N7sacxBO0dDnIPX1wDPn43n3EDZIyfWJRivfhaz4O+DJNLOuNDSbCtW9
	 5gPzAUjAAkwL+UkrPbKnFXh+tM0nYbLnqikMPqWqzkyhtqxJlcsh9PUlITeBxNfmegw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h063dYem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D037606A680
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h063dYem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E102E1F0092B;
	Thu, 10 Dec 2026 18:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926750;
	bh=LJZ9HXbVMY3mwdsBNrmGXb/aMNK9/AFnqLyjfdqxfnI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h063dYem7/TBklDL7aR6AUXSrQFrF9N+d3wLkJDWI6BqXAG3p3STdPV/+vCNYtXUQ
	 2nzFlWZcsqT/o8mIPQ2ehAw9Rw1E5CU/UKZl4OSqRiyPvTi/xGrQl5Kl5DzMGtWihx
	 TDAzWNDinvcWyb6gvrWzmNn7H6JEwBvDceXsSW+8Xin0wHbz69tCF37Yt27DHB9PDS
	 wkdNDvmtx6TF/kNbDrS+PVaFh8wruwF7gDe9DMwPx3JsCPTPUKDzFBP5SPbNQZyl47
	 aUEn8OyeIQ78yLhZUjagawp6YtBUKo0WNPabSsUKrjFdpVWdlL4pDuGrD34yZRZMUh
	 ZxGn5Ymoqe8mA==
Message-ID: <sashiko-outbox-261827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 12/19] HID: asus: add support for turbo buttons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-13-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-13-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:19:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: asus: lock-ordering inversion in ally_btn_period_store()
  vs runtime PM
- [Low] HID: asus: mix of cleanup helpers and goto in
  ally_create_button_attributes()
--

commit 358114b675aa21388ac8f0cf3b9201a94c2e7603
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for turbo buttons

This commit adds per-button turbo and toggle period configuration for ROG
Ally devices by exposing per-button sysfs attribute groups and restoring
the saved turbo parameters during device initialization.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 8a5bf80e920f4..2dbd25539e7ae 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -2165,8 +2244,261 @@ static const struct attribute_group ally_attr_gro=
ups[] =3D {

[ ... ]

> +static ssize_t ally_btn_period_store(struct device *dev,
> +				     struct ally_btn_sysfs_entry *entry,
> +				     const char *buf, size_t count,
> +				     enum ally_btn_period which, u8 max,
> +				     const char *name)
> +{
> +	struct hid_device *hdev =3D to_hid_device(dev);
> +	struct ally_btn_turbo_params *params;
> +	u8 old_value, value, *field;
> +	int ret;
> +
> +	ret =3D kstrtou8(buf, 10, &value);
> +	if (ret)
> +		return ret;
> +	if (value > max)
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		if (!ally_prefs.turbo_support)
> +			return -EOPNOTSUPP;
> +
> +		params =3D ally_btn_param(entry->btn);
> +		if (!params)
> +			return -ENODEV;
> +
> +		field =3D ally_btn_period_field(params, which);
> +		old_value =3D *field;
> +		*field =3D value;
> +
> +		ret =3D ally_set_turbo_params(hdev);
> +		if (ret) {
> +			*field =3D old_value;
> +			return ret;
> +		}
> +	}
> +
> +	sysfs_notify(&dev->kobj, entry->group.name, name);
> +
> +	return count;
> +}

[Severity: High]
Can calling ally_set_turbo_params() while holding ally_prefs.lock deadlock
with USB runtime resume?

ally_set_turbo_params() sends a feature report via asus_kbd_set_report(),
which calls hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface()
-> rpm_resume(&udev->dev, 0).  When USB autosuspend is enabled and the
device resumes with udev->reset_resume set (for example via
USB_QUIRK_RESET_RESUME or hub persist recovery), usb_runtime_resume() calls
hid_asus_ally_reset_resume() and hid_asus_ally_init(), both of which acquire
ally_prefs.lock:

ally_btn_period_store()
  mutex_lock(&ally_prefs.lock)
  ally_set_turbo_params()
    ... -> asus_kbd_set_report()
      hid_hw_power(hdev, PM_HINT_FULLON)
        ... -> rpm_resume(&udev->dev, 0)  /* RPM_RESUMING */
          usb_runtime_resume()
            ... -> asus_reset_resume()
              hid_asus_ally_reset_resume()
                mutex_lock(&ally_prefs.lock)  <-- self-deadlock

A concurrent runtime reset-resume on another CPU hits the corresponding
ABBA deadlock, with ally_btn_period_store() waiting in TASK_UNINTERRUPTIBLE
on udev->dev.power.wait_queue while hid_asus_ally_reset_resume() waits on
ally_prefs.lock.  Either case permanently wedges ally_prefs.lock and leaves
the USB device stuck in RPM_RESUMING, hanging subsequent Ally sysfs
accesses, USB teardown, and system suspend.

Waking the device with hid_hw_power(hdev, PM_HINT_FULLON) before taking
ally_prefs.lock would avoid inverting the lock order.

[ ... ]

> +static struct ally_btn_sysfs_entry *ally_create_button_attributes(struct=
 hid_device *hdev)
> +{
> +	int i, ret;
> +
> +	scoped_guard(mutex, &ally_prefs.lock)
> +		if (!ally_prefs.turbo_support)
> +			return NULL;
> +
> +	struct ally_btn_sysfs_entry *entries __free(kfree) =3D kzalloc_objs(*en=
tries, ALLY_BTN_MAX);
> +	if (!entries)
> +		return ERR_PTR(-ENOMEM);
> +
> +	for (i =3D 0; i < ALLY_BTN_MAX; i++) {
> +		entries[i].btn =3D i;
> +
> +		if (!ally_btn_param(i)) {
> +			hid_err(hdev, "Invalid button id %d for turbo attributes\n", i);
> +			ret =3D -EINVAL;
> +			goto ally_btn_err_cleanup;
> +		}
> +
> +		ally_btn_turbo_init_attrs(&entries[i]);
> +		entries[i].group.name =3D ally_button_names[i];
> +		entries[i].group.attrs =3D entries[i].attrs;
> +
> +		ret =3D sysfs_create_group(&hdev->dev.kobj, &entries[i].group);
> +		if (ret < 0) {
> +			hid_err(hdev, "Failed to create sysfs group for %s: %d\n",
> +				ally_button_names[i], ret);
> +			goto ally_btn_err_cleanup;
> +		}
> +	}
> +
> +	return no_free_ptr(entries);
> +
> +ally_btn_err_cleanup:
> +	while (i--)
> +		sysfs_remove_group(&hdev->dev.kobj, &entries[i].group);
> +
> +	return ERR_PTR(ret);
> +}

[Severity: Low]
This isn't a runtime bug, but ally_create_button_attributes() mixes
scope-based cleanup helpers (scoped_guard() and __free(kfree)) with
goto-based error unwinding, contrary to kernel cleanup API conventions.
ally_prefs_setup() similarly adds a goto err_cal_groups jump alongside
scoped_guard(mutex, &ally_prefs.lock).  Freeing entries explicitly under
ally_btn_err_cleanup (or unwinding without goto) would keep the error
handling uniform.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D12
