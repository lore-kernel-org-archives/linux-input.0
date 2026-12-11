Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959102;
	b=xKtq8zRQv2Jou8MLQHoAZ2yGg6sn6wU0b6wwMhGQhNxx42kJnaDjQ3yxTyvw5bA5wnzJ
	 DES761O6z1NQBisnqr84Ymsu7MRIyk4ouNvMPPviDtWCqDuxAZCd3GiAkbfySFz0nvsOX
	 saEy1rNS3PnS81xqGkw00zxk42XuURgOhA3h4Ou8MmJwscfYVSRf4gOz744wNc7hcHLM2
	 9OgiAW71Cpdw92jRo9yHz7xiBY8PqfwSdUBbWWJ5uQUj2oHKyfQqrRL0fOYAlCabSHmSA
	 FxB2qNuOT2yFdakMF/LGVCYs9Isbhd/dXJIJvKSHAHolJYRK6jAD+xIrnj4mEP9aTIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L4aAOOwhP+KMHC8ivtzkZKGwlPviSXZ1NIgTwwbFvII=;
	b=tt6Cr5FoH901QkHKe761rhcB1DX/kS6kCTJvO47noCQ4E3vn0zOq808l5AKif11J8ME7
	 7GdmnMOowXZ7Z69d2AoHwVNXsQQ0pupiv7zrZiZsvp771V1xhJfGnqoB4RV2hO7n9h8BA
	 9ePS73HZAoidyfpdSDXvO6XfKgoOvXIVSrjzEDKtMjAF4HIezwu4gFZycaYy5BPiYqbHD
	 IorZn9I6q/nb66ApUx/7+qSQEJoiLhCAJVV8y8IIJwE3qbRJBUw02PBBIEmEo19pj6A86
	 BtWkvP6GE4hQJ3/5DhV6oaVa2ufkdBAMJfnRlkJpU1v5uBuFiqkaNG3ql2tkv9gMQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMtP717f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03216606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMtP717f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DADB1F0093B;
	Fri, 11 Dec 2026 03:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959101;
	bh=L4aAOOwhP+KMHC8ivtzkZKGwlPviSXZ1NIgTwwbFvII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CMtP717fv9x9ig6CB34wEy1z8PHUVzC7kv4r6Zh07UI22+50xyaZiO4EiLI4ckEDr
	 ALdPRa4H2zQ+q7tFZpQLoagmE6X4A9FvuMaW5GFMU3imhpBkbZ2W3u6368Xd3zkaLP
	 PAj1JFk8BUQUbZPkM/kMHmtYhrTit9SKX9c37w01oEevmtPf19DcQ1DyxM5wKJkcl7
	 bQDHStWxPgZEVL0/GeD9jkqZTefO0jWU4kmLtCEsGdD7NmLyAreixw4/ddrLrpHunx
	 VvADtiKIHzx0vb16f/O1NISsHRw4nDVEuMnoTuUHZSO14n0Hmy7e0vUuQsnPRF06mo
	 vdJc7ysjTICYg==
Message-ID: <sashiko-outbox-262460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/44] HID: pidff: Add effect count helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-20-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-20-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:18:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: pidff: max_effects truncated to u8 before clamping to
  PID_EFFECTS_MAX
- [Low] HID: pidff: pidff_change_effect_cnt() decrements on increment at
  max_effects
- [Low] HID: pidff: unused static effect_count helpers break WERROR
  builds
--

commit 608f587dc519e41a7ae5b0524769ca56d944f75b
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Add effect count helpers

This commit adds helper functions to read, increment, decrement, and reset
pidff->effect_count with debug logging.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 1e27ec0dae533..2dec09df51df7 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -256,6 +256,47 @@ struct pidff_device {
>  /* Check if HID_PIDFF_QUIRK_@quirk is set */
>  #define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
> =20
> +/* Effect helpers */
> +
> +static uint pidff_get_effect_cnt(struct pidff_device *pidff)
> +{
> +	return pidff->effect_count;
> +}
> +
> +static bool pidff_change_effect_cnt(struct pidff_device *pidff, bool inc=
rease)
> +{
> +	if (increase && pidff_get_effect_cnt(pidff) < pidff->max_effects)
> +		pidff->effect_count++;
> +
> +	else if (pidff_get_effect_cnt(pidff))
> +		pidff->effect_count--;
> +
> +	else {
> +		hid_dbg(pidff->hid, "can't adjust effect_count!\n");
> +		return false;
> +	}

[Severity: Low]
Does the else-if branch decrement effect_count when pidff_inc_effect_cnt()
is called at capacity?

Because the else-if omits !increase, an increment request when
effect_count >=3D max_effects (and non-zero) falls into the decrement branc=
h,
corrupts effect_count, and returns true instead of rejecting the overflow.
Should this check !increase && pidff_get_effect_cnt(pidff)?

> +	hid_dbg(pidff->hid, "current effect count: %u/%u\n",
> +		pidff_get_effect_cnt(pidff), pidff->max_effects);
> +	return true;
> +}

[Severity: Medium]
Can pidff->max_effects be truncated to u8 before it is clamped to
PID_EFFECTS_MAX?

In commit "HID: pidff: Keep track of device's max effects",
hid_pidff_init_with_quirks() stores the signed 32-bit HID logical range
directly into u8 pidff->max_effects before clamping:

drivers/hid/usbhid/hid-pidff.c:hid_pidff_init_with_quirks() {
    ...
	pidff->max_effects =3D
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
	    1;

	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);
    ...
}

A descriptor reporting 256 effect slots (for example, an 8-bit 0..255
Effect Block Index range) wraps to 0 before umin(), causing
input_ff_create() to fail probe with -EINVAL.

Ranges of 257..319 truncate to 1..63 instead of clamping to
PID_EFFECTS_MAX, and negative ranges wrap to positive u8 values instead of
being rejected.  Clamping the range in a wider signed type before
assigning pidff->max_effects would avoid this regression.

> +static bool pidff_inc_effect_cnt(struct pidff_device *pidff)
> +{
> +	return pidff_change_effect_cnt(pidff, true);
> +}
> +
> +static bool pidff_dec_effect_cnt(struct pidff_device *pidff)
> +{
> +	return pidff_change_effect_cnt(pidff, false);
> +}
> +
> +static void pidff_reset_effect_cnt(struct pidff_device *pidff)
> +{
> +	pidff->effect_count =3D 0;
> +	hid_dbg(pidff->hid, "effect count reset back to 0\n");
> +}

[Severity: Low]
Will adding these three static helpers without callers break
CONFIG_WERROR=3Dy builds during git bisect?

None of these helpers are called in this commit, triggering
-Wunused-function warnings until later patches in the series wire them up.
Converting the existing effect_count sites here or introducing each helper
with its first caller keeps every commit bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D19
