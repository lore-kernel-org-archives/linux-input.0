Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437159;
	b=GWxVRxM3CWcP6lZh1zANTIKALcVKvOX9YgOcwdp9OYjxB6VjccyIfBJnQ3wxb9Z7pT/v
	 bEHCU2eDNBJgvHlummakLMk/Yhw0MQv2zBPK5li8Ye7laNHrPzAqc2Wqb5w6f9hVJ8OXP
	 H6bnbf1pSY493aKzTvE9voZKPmdq7Bq1NdGhEVxHRmPG/BeRySz/ayZv8NiWqpDU80F1z
	 XiluSzLqMqF3c8FeuDYEaReDHeMdnpm3ydJT+60vuevgoTy4CzY3ODwGqNP0Bq+SiS+73
	 8sec1voHNDUYXxcQRlrRpNkBVQEUyFxJ72mKXEmP/J9/WZrBXk+t/xW5z/x6ETcdiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OSkqqp/e8hbrxekLgPRdkteiPyV6q6W4Ax/5LN/Xi8E=;
	b=zr51LcABUAO7DWbcQxsq5jCtZMbgk6yZHYnl5nXAb9KQRr5VleD7pJPmeFMd5+dfGUVV
	 hKCNcAFN0aMxyUmqJpUSLrlv7OL2mQLH9z+Jib5VKl8RgabJSSkDkRpA+KYH1Fn9QifOQ
	 511CYRlqRkRWowSq0HYrbU0MWp+eU7vWlYPKGIiHsKMnAvya5W4sMTg/clMefwxI++LIC
	 +n1aAQVHpdpiWYNswutmXdH9RSTxyMAidTUtHjz8nENb5UGmxDkOC2GmM2ZOS5vOxpqp9
	 dGjE9y/XQ/9sUAxgO84jEQ5552F3EtMePZhDTrrbzBF+ZG/9dcyZofQHW9nkQi7Q+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DhmkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAFF606A320
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 16:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DhmkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69701F01566;
	Wed, 16 Dec 2026 16:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437158;
	bh=OSkqqp/e8hbrxekLgPRdkteiPyV6q6W4Ax/5LN/Xi8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YA5DhmkKtRU/E56YntogjMcyFzmqexomW+PatSQKo88EbcfEwd6WGXDMV4odMzhnV
	 rTD6/6BPKPfknjC8wBToErOHmu3DGwPynooQgSk0M9mMSZnz8ITB77Jg4MYCZZ7px3
	 hfRXacPhzyfijOoNju0vgCqLUc8Cqcgbmr0sJh9eJH6UJcDlZRpolmfkgFWVQnKsHA
	 HdcFvfuKuSSvoWEdCq9xfqYV1lklbIH0s0xPrn8G+5wveayKaWqDU4Twy+/HryksHG
	 cdXIqrVdx46FKAGDafdm61M6sUJ+k2wcv6lh1m8XVeib7P8pPp5sT5sr4z5Tf/+bgZ
	 pcPMJjCxsYoxg==
Message-ID: <sashiko-outbox-273409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iio: hid-sensor-trigger: Power active sensors back up
 after resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonhoe Kim" <26rote@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216155355.10149-1-26rote@gmail.com>
References: <20261216155355.10149-1-26rote@gmail.com>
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
Date: Wed, 16 Dec 2026 16:05:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: hid-sensor-trigger: double power-up in
  hid_sensor_set_power_work()
--

commit 71fa5885b4fa77b1f5155b3a54f8efe9745c2e65
Author: Joonhoe Kim <26rote@gmail.com>

iio: hid-sensor-trigger: Power active sensors back up after resume

This commit replaces the user_requested_state counter with a
pm_runtime_get_if_active() check in hid_sensor_set_power_work() so that
sensors whose runtime PM status is still active after system resume are
powered back on.

> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/driver=
s/iio/common/hid-sensors/hid-sensor-trigger.c
> index 4709f74381a73..bfd61c8c53b32 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c

[ ... ]

> @@ -225,8 +221,14 @@ static void hid_sensor_set_power_work(struct work_st=
ruct *work)
>  	if (attrb->latency_ms > 0)
>  		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
> =20
> -	if (atomic_read(&attrb->user_requested_state))
> +	/*
> +	 * System suspend powers the sensor off without changing its runtime PM
> +	 * status, so a sensor without users can still be active here.
> +	 */
> +	if (pm_runtime_get_if_active(&attrb->pdev->dev) > 0) {
>  		_hid_sensor_power_state(attrb, true);
> +		pm_runtime_put_autosuspend(&attrb->pdev->dev);
> +	}
>  }

[Severity: Medium]
Can this double power-up a sensor and leak a reference on both
st->data_ready and the parent hub's ref_cnt?

hid_sensor_resume() schedules attrb->work asynchronously and returns
immediately, so userspace can thaw and read a raw sysfs attribute before
hid_sensor_set_power_work() reaches pm_runtime_get_if_active().  For a
sensor that was runtime-suspended before system suspend:

kworker                            userspace (after resume)
hid_sensor_set_power_work()
  sensor_hub_set_feature(...)
                                   accel_3d_read_raw()
                                     hid_sensor_power_state(..., true)
                                       hid_sensor_runtime_resume()
                                         _hid_sensor_power_state(..., true)
                                           ref_cnt 0->1, data_ready 0->1
                                     hid_sensor_power_state(..., false)
                                       pm_runtime_put_autosuspend()
  pm_runtime_get_if_active() -> 1
  _hid_sensor_power_state(..., true)
    <-- ref_cnt 1->2, data_ready 1->2

Because pm_runtime_put_autosuspend() keeps the device RPM_ACTIVE for the
3-second autosuspend delay, even a completed raw read makes
hid_sensor_set_power_work() call _hid_sensor_power_state(attrb, true) a
second time, incrementing sensor_hub_data->ref_cnt and st->data_ready.

When the sensor later autosuspends, hid_sensor_suspend() decrements each
count only once (2 -> 1), so sensor_hub_device_close() never calls
hid_hw_close() and st->data_ready remains non-zero while suspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155355.1014=
9-1-26rote@gmail.com?part=3D1
