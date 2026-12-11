Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951686;
	b=jCd0oI4afXr9DnqqsqclRuTscOXU39BTSSZL3viI1AGPJmCO/nQN9XLiQQdq7110FtSU
	 +BY4F+7/vTYLLjfyYZ54xOHOcSrN2IrLobTrxFKx1AE9o5ztHG+qNMr2aHjHMHEFQUlVw
	 UhleOdG3qXauTSbb+132gGo7+V/tmYxH4I9kDVaWMRsxxPw9jvw8ry+/k1a6AhprKCy+E
	 +c89IZQjanTrN4+WplZpIQ+QcvKgrfvBcpqv0ebSA5Ny8VLrqVhTKwBdgDcf0qxA9se0f
	 pry0R844aQK0SH8Zzd0k1i95a4pBgLnH68JOIlxSmLP9dVzA9qmgoxJs4FW1R/OVNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sXkPvC6zw6raiZi6phLihoAw/TBdFdkTr+x98ZUsRwA=;
	b=eb84f4iRiAboqQBjuBuf7NlmjpunWqx0c8znQtQF/3DR4E+WkWg1dbktkoMm3Zq+mkxB
	 oHKcZ4HU1WxVhXIuOjVL+zY3aY1+KW1KS9nlgVEHAhYcdh2t9zTjMYNPrW06u2VJ+faNm
	 W7xtACGly+dmUUsM3vc7cijvRgbPQfT3yorl7Tmf1KKN/ZOsc+EeUEptRZ7XzDd1r+y8n
	 41GLjBCxUgLvQLJesSir/6LIpdbAZ+dXxb/utktF+cXteKqdHJPR1kHMYV1V/HKAHX4zP
	 IXgcFhOxdad9Uos8cTa4uvngKParj78fp4y3GJ1EeYq0J6pwojBxuEr3NkVhG9ky8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqrHkArT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D198606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 01:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqrHkArT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE631F0092B;
	Fri, 11 Dec 2026 01:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951686;
	bh=sXkPvC6zw6raiZi6phLihoAw/TBdFdkTr+x98ZUsRwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YqrHkArTnY/BCYqA1iOw0pathc8lE9qOiYQwsdq4cSCbjLlXhOebExEYUU0d5LUdE
	 Y75yla7coYtdS+flsCHDHw65Rm/CcBEEbf2u+vzJX1J2JVvWpMWnoqpGPLEFzA9JOk
	 S+VDKwfLp6LeYezhtA/KEZI7tYKReZgeEB4+wygLItm19N++8NKMnqP/SklOjv9Ifc
	 tSXhvdyOCsvd0ii9e8deLR0JlCTsNrMgXrTq6GPuU470kSHPL5+9HAc65/pGovPvoe
	 CdaOwVP2kgXrmzUkpa7GUAzbtmwRRCrWFkFmSWfNGeQRuTUJph3zOC0ECbdhsKzTcx
	 g6/j8u/W0qYcQ==
Message-ID: <sashiko-outbox-262291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume
 without a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211005908.1162868-5-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
 <20261211005908.1162868-5-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 01:14:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: hid-lenovo-go-s: TOCTOU race in
  hid_gos_cfg_reset_resume()
--

commit daafa2666b354fc59e7356fd7db50fefa04b7ca0
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset

This commit adds a .resume callback to re-queue gos_cfg_setup when
registration has not completed, and refactors hid_gos_cfg_reset_resume()
to share that check via hid_gos_cfg_resume().

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index 890b37b783b2d..80b5db72fce68 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c
> @@ -1675,31 +1675,49 @@ static void hid_gos_cfg_remove(struct hid_device =
*hdev)
>  	hid_set_drvdata(hdev, NULL);
>  }
> =20
> -static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
> +static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
> +{
> +	/* Pairs with smp_store_release from gos_cfg_setup */
> +	if (!smp_load_acquire(&drvdata->gp_registered))
> +		return false;
> +	/* Pairs with smp_store_release from gos_cfg_setup */
> +	return smp_load_acquire(&drvdata->rgb_registered);
> +}
> +
> +static int hid_gos_cfg_resume(struct hid_device *hdev)
>  {
>  	struct gos_cfg_drvdata *drvdata =3D hid_get_drvdata(hdev);
> -	bool gp_registered, rgb_registered;
> -	u8 os_mode;
> -	int ret;
> =20
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> -	os_mode =3D drvdata->os_mode;
> -/* Pairs with smp_store_release from gos_cfg_setup */
> -	gp_registered =3D smp_load_acquire(&drvdata->gp_registered);
> -/* Pairs with smp_store_release from gos_cfg_setup */
> -	rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> -	if (!gp_registered || !rgb_registered) {
> -		ret =3D schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffie=
s(2));
> -		if (!ret) {
> -			dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
> -			return -ENODEV;
> -		}
> -
> +	if (cfg_registered(drvdata))
>  		return 0;
> +
> +	if (!schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2)=
)) {
> +		dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
> +		return -ENODEV;
>  	}
> =20
> +	return 0;
> +}
> +
> +static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
> +{
> +	struct gos_cfg_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	u8 os_mode;
> +	int ret;
> +
> +	ret =3D hid_gos_cfg_resume(hdev);
> +	if (ret)
> +		return ret;
> +
> +	/* The setup work was re-queued, so the MCU is not configured yet. */
> +	if (!cfg_registered(drvdata))
> +		return 0;
> +
> +	os_mode =3D drvdata->os_mode;
> +
>  	ret =3D mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
>  			       FEATURE_OS_MODE, &os_mode, 1);
>  	if (ret < 0)

[Severity: Medium]
Can hid_gos_cfg_reset_resume() race with gos_cfg_setup and fall through into
OS-mode restoration?

hid_reset_resume() restarts USB HID I/O via hid_post_reset() before invoking
hid_driver_reset_resume().  Because hid_gos_cfg_resume() returns 0 both when
registration is complete and when it schedules gos_cfg_setup, preemption
before the second cfg_registered() check lets cfg_setup() finish first:

CPU0                              CPU1 (kworker)
hid_gos_cfg_reset_resume()
  hid_gos_cfg_resume()
    cfg_registered() -> false
    schedule_delayed_work(...)
                                  cfg_setup()
                                    ...
                                    gp_registered =3D true
                                    rgb_registered =3D true
                                    kobject_uevent(..., KOBJ_CHANGE)
  cfg_registered() -> true
  mcu_property_out(...)           <-- falls through to OS-mode restore

On a runtime reset-resume, userspace can react to cfg_setup()'s KOBJ_CHANGE
uevent and write os_mode via gamepad_property_store(), which updates the MCU
without updating drvdata->os_mode.  Falling through then overwrites that
setting with stale drvdata->os_mode and emits a duplicate KOBJ_CHANGE ueven=
t.

Checking !drvdata and !cfg_registered(drvdata) in hid_gos_cfg_reset_resume()
and returning hid_gos_cfg_resume(hdev) directly when unregistered would avo=
id
re-sampling after queueing the work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211005908.1162=
868-1-derekjohn.clark@gmail.com?part=3D4
