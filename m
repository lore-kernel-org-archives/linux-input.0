Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603876;
	b=UwN2nmoB1vzjosgveTHZ9CLbcQokunDczZ4EmE18PtntYTSuM5ugz3f8MhmTyjZeWjtY
	 J94pZyiSahuRPWZ/1FC1C/XXnJCLiO/a5qsbsG1SN84XumvWSf5NigGr7nqvC3j20Y1L4
	 osvqilr8NUwJj0CHWzhdRarV9v7nGfNMhIb9jyFutdPygV7G3U0vslwFJwP+5ZOxnqoZH
	 E9BuMaInY8nyLyi6VRz9OHkQYIvdlGdMELTUM1946wV+v3Fwr8xHJIrrHl+f0+tYuiCG6
	 WIVDioREWDhXeR4GDfRxRax6SKvb/kWdTZ00A0PcYNaxJaIXFGPSp+rQe1cUo20sOOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w5T0mLna4H4BdnwPkVH4RodEi52e68S/7QDNQZzFzuM=;
	b=MbJ+Z8D/hVIVHNkwmb5MUsqMMU386l7kWlWSaXyZwyDcnBG5JbTdZRwI0fWamt9jbnUp
	 wEUKrE2bCQvSQjAx5z+oKrDgb8VIhs6JMOLdAsMXZwi4z+7Xl2UU5zbYD+Z4PzIjwpbSo
	 49mAD5hg04RxFyxuHJmqYiL75gWBRWVo2BDqmrPbdhB9VUFBIQdZEV4vfVIVwwFa52z8d
	 elUSTw4P3D44mqlg/wmX3EAbYpYNRklKyBA9EcHRwbZZfKcKDeli3nuezoi6xVhX2eIyL
	 FIdTuSzgp+wbthDH3nbp0xEsLhKLF+nDUbHypL30Gj5x49OGPcyXUKs0zBEvmk7vjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHLmTfyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E400606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHLmTfyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F26E1F000DB;
	Fri, 18 Dec 2026 14:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603876;
	bh=w5T0mLna4H4BdnwPkVH4RodEi52e68S/7QDNQZzFzuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PHLmTfyAynjxd4i+VvVXjYw5JIdx+PSyu1TO+7C+dmPajBv3x349B6Jifb/6kD4pQ
	 F6WDfnUwCRV9QIrLN49WV4FaP7kC2M9rztvDqLQgEVEc/TyAbCfVkdFA6brgWendmO
	 fH2f96BWmx8iaSDVqJ9B7eGQIe/0ydWQb12RiDujClZSQFycCEOo6Ll2eGJXJrwiB/
	 hc0zsTsgiFW3uCZt9p1ldYnZ1/6MmPKJstB0p6mUoQipvLLRWCxMWnjBieaOFMAIxU
	 g2PymiudiCb7YqM8FOboEmgguTyCkXpe8I82Rq+EUu5xVb6vEx/qTaU2ioFF9j/4R2
	 KJrGi/+eGoP6A==
Message-ID: <sashiko-outbox-277912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 06/20] HID: asus: add vibration strength
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-7-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-7-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:24:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: asus: hid_hw_power() in ally_resume_work_fn() races
  usb_resume()
--

commit a417c5d2c4891ac1e822d76e2163b7ec732184b7
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add vibration strength configuration

This commit adds sysfs attributes under left_vibration and right_vibration
to configure the ROG Ally motor vibration intensity, and restores the saved
values in hid_asus_ally_init() after a device reset.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 01d15dccbb13e..89de210481c2c 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1448,6 +1614,18 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to apply Xbox controller mode: %d\n", ret);
>  		}
> +
> +		/*
> +		 * The MCU does not keep the vibration intensity across a reset:
> +		 * send the recorded values again.
> +		 */
> +		if (ally_prefs.initialized) {
> +			ret =3D ally_set_vibration_intensity(hdev,
> +							   ally_prefs.vibration_intensity_left,
> +							   ally_prefs.vibration_intensity_right);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore vibration intensity: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can restoring the vibration intensity from hid_asus_ally_init() race with
usb_resume()?

During reset-resume of an autosuspended ROG Ally, asus_reset_resume()
queues intf->resume_work with zero delay on system_wq while
usb_resume_both() is still running.  Both hid_asus_ally_init() and
ally_set_vibration_intensity() call hid_hw_power(hdev, PM_HINT_FULLON).

CPU0 (dpm_resume)                kworker (system_wq)
usb_resume() [locks udev]
  usb_resume_both()
    asus_reset_resume()
      schedule_delayed_work()
                                 ally_resume_work_fn()
                                   hid_asus_ally_init()
                                     hid_hw_power(PM_HINT_FULLON)
                                       usb_autopm_get_interface()
                                         usb_runtime_resume()
                                           usb_resume_both()
                                             usb_reset_and_verify_device()
                                             <-- unlocked concurrent reset
  pm_runtime_set_active()

Throughout usb_resume_both(), udev->dev stays RPM_SUSPENDED and
udev->reset_resume stays set.  When direct_complete is false (for example
on hibernation restore), runtime PM is already enabled, so
usb_autopm_get_interface() runs an unlocked concurrent USB port reset.

When direct_complete is true (the default on S3/s2idle), runtime PM on
the interface is still disabled until device_resume() finishes, so
hid_hw_power() returns -EACCES and ally_resume_work_fn() silently drops
the vibration intensity restore.

Restoring the stored configuration synchronously in
hid_asus_ally_reset_resume() through a report helper that skips
hid_hw_power() avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D6
