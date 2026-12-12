Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090060;
	b=LMJnjXOAkZx/R+DRyFH0FnKd46yFjaTccHP9yuJkYyPMw00nFzjlGjXbd+e6f3kXCQhD
	 sfXN40Hf+DSFd/D2UMV+3qgwf7YsWADjqBtW3x6AujZSzxoFpaHb6blOKRNOeCsPxUN81
	 Gd20xYb9pJj9quklokA81IkdObOyT8+8Lg+oPRl750scLK/5+GHKN1B5+O1twuOOrzdw7
	 q+aZXFh22aW/qrkZQTQjAOtyQjX8z57vtrWhY8zzDhiElcgq3qm2MkMeQe5M1bBPDjObS
	 vlOEIGXimcF25GYt4htWzOLLK2m7KPHS0DNU2ygrWuILeaAqKkdcEidrm96uHrFE87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+KKN6XCf2E+LmOcrff8FLcw8WXCQee1PgY1OoTX81po=;
	b=xi3CSDbXjKFARrP1VkpLQKgo9pIbw8ApCB0nZPZSghObLyknEbXijVx56I4HpCulxDrE
	 W7UazTOl7uj/0YApg9aZe75Q2LopgkEBc/MlEaS+pNN96v1KPP4weV5GwcaLkaGPz8nBj
	 X7TdZZitBB5OFwkxI61rycMeM6pQsIOYXlx2Rj3Kiu9zGJQXELYFazSpIf/17n6928uoN
	 UQL2Gv+i/xMC/JhgWOy5aSly1dt+rxGRf5G0RPFLRr4SRANkaOVnTL76S151qY5ru3Rp3
	 +wnl3uKH2wtk+tOIBn6f89pwc5ZB2fuDKYfbi6PaKMbRhML7guTG0Q21yWEYokvctrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayAjaRgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AC2606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 15:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayAjaRgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB7D1F00936;
	Sat, 12 Dec 2026 15:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090060;
	bh=+KKN6XCf2E+LmOcrff8FLcw8WXCQee1PgY1OoTX81po=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ayAjaRgWbJIHZa/xBebjrtQXmwk5GYNXotKd4ntBb9zxO7Pk6gXBCmnxKUMCh5MvX
	 wlWu91/OMEZNf54TCLkJ4jj+zTjjvaAtoMYrMRYDPCHfcRdu1+/6KXIgL4budIxNBb
	 uXKNMBpPvw6gqMRmQArF3M2BZOzJoA4Q70fHnXOATWj/G38XDSP4ZZ/35W/gbj7prq
	 yjLX2a7U6ub9PIX2XmKynAZm9wL4uDnJ4nKOiAUgABhObg3+IS1spaEAdGKUwyMSMN
	 Atb4iVq8D4MhMJ1wvPS2hSmxv+5obhYEbYLcKaPmwuOPszewhBuVD3Qz542+wsE+6s
	 dKvqiNcMQxESA==
Message-ID: <sashiko-outbox-265746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: acer-ec: Add Acer Predator Atlas 8 EC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Melikidze" <mezigore@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212152702.12135-1-mezigore@gmail.com>
References: <20261212152702.12135-1-mezigore@gmail.com>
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
Date: Sat, 12 Dec 2026 15:40:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: acer-ec: Kconfig selects removed symbol
  ACPI_PLATFORM_PROFILE
- [Medium] HID: acer-ec: acer_ec_probe() fails with -ENODEV when
  CONFIG_HIDRAW=3Dn
- [Medium] HID: acer-ec: missing reset_resume callback leaves EC
  uninitialized after S4
- [Medium] HID: acer-ec: acer_ec_query() cannot distinguish stale
  GET/SET mode replies
- [Low] HID: acer-ec: acer_ec_probe() mixes scoped_guard() with goto
  error handling
- [Low] HID: acer-ec: acer_ec_query() sleeps 100 ms after final failed
  retry
--

commit d94470fc53b5260e11207b4154a184357fcf23fd
Author: David Melikidze <mezigore@gmail.com>

HID: acer-ec: Add Acer Predator Atlas 8 EC driver

This commit adds a HID driver for the Acer Predator Atlas 8 I2C embedded
controller that exposes its performance modes through the platform profile
interface and re-selects the current mode on probe to start fan control.

> diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
> index 7c4c47afba92b..431688bbc1951 100644
> --- a/drivers/hid/Kconfig
> +++ b/drivers/hid/Kconfig
> @@ -122,6 +122,18 @@ config HID_ACCUTOUCH
> =20
>  	  Say Y here if you have a Accutouch 2216 touch controller.
> =20
> +config HID_ACER_EC
> +	tristate "Acer Predator Atlas 8 embedded controller"
> +	depends on ACPI
> +	select ACPI_PLATFORM_PROFILE

[Severity: High]
Should this select PLATFORM_PROFILE instead of ACPI_PLATFORM_PROFILE?

ACPI_PLATFORM_PROFILE no longer exists in Kconfig, so building with
CONFIG_HID_ACER_EC enabled without another driver selecting PLATFORM_PROFILE
fails to link due to undefined references to platform_profile_register() and
platform_profile_remove().  Also, depends on ACPI is no longer needed by
PLATFORM_PROFILE and hid-acer-ec.c does not call any ACPI APIs directly.

> diff --git a/drivers/hid/hid-acer-ec.c b/drivers/hid/hid-acer-ec.c
> new file mode 100644
> index 0000000000000..2049257b07cd9
> --- /dev/null
> +++ b/drivers/hid/hid-acer-ec.c
> @@ -0,0 +1,289 @@

[ ... ]

> +static int acer_ec_query(struct acer_ec *ec, const u8 *req, size_t len)
> +{
> +	int ret, i;
> +
> +	lockdep_assert_held(&ec->lock);
> +
> +	for (i =3D 0; i < ACER_EC_RETRIES; i++) {
> +		memset(ec->buf, 0, ACER_EC_REPORT_SIZE);
> +		ec->buf[0] =3D ACER_EC_REPORT_ID;
> +		ec->buf[2] =3D ACER_EC_REQUEST;
> +		memcpy(&ec->buf[3], req, len);
> +		ret =3D hid_hw_raw_request(ec->hdev, ACER_EC_REPORT_ID, ec->buf,
> +					 ACER_EC_REPORT_SIZE, HID_FEATURE_REPORT,
> +					 HID_REQ_SET_REPORT);
> +		if (ret < 0)
> +			return ret;
> +
> +		msleep(30);
> +
> +		memset(ec->buf, 0, ACER_EC_REPORT_SIZE);
> +		ec->buf[0] =3D ACER_EC_REPORT_ID;
> +		ret =3D hid_hw_raw_request(ec->hdev, ACER_EC_REPORT_ID, ec->buf,
> +					 ACER_EC_REPORT_SIZE, HID_FEATURE_REPORT,
> +					 HID_REQ_GET_REPORT);
> +		if (ret < 0)
> +			return ret;
> +
> +		if (ret >=3D 6 && ec->buf[2] =3D=3D ACER_EC_REPLY && ec->buf[3] =3D=3D=
 req[0])
> +			return 0;

[Severity: Medium]
Can this check distinguish a fresh reply from a stale one when
acer_ec_get_mode() and acer_ec_set_mode() run back-to-back?

Both commands use req[0] =3D=3D ACER_EC_CMD_MODE, so a stale reply from the
preceding command still matches ec->buf[2] =3D=3D ACER_EC_REPLY and
ec->buf[3] =3D=3D req[0].

During acer_ec_probe(), acer_ec_set_mode() runs immediately after
acer_ec_get_mode().  If the EC takes longer than 30 ms to update its report
buffer, acer_ec_set_mode() accepts the stale GET reply without retrying and
could fail to activate fan control.

> +
> +		msleep(100);
> +	}
> +
> +	return -EIO;
> +}

[Severity: Low]
Does this need to sleep 100 ms on the final failed retry?

On the last iteration of the loop, the function is about to return -EIO
anyway, and callers from platform_profile hold the global profile_lock
mutex.  Guarding the sleep with if (i + 1 < ACER_EC_RETRIES) avoids an
unnecessary 100 ms stall under that lock.

[ ... ]

> +	ret =3D hid_hw_start(hdev, HID_CONNECT_HIDRAW);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Will acer_ec_probe() fail with -ENODEV when CONFIG_HIDRAW is disabled?

When CONFIG_HIDRAW=3Dn, hidraw_connect() returns -1, so hid_connect() does
not set HID_CLAIMED_HIDRAW.  Because acer_ec_driver defines no raw_event
callback and HID_CONNECT_DRIVER is not passed, hid_connect() aborts with
-ENODEV, leaving the platform profile unregistered and fan control off.

Passing HID_CONNECT_HIDRAW | HID_CONNECT_DRIVER keeps hidraw available when
enabled while allowing the driver to bind without it.

> +
> +	scoped_guard(mutex, &ec->lock) {
> +		ret =3D acer_ec_get_mode(ec, &mode);
> +		if (!ret)
> +			ret =3D acer_ec_set_mode(ec, mode <=3D ACER_EC_MODE_MANUAL ?
> +					       mode : ACER_EC_MODE_BALANCED);
> +	}
> +	if (ret) {
> +		hid_err(hdev, "failed to set the performance mode: %d\n", ret);
> +		goto err_stop;
> +	}
> +
> +	ec->ppdev =3D platform_profile_register(&hdev->dev, "acer-ec", ec,
> +					      &acer_ec_profile_ops);
> +	if (IS_ERR(ec->ppdev)) {
> +		ret =3D PTR_ERR(ec->ppdev);
> +		goto err_stop;
> +	}

[Severity: Low]
This isn't a runtime bug, but acer_ec_probe() mixes scoped_guard() with
goto-based error unwinding, contrary to the kernel cleanup API convention.
Using explicit mutex_lock()/mutex_unlock() here, or converting hid_hw_stop()
to a devm action, would keep the function consistent.

[ ... ]

> +static struct hid_driver acer_ec_driver =3D {
> +	.name =3D "acer-ec",
> +	.id_table =3D acer_ec_devices,
> +	.probe =3D acer_ec_probe,
> +	.remove =3D acer_ec_remove,
> +};

[Severity: Medium]
Does acer_ec_driver need a .reset_resume callback to re-select the EC mode
after hibernation (S4)?

On S4 restore, i2c-hid calls i2c_hid_core_pm_restore() ->
i2c_hid_core_resume() -> hid_driver_reset_resume() instead of re-probing.
Without .reset_resume, the EC mode is not re-selected after power loss,
leaving fan control inactive and failing to restore ec->profile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212152702.1213=
5-1-mezigore@gmail.com?part=3D1
