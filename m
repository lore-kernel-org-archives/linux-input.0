Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926800;
	b=dUkAxsTIe+ef4UKAgRn3WxM3XRdpweDPii2yEES4sRGPvRDjiQ2jgniokxEtfij7RIE/
	 6lAWprjxuS5QUde+/Ji1Bh1TbpGssOL7omVLYLcZS0KjM8pGeOBrkpbMv3KrNfxE5nQ71
	 l3S6qpmQpDRlNgdoV3wvkHggzBLnczL+Yby0G3XNGhytEq60SSMeFZTii+FhEhe+EC55j
	 ptKSILRwFa2kDTeBBbZ3/xfSQaTkPqmBTloqqj6hyvNFY3F7ob648cxfASNSzcwcScAAY
	 Dhje+lBfiNpR0pgzqXXhDf/jNItj7Ua0xqwx4Tppe3092ED408h3+kQbPLiNErbsq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lN27QtC3J87wQ8x3LZbKg54l+huSCuKLm50hb7jyhE8=;
	b=gDUOX7nBW0BWP1+g8w7ryjm0/pVdpWNeajzB1JAlS/ykOIKXxliJjZyl7Ocu0CqIKamJ
	 7zv3hr4DnyM4tBtt3C9IVj0+QvVLfuxaWnPEqvNBEZa5KW8BJ4dpGanjjiqWOaEYICuA1
	 IoyKzPQ0t2/aQI6IV2AMPpk3ZieNgWf+meBmpV7PWE2pu03TEdlVoRC/wolL+QhN0qtMR
	 xs5K5frkypkLozFUDCoPXbPWaosiaJAcV13XN8mliMm0ptolas2PE31H3rwzokm8YuwQf
	 +InRGWB8Kx0RDn03WZa43o3a+4rHADkgVjs42Jn6XcwH8yyyeuN7zt7eiFcVEvlJIqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV9SwTBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2700606A33F
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV9SwTBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9611F00936;
	Thu, 10 Dec 2026 18:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926799;
	bh=lN27QtC3J87wQ8x3LZbKg54l+huSCuKLm50hb7jyhE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oV9SwTBtDOomQt50h7LmNeu9om67oxGIy9FtOdU1jYoQWtF7f9bgSJR7Zsy5uMax2
	 iXQr9D1bNQhOjkFBnaQSRcGdWRMqczmepwY7z9N9Lpt+BE0v5BcUjiglAWPscCW1lu
	 dV9VOfjgfCQQreohcU5yeQFMgMKqvHR4CKZjkxvlXb2sv5REz3Cmg2DJfPk0CAQvLe
	 FIM8atiPLhp4YXzI2M4aZzYYn/d1dgBA46NPYyAE2KDPKaIY5W6MWwcmdFd071BQJg
	 RSQvJLm5ajM3/fzx3nMdbcQXLVpeUhgMOaCdTor4V7qJKHv3a0GeIgDS9qMGgP4wzd
	 mLvsCQtz0YK4Q==
Message-ID: <sashiko-outbox-261829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 09/19] HID: asus: add support for response curve
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-10-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-10-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:19:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: asus: lock inversion between ally_prefs.lock and USB
  runtime resume
- [Low] HID: asus: ally_parse_u8_token() lacks delimiter check after
  digits
--

commit 58a9c30f7bb27ee9a815a0fb020a947bc315e351
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for response curve

This commit exposes sysfs attributes under the left and right joystick axis
groups to read and configure the four-point joystick response curve on ROG
Ally devices, and restores the cached curves during Ally initialization.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 0cdd3b3886a91..07b3fb6f7bc47 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1501,6 +1517,234 @@ static struct device_attribute dev_attr_right_joy=
stick_anti_deadzone =3D

[ ... ]

> +static int ally_parse_u8_token(const char *buf, size_t count, size_t *po=
s, u8 *val)
> +{
> +	char token[16];
> +	size_t n =3D 0;
> +
> +	while (*pos < count && isspace((unsigned char)buf[*pos]))
> +		(*pos)++;
> +
> +	if (*pos < count && buf[*pos] =3D=3D '+')
> +		token[n++] =3D buf[(*pos)++];
> +
> +	if (*pos >=3D count || !isdigit((unsigned char)buf[*pos]))
> +		return -EINVAL;
> +
> +	while (*pos < count && isdigit((unsigned char)buf[*pos])) {
> +		if (n >=3D sizeof(token) - 1)
> +			return -EINVAL;
> +		token[n++] =3D buf[(*pos)++];
> +	}
> +
> +	token[n] =3D '\0';
> +
> +	return kstrtou8(token, 10, val) ? -EINVAL : 0;
> +}

[Severity: Low]
Should ally_parse_u8_token() verify that the token ends at whitespace or
the end of the buffer?

Because the next iteration accepts a leading '+', plus-glued inputs such
as "0+0+33+33+66+66+100+100" split into separate entries and get written
to the controller instead of returning -EINVAL.  Checking for
*pos < count && !isspace((unsigned char)buf[*pos]) after the digit loop
would reject them.

> +
> +static ssize_t response_curve_store(struct device *dev,
> +					enum ally_joystick_side side,
> +					const char *group, const char *buf,
> +					size_t count)
> +{

[ ... ]

> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		if (!ally_prefs.resp_curve_support)
> +			return -EOPNOTSUPP;
> +
> +		ret =3D ally_set_joystick_resp_curve(hdev, side, &curve);
> +		if (ret < 0) {
> +			hid_err(hdev, "Failed to set joystick response curve: %d\n",
> +				ret);
> +			return ret;
> +		}
> +
> +		*ally_resp_curves[side] =3D curve;
> +	}

[Severity: High]
Can holding ally_prefs.lock across ally_set_joystick_resp_curve() deadlock
with USB runtime resume?

ally_set_joystick_resp_curve() sends the report via asus_kbd_set_report(),
which calls hid_hw_power(hdev, PM_HINT_FULLON) ->
usb_autopm_get_interface() -> rpm_resume(&udev->dev, 0).  When USB
autosuspend is active and resume takes the reset_resume path,
asus_reset_resume() acquires ally_prefs.lock while udev->dev is in
RPM_RESUMING:

CPU0                              CPU1
----                              ----
response_curve_store()            usb_runtime_resume()
  lock(&ally_prefs.lock)            udev->dev =3D RPM_RESUMING
  asus_kbd_set_report()             asus_reset_resume()
    hid_hw_power(PM_HINT_FULLON)      hid_asus_ally_reset_resume()
      rpm_resume(&udev->dev)            lock(&ally_prefs.lock)
        wait on RPM_RESUMING

 *** DEADLOCK ***

If udev->dev is already RPM_SUSPENDED when response_curve_store() runs,
rpm_resume(&udev->dev, 0) also calls asus_reset_resume() synchronously on
the same thread and self-deadlocks on ally_prefs.lock.  In addition, the
new ally_set_joystick_resp_curve() calls in hid_asus_ally_init() run
inside asus_reset_resume() and re-enter hid_hw_power(hdev, PM_HINT_FULLON)
while udev->dev is RPM_RESUMING, sleeping indefinitely on
udev->dev.power.wait_queue.

This lock-ordering pattern started in commit "HID: asus: add gamepad
configuration".  Acquiring hid_hw_power() outside ally_prefs.lock in sysfs
store paths and using a transfer helper that does not call hid_hw_power()
in the reset_resume path would avoid the deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D9
