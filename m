Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476765;
	b=PIn5kPAFg/JZrQQC3mDMm340kb1tRgu2UlSSzwkkDzv6FdsT2X5oDEGlms6UpG916RTb
	 /lFWzUSW14wLzS5AujMjcYTSd8AfVR6ibotuqbVPygkejPT37kSnijvOJGXWhWmdS2eL8
	 MyWzAbC9Q2T99eePDVZJ6cKcB7Phb3m3/LXezSjsnRdCsMPXgaCR4XHyIB95L9lg8HahF
	 LEvIQKUOXf/IXbv5Cxyk/g0cmkKtpEGTr+vXHtk8RXCoBKz8mSiWUo8monExptoonOWGb
	 Kd55h6aVJILlDCX8+2vHX9LMEjOt2W1JGVza0wzFwrm9RjfYZjdG5wpmnM11jLstuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PvX47PgKADHAENourIbxn6sYIQfbRfeJvEzgRPusf9I=;
	b=nscH2Qy35gulE0op2xdu4DKh9T5gq6HlbqnFgfzB74YDlVShu5stRdvgve/ybIUnDeuk
	 /ENoSR32eSgZgRob5wmDtkyze7g/Z7v4N858oLeKeO2QrQYQHKiv2Ai4BEFPJMahCMjJN
	 6SPjxsY9YtAFt68MIKWhKHz5O13WeqHCB82vGdOU4MhbZcckfCzkTeCNvVZuU9d8OMYrK
	 nWSHY3DF2ml7fdMcKuG3Xy2fFo3CvjrzrFiZpGve+BuJG+kr19zsl5PCben46yS5zLM0v
	 ZXBiLw+Tm8dRcoa9y2hq1U4Z2A9wifc1pYlrZd/5O9NAQRRJepwkKSY/jBN5zFisi7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xqd8C1bh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D2D606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 03:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xqd8C1bh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60F51F01567;
	Thu, 17 Dec 2026 03:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476765;
	bh=PvX47PgKADHAENourIbxn6sYIQfbRfeJvEzgRPusf9I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xqd8C1bhaHVB0MIlxtAkjZeQIaPNc7CRzNkdhYwwpmRnYrJ+cD1HINvrBrchQyh4T
	 GMX2zt1WgGFwGzLZnO6MsNvTf3qphuXIzmDbja6gqSptNBVmPTcrqInk9fOxadmEMl
	 uTIAOaNxgxm9K7Y7BF/+7+lVLuJm1tY9LxdxRGpVvyclovhLBQitkQikKbwalvgK32
	 NACsS+7YEdC86uds1lugUxjFmDWbRPlrqaD45jcbzPxuDii7nb2Sv1n5ocFvi/fYkN
	 prIDG+qQk2lGeukLLPbhzsQRmiDVv2ebw27TdW46Jw8FXn2I2MIUuwMLB54N+pNeyN
	 3FVbppeUast4w==
Message-ID: <sashiko-outbox-274391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: Intel-thc-hid: Intel-quicki2c: Fix non-functional
 touch after S3/S4 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Even Xu" <even.xu@intel.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217025048.1432963-1-even.xu@intel.com>
References: <20261217025048.1432963-1-even.xu@intel.com>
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
Date: Thu, 17 Dec 2026 03:06:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: intel-quicki2c: quicki2c_resume() mishandles WoT,
  HIDI2C_ON, and s2idle
- [Low] HID: intel-quicki2c: acpi_reset_tic() misuses _RST arg and
  logging
- [Low] HID: intel-quicki2c: acpi_reset_tic() kernel-doc has wrong param
  @adev
- [Low] HID: intel-quicki2c: missing Fixes trailer on S3/S4 resume bug
  fix
- [Low] HID: intel-quicki2c: last_suspend_state duplicates
  pm_suspend_target_state
--

commit 24f594786c5a399d09c316cd0ff1ebf2d3fded14
Author: Even Xu <even.xu@intel.com>

> HID: Intel-thc-hid: Intel-quicki2c: Fix non-functional touch after S3/S4 =
resume
>
> Explicitly call the _RST ACPI method to reset the touch device after
> S3/S4 resume. This ensures the touch device is properly reinitialized
> and restores touch functionality.
>
> Signed-off-by: Even Xu <even.xu@intel.com>
> Tested-by: Rui Zhang <rui1.zhang@intel.com>

[Severity: Low]
This fixes non-functional touch after S3/S4 resume in the PM callbacks.
Should this include:

  Fixes: 5f420e8215c6 ("HID: intel-thc-hid: intel-quicki2c: Add PM implemen=
tation")

> diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/dr=
ivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> index 04bff0f3cfacf..15683f6a39731 100644
> --- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> +++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c

[ ... ]

> @@ -48,6 +49,29 @@ static const struct acpi_gpio_mapping quicki2c_gpios[]=
 =3D {
>  	{ }
>  };
> =20
> +/**
> + * acpi_reset_tic - Call ACPI _RST method
> + * @adev: Point to ACPI device
> + *
> + * This is a help function for device to call ACPI _RST DSM method.
> + * As this _RST method isn't mandatory required by HID-over-I2C SPEC, th=
is function will no
> + * error return
> + */
> +static void acpi_reset_tic(struct quicki2c_device *qcdev)

[Severity: Low]
The kernel-doc comment documents @adev instead of @qcdev, which triggers W=
=3D1
kernel-doc warnings.  It also describes _RST as an ACPI DSM method rather t=
han
a standard ACPI device reset method.

> +{
> +	acpi_status status =3D 0;
> +	acpi_handle handle;
> +
> +	if (!qcdev->acpi_dev)
> +		return;
> +
> +	handle =3D acpi_device_handle(qcdev->acpi_dev);
> +	status =3D acpi_execute_simple_method(handle, "_RST", 0);
> +	if (ACPI_FAILURE(status))
> +		dev_info(qcdev->dev,
> +			 "Failed to reset device through ACPI method, ret =3D %d\n", status);
> +}

[Severity: Low]
Should this call acpi_evaluate_object(handle, "_RST", NULL, NULL) instead of
acpi_execute_simple_method()?

ACPI _RST takes zero arguments, while acpi_execute_simple_method() passes o=
ne
integer argument, causing acpi_ns_check_argument_count() to log an excess
arguments warning whenever _RST is present.

Also, because _RST is optional, skipping the log when status =3D=3D AE_NOT_=
FOUND
(or checking acpi_has_method()) would avoid a spurious dev_info() on every
S3/S4 resume.  In the log itself, acpi_status is a u32 rather than a signed
int, so acpi_format_exception(status) or %u/%#x is a better fit than %d.

[ ... ]

> @@ -912,6 +938,10 @@ static int quicki2c_resume(struct device *device)
>  	if (!qcdev)
>  		return -ENODEV;
> =20
> +	/* If it's resume from S3, reset device as it was powered off */
> +	if (qcdev->last_suspend_state =3D=3D PM_SUSPEND_MEM)
> +		acpi_reset_tic(qcdev);
> +
>  	ret =3D thc_port_select(qcdev->thc_hw, THC_PORT_TYPE_I2C);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can calling acpi_reset_tic() unconditionally on PM_SUSPEND_MEM break
Wake-on-Touch?

thc_wot_config() enables wakeup by default when a wake GPIO is present, and
quicki2c_suspend() skips HIDI2C_SLEEP so the touch IC stays powered.
Hard-resetting it here discards pending wake events (unlike
quickspi_resume()), and quicki2c_resume() still skips HIDI2C_ON afterward.

A few related issues in quicki2c_resume() and quicki2c_restore():

- Neither path transitions qcdev->state to QUICKI2C_RESETING or runs
  quicki2c_reset() after _RST, so handle_input_report() logs "unexpected DIR
  happen" on the post-reset 0x0000 sentinel packet.
- If S3 entry aborts in suspend_devices_and_enter() after quicki2c_suspend(=
),
  dpm_resume_end() still calls quicki2c_resume() and resets a device that
  never lost power.
- Gating _RST on PM_SUSPEND_MEM misses non-wake devices that lose power acr=
oss
  PM_SUSPEND_TO_IDLE (s2idle).

> diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h b/dr=
ivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h
> index e9ff0440fb546..f75bdc4c69d58 100644
> --- a/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h
> +++ b/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h
> @@ -5,6 +5,7 @@
>  #define _QUICKI2C_DEV_H_
> =20
>  #include <linux/hid-over-i2c.h>
> +#include <linux/suspend.h>
>  #include <linux/workqueue.h>
> =20
>  #include "intel-thc-dev.h"

[ ... ]

> @@ -227,6 +229,7 @@ struct quicki2c_device {
> =20
>  	struct work_struct recover_work;
>  	bool recovery_disabled;
> +	suspend_state_t last_suspend_state;
>  };
> =20
>  #endif /* _QUICKI2C_DEV_H_ */

[Severity: Low]
Does struct quicki2c_device need last_suspend_state?

suspend_devices_and_enter() keeps pm_suspend_target_state valid throughout
dpm_resume_end() and only resets it to PM_SUSPEND_ON afterward.  Checking
pm_suspend_target_state directly in quicki2c_resume() avoids caching stale
per-device state and drops the extra <linux/suspend.h> include from
quicki2c-dev.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217025048.1432=
963-1-even.xu@intel.com?part=3D1
