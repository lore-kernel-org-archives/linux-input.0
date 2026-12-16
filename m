Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447763;
	b=enLF6rUu6lJJ5Uzif6iCmvhnFeKDllSE3Gj8nyPv4jD3m7SKEvwpV/5RjnGrR9cyXlIm
	 tqGl0KxvC0n49kuOrrH0tNTS4c69II7m+S8zhyzIlwCfWE17lng6w5PojQQtOBwi5CtMh
	 BDgnuvR1A5vJtQf5IjOUh+0oXdIXmnhqlJ978CIweDP4McMBrRSKZeWBZvV/UwwQGxofm
	 1xpEK6/1Sc5QcmHaaEDDifwFyuIXkmKfceYN2RXEY5T5gHJ7wmjc9YUMBmhlO1Op8uFou
	 ivvmm1EbCrMJEx3RxOcvRWWXEXqQPcjcgezTSiFH6lmpdLygzn0AmZtCWHDUHwoC6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yiDG1Rk5PjSPV89Xeyc5Ygp3ExrNWONTVFtNNSdhi88=;
	b=XGY/IIGlcd5G+oQYoW7774K3Lxzs8sVrHfGUsRs2B6rE/dYRLr2Vr0N7Ojw6V+XK7sss
	 xEwB1XG1wjq5u2R6u62H11Bx1sDWp3eekzaIgaKtZxXg+PUe7FEUCuyCws+R5JENYjfP3
	 qRegfQMHJVXhQ/t/UDuJLW8cYeSjRqJNpWwo7W3tzbEjlEzPgjz9//403aLLRAJtJ0xqX
	 vwUZYZU0xmHntGpfutZXoE7K65ZGdC+V9OkPjHASKzWn55ItGMhaXP6L/m0sXEZyZJN5U
	 KY9so+uMp7bMl9+Fq5mnAKKXgtu3RGdLnG7cZZVUlWzWDwgA23YPHKpTPgp7T2WTwIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHfmIyY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9896606A31D;
	Wed, 16 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHfmIyY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE271F00936;
	Wed, 16 Dec 2026 19:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447763;
	bh=yiDG1Rk5PjSPV89Xeyc5Ygp3ExrNWONTVFtNNSdhi88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZHfmIyY8Ra4oTEWyABv2aSv4kbhS/v214hJjZw+Mf620RuxbSVBWVP3SljCXc8g3s
	 DNYh+jtF5y+kUH1f6a7/cfMaOtUwObXAPjAFsqM7KdtbdPX2RXVyGhBjFI5bVpm+A5
	 lHToyNCZmMaumXc6+rnZfLu4in/mMKvKtdcAdCL12e7ZCBodsFjq553x4y2yKGesV0
	 9YyYrNxBqUveF3IUBtdOkNQ3FDXyFMzvpESikakaiVGZQs0eBKOyMqT4/yVR/bprQF
	 kSJ9vcho5nDYnd+kUILbyXAha0O4o/6UJ3pJjdSATlWiQaWouprxq7BhVF13Hj3GTo
	 aPdL5Li0XksXg==
Message-ID: <sashiko-outbox-273683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] HID: hid-lenovo-go-s: Retry the device query
 when setup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216185036.4054918-7-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
 <20261216185036.4054918-7-derekjohn.clark@gmail.com>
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
Date: Wed, 16 Dec 2026 19:02:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: hid-lenovo-go-s: off-by-one retry limit vs commit message
  in cfg_setup()
- [Low] HID: hid-lenovo-go-s: stray git conflict lines left in commit
  message
--

commit 962be7f151123d6024205b6f326ff20219696dc1
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Retry the device query when setup fails

This commit moves the initial MCU queries into cfg_query_device() and
re-queues cfg_setup() on failure with an increasing delay, resetting the
attempt counter on success and resume.

> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
>
> # Conflicts:
> #       drivers/hid/hid-lenovo-go-s.c

[Severity: Low]
These leftover git conflict lines after the Signed-off-by trailer should
be dropped from the commit message.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index a197fdd45ada7..3183f2db68d58 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c
> @@ -32,6 +32,7 @@
> =20
>  #define GO_S_CFG_INTF_IN	0x84
>  #define GO_S_PACKET_SIZE	64
> +#define GO_S_MAX_SETUP_RETRIES	5

[ ... ]

> +	ret =3D cfg_query_device(drvdata);
> +	if (ret) {
> +		/* The MCU may answer late right after enumeration. */
> +		drvdata->setup_attempts++;
> +		if (drvdata->setup_attempts < GO_S_MAX_SETUP_RETRIES) {
> +			schedule_delayed_work(&drvdata->gos_cfg_setup,
> +					      msecs_to_jiffies(75 * drvdata->setup_attempts));
> +			return;
> +		}
> +
> +		dev_err(&drvdata->hdev->dev, "Giving up on device setup after %d attem=
pts\n",
> +			drvdata->setup_attempts);
>  		return;
>  	}

[Severity: Low]
Does this retry at most four times instead of GO_S_MAX_SETUP_RETRIES (5)
times?

setup_attempts is incremented on the initial attempt before checking
setup_attempts < GO_S_MAX_SETUP_RETRIES, so cfg_setup() re-queues four
times (five total attempts), contradicting the commit message.  Either
rename the macro to GO_S_MAX_SETUP_ATTEMPTS or use <=3D for five retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185036.4054=
918-1-derekjohn.clark@gmail.com?part=3D6
