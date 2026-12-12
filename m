Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095711;
	b=Zd/3sa2VrikbLj6ITZ8DMW9IcV6pLTz2YwA0R+na1Rv3KiOWQ+WLV3eP2u+/06GkvZT2
	 R23mWcsdpVln6rVmi/B6YOt+6Z7nKV/fj/CbH7Bn3L6U8RPNuwRM5Qjx4VuKs1bB54jxD
	 1POMvE3oIgK4SoQneAFHkSTXCugfqDi2t9CcEVO1Oy9yMkYN+Vw6Wzn2fy8OUQtdhwhG0
	 g5Gg98JRX8EOYBo6OlBfoPIrOHZ3Vh6aArlgMho46VyYajAUWpmJDUkgddXr8Aq08gX9p
	 b8K84eD29T14inaGO/hNoCNGdhArYnOXbE2/s1Y445PilS+c/B41XFYBP5xcfuRd8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C8LanD6hD56fpSEo6ecSmL6J/gb2HmAJ7R904KX7OzU=;
	b=1MuUHQ7uOQvyvoSkH483wCgM+UAwjqpuFYqp/KhpgcU98JqZ6nJzmQl+UZe1wqTooWct
	 OGPUIqvpSwC/UXgaGEz91qVYhlYoRUS8uiTXZNb0trNbbkSL1vJsGbnGWzSXWtd64pVUz
	 a3/FXrqBomvz30pXBzusKZNkjvOpnqdwq7JZbf5QfrKN8xcJBpLU9FU4D5OMlDsb5MDyJ
	 eMa3EERpZcOPcaYqiY2Rx3SazkFnHDRrtrzGrT0DOz5dOk0rY6VqGILHT5kMl1GVs2Y1Q
	 X6o2PeEK5DoisunvkWjLcbDrBK2Gx+09knStsjIuEu+Ia7bS5vnEXmXxeO+Ra6ImssA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA2yd4Ip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9907606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 17:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA2yd4Ip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642AE1F00936;
	Sat, 12 Dec 2026 17:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095711;
	bh=C8LanD6hD56fpSEo6ecSmL6J/gb2HmAJ7R904KX7OzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gA2yd4IppZSVOc29y9O1Simp3sSbJs/7Y9EhD8k8mkLuOD8vcs7yRO1kkJwG1Yt24
	 d860krH+6XHLd5zC26Vfj6tSqvrL2s8695pCwJLYexkhy5ODU/lUuxBN9Hd29Jgget
	 Eb22wwmTs4f+sE+/jU+4rkAGXAvp9owddf22LAbtsaFpJsWJKDiDkb29GZsB0pmoNb
	 LZYIb8BQXJnw5LyB/WuIq44Wy89slfDUv3AIESScikLzqfXPZhi2em5M27xVQDZtuN
	 xYUhmIL4CTxAOeZB+khI8QbgG81sU49+a5QOpYvUigwAkPrWzJbdSwOfmrldNnNiJG
	 Et4mU7CmKGNnw==
Message-ID: <sashiko-outbox-265825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: multitouch: Restore touchpad mode on the Surface
 Pro Flex Keyboard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brandon Williams" <turbine.bmw@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212170009.60716-1-turbine.bmw@gmail.com>
References: <20261212170009.60716-1-turbine.bmw@gmail.com>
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
Date: Sat, 12 Dec 2026 17:15:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: multitouch: mt_restore_input_mode() accesses HID core
  private open fields
- [Low] HID: multitouch: 32-bit jiffies wraparound in mt_report() mode
  restore
--

commit bbeb1037a570ba360eb300bc5a0071a98edb05e7
Author: Brandon Williams <turbine.bmw@gmail.com>

HID: multitouch: Restore touchpad mode on the Surface Pro Flex Keyboard

This commit schedules a rate-limited worker to reapply touchpad mode
when the attached Surface Pro Flex Keyboard emits a mouse report while
configured for touchpad mode.

> diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
> index f63d6f6550bd8..aaa84ae333bff 100644
> --- a/drivers/hid/hid-multitouch.c
> +++ b/drivers/hid/hid-multitouch.c

[ ... ]

> @@ -1775,6 +1779,17 @@ static void mt_report(struct hid_device *hid, stru=
ct hid_report *report)
>  	if (!(hid->claimed & HID_CLAIMED_INPUT))
>  		return;
> =20
> +	/*
> +	 * The attached Surface Pro Flex touchpad stops sending mouse
> +	 * reports in touchpad mode. Other devices may legitimately send
> +	 * them for a pointing stick.
> +	 */
> +	if (td->restore_input_mode && report->application =3D=3D HID_GD_MOUSE &&
> +	    td->inputmode_value =3D=3D MT_INPUTMODE_TOUCHPAD &&
> +	    time_after_eq(jiffies, td->mode_restore_after) &&
> +	    schedule_work(&td->mode_work))
> +		td->mode_restore_after =3D jiffies + HZ;

[Severity: Low]
Can time_after_eq(jiffies, td->mode_restore_after) wrap on 32-bit
kernels?

td->mode_restore_after is only set in mt_probe() and when a mouse report
triggers recovery.  After LONG_MAX ticks of normal touchpad use (~24.85
days at HZ=3D1000) on 32-bit, time_after_eq() turns false for the next half
epoch, silently disabling recovery if fallback happens during that window.

Using get_jiffies_64() with time_after_eq64() avoids 32-bit wraparound.

[ ... ]

> @@ -1922,6 +1937,20 @@ static void mt_set_modes(struct hid_device *hdev, =
enum latency_mode latency,
>  	}
>  }
> =20
> +static void mt_restore_input_mode(struct work_struct *work)
> +{
> +	struct mt_device *td =3D container_of(work, struct mt_device, mode_work=
);
> +	struct hid_device *hdev =3D td->hdev;
> +
> +	/* Serialize with the last close. The next open restores the modes. */
> +	mutex_lock(&hdev->ll_open_lock);
> +	if (hdev->ll_open_count) {
> +		hid_dbg(hdev, "restoring touchpad mode after mouse report\n");
> +		mt_set_modes(hdev, HID_LATENCY_NORMAL, TOUCHPAD_REPORT_ALL);
> +	}
> +	mutex_unlock(&hdev->ll_open_lock);
> +}

[Severity: Low]
Should mt_restore_input_mode() avoid touching hdev->ll_open_lock and
hdev->ll_open_count directly?

Both fields are HID core internals otherwise used only in
drivers/hid/hid-core.c, and acquiring hdev->ll_open_lock here couples
disable_work_sync(&td->mode_work) to HID core's internal lock ordering.

Since hid-multitouch already implements mt_on_hid_hw_open() and
mt_on_hid_hw_close(), those callbacks could manage driver-private open
state or disable mode_work while closed instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212170009.6071=
6-1-turbine.bmw@gmail.com?part=3D1
