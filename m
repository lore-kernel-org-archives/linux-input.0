Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900086;
	b=RyJ1I/jWd0ZWwnkqDwrIY+Lt5g25kyzjJWVGD6VT2HjyPLBsi4MPVfpXE6cOOZZSn+u5
	 EqU87I8ZkxXidQc9hg/0s4JlDWw+dxYf4GXq6rdUVYHmp/IIxtQ5CTCEcvaEpTlqb+WCA
	 ubqgaO5GKFDstKoc90hk3v84gO6wiOlwOup1J/AAd2rCJ83GSuRi1ZftxxqXbu6JNet2X
	 ZRozF2hyrziaetNTFrTAdj/k7Cu/0cZ67i2ELSOQJWXgjlVOOoa0ZKGEDx8DmuIDJhn/U
	 Weg1iakXomNlWRgBG8FWovuQGEa1ktKFf//GhFaMPdKZvoeSR7BUWt3TDQ4EN6lGpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J+VMJhv71VdluOQXrq3obZpdJCsy5M4cH1mlQVv7pSk=;
	b=Wvx79CCjHPNqW8uA+W1glZSk1fCw3c5PkH3zQS6LqNTFQ6mX9qtuTfiAUx57i/ZyZFIK
	 rVf8PrOvOuEQPSPPwI+mgYjndByDVpD1GDbaJvbJTJZhY8f7Y3Zv1rwspSQKcrClJBSDO
	 szvo+/aOWZjhMABjIXC//kV8lkKtPwTB5mbOCSX6VS7UaXlUjKz6Je5oHgxt0EQzOTKYJ
	 NJWrDMVU9iYyd+rGW4Fzr4Yoiq1gMx2EabfD1CkWA/pScWB1HsbfbzPVWwFId+1yD9wnX
	 9rWMMOlDChpx23cyk+YUEPKv1C/iTlLuIAdkwKKAgvcJFhZwH9l4GOlyTI4q5PFQxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3dDRMbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443E1606A31A;
	Thu, 10 Dec 2026 10:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3dDRMbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06141F0092B;
	Thu, 10 Dec 2026 10:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900086;
	bh=J+VMJhv71VdluOQXrq3obZpdJCsy5M4cH1mlQVv7pSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g3dDRMbBx8muHEB/y96Bjuh+7FDi2ah84F+oHRRl+5uUzamcZ+da9TDCHiKIupbIz
	 EdF/YpZbIJA+pzz7AhNQ0/TWi4w5bk+qINUeK1/hpDKmLdvTNSm6LpXlRRxB9FrvyF
	 9uSCdWSAcPh+Fs/w+Ip0j1vLhB/dc2QgblcFWXm/9EzE3k9RGG53ZhcB/NMuoFTIoK
	 V9ZSCMcQEAyTlmgzVKmOR/Ykk3coCTmVNrLyfpoXwhEIyVq/lw1DryGCgQPpmwTeuA
	 bfv4dKD2rs980jCFAvzGoXO+o3s1/5tvLKrqU4XZ40S63S7k3rXCShpc8mnSLJZAL5
	 q+zOxJEoKLp6w==
Message-ID: <sashiko-outbox-260850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] leds: multicolor: Update brightness when reading
 multi_intensity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-input@vger.kernel.org, linux-leds@vger.kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261210-leds-unregister-v2-6-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
 <20261210-leds-unregister-v2-6-aambrozewicz@nvidia.com>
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
Date: Thu, 10 Dec 2026 10:54:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] leds: multicolor: multi_intensity_show() races with
  set_brightness_work
--

commit 8f13da3d27c9b7cdf7b72b84a59c6feefda8db32
Author: Rong Zhang <i@rong.moe>

leds: multicolor: Update brightness when reading multi_intensity

This commit acquires led_cdev->led_access and calls
led_update_brightness() in multi_intensity_show() before formatting
subled_info[].intensity.

> diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class=
-multicolor.c
> index 040197d264014..1010b2e58bab5 100644
> --- a/drivers/leds/led-class-multicolor.c
> +++ b/drivers/leds/led-class-multicolor.c
> @@ -115,6 +115,10 @@ static ssize_t multi_intensity_show(struct device *d=
ev,
>  	int len =3D 0;
>  	int i;
> =20
> +	guard(mutex)(&led_cdev->led_access);
> +
> +	led_update_brightness(led_cdev);
> +
>  	for (i =3D 0; i < mcled_cdev->num_colors; i++)
>  		len +=3D sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].int=
ensity);
> =20

[Severity: Medium]
Can calling led_update_brightness() in multi_intensity_show() race with
pending set_brightness_work and silently lose userspace updates?

For drivers using brightness_set_blocking(), multi_intensity_store()
writes subled_info[].intensity in place, queues set_brightness_work,
and releases led_access before the work runs.  If brightness_get()
reads hardware and updates subled_info[].intensity:

CPU0                    CPU1                    kworker
multi_intensity_store()
  lock(led_access)
  subled_info =3D new
  led_set_brightness()
    queue_work(...)
  unlock(led_access)
                        multi_intensity_show()
                          lock(led_access)
                          led_update_brightness()
                            brightness_get()
                              subled_info =3D old  <-- clobbers new value
                          unlock(led_access)
                                                set_brightness_delayed()
                                                  brightness_set_blocking()
                                                    reads old subled_info
                                                    <-- update lost

__led_trigger_set() calls cancel_work_sync() on set_brightness_work
under led_access, so brightness_set_blocking() cannot take led_access
to serialize with brightness_get(), leaving a data race on
subled_info[].intensity (led_mc_set_brightness() also skips led_access).

A hardware-querying brightness_get() also clobbers staged intensities
written while LED_BLINK_SW is set, since multi_intensity_store() skips
led_set_brightness() in that state.

This also regresses existing drivers with brightness_set_blocking() and
brightness_get() (uniwill-acpi.c, hid-lg-g15.c): reading multi_intensity
while set_brightness_work is pending overwrites led_cdev->brightness
with the stale value, which a later multi_intensity_store() then applies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-leds-unreg=
ister-v2-0-aambrozewicz@nvidia.com?part=3D6
