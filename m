Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926566;
	b=QKfaFldfCB6EuTBCkDv8SV7BtvjteX3/hiwJDVVL6xNpCcGpeYBxvZ6S+bRmyuF5aapl
	 WgL5rmJtM4fw7hfhWeohal8LQzk0W5644AxmxMhkFvbU6TEIlATA/Gd7qYV1XM4cgq5w9
	 hJPhzRTdjMShAhKGoRMb3+Xgla9oG/SEYpDFPwkviyIHE0Jfp8ncRJ8u/XVSzHTQbqtp+
	 Q2vkDuTYdw1NGUCQFvoCwXbfX02FtNl0BQpMIaMICGzmFviwzS8fl9tDvdO6x5uKsSTDo
	 aJZkG6HFwQ5VIWODqvV89jpSUhMuPb2McoNZjZaXRKwas4uKILLXTaw8W/v01JfiH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZUa/Fz2OOIo/XTcBGmWjR4KPWF6kc2xSDIx35j0yzbw=;
	b=d2lOzfrLnVUoNaHNysMC12EolMWQhzQBF5+bMtW1R0wQz+JAiubW3UHxhLqujWiu6/TG
	 MzfqC4iLHPgs7Rjyb12L61nvdyeWSS2uahG4cBHM8w90TF2132kDlPfSnqWk1IiMwuFEq
	 7buudh74Xpq1yeVi8/gAuI40goJqwIVi6XiWTAYfQCP2r21kxF9QssZ9oXy74p7q13QnU
	 YKSjNzXtcRap5wT45Y4JpKERQn3qPlvxTZ9poo2DmZTAzjl99hVmBQD4Xonjax9fla9K0
	 1cVdfqDGBIxlUA3j//RoFnfnYXTBqYB0c0GQidoW4vHSr9H8ouBiaLZ5g5AgreqCKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqkD+Q1p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27012606A680
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqkD+Q1p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C9B1F00A04;
	Thu, 10 Dec 2026 18:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926565;
	bh=ZUa/Fz2OOIo/XTcBGmWjR4KPWF6kc2xSDIx35j0yzbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nqkD+Q1pM95fRm0EWQeC5UwBcBA9A0n1e17PdP1JQCiLCoQDQs9lXD6v/b18UW5VZ
	 YyPFQq8iSrb8jhO+4vGBX+5GYL6c2UQqeKnXCxea5PS7earKathhLajRanf+4Ee+cc
	 CZMOJSWntwz7dwWxPBi5icKZxzXKaBwO7CZpIHUxQgYFwQvip/rt1WtNb0NUrXMaVZ
	 xj6XqcaZBo0+7WrUH5muMI4u+mVSQXmwTl4Hit/xKztax9qC1ITKhGOObpbPaWiQMc
	 C7hZOQHr8JlAa06JkFvzeAbaGa39zJFraNWCoiboPidUmaM/ktWf/jnqetHvAjYO5P
	 NyZ+Emicc5Xzg==
Message-ID: <sashiko-outbox-261816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/15] Input: Destroy force feedback device in
 input_free_device()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-hid-haptic-kmod-v8-1-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
 <20261211-hid-haptic-kmod-v8-1-5cdd4ade6c42@rong.moe>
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
Date: Thu, 10 Dec 2026 18:16:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: devm_input_device_release() omits synchronous
  input_ff_destroy()
--

commit c4997aacfb20e469eaeac197df22fe925f933bdc
Author: Rong Zhang <i@rong.moe>

Input: Destroy force feedback device in input_free_device()

This commit calls input_ff_destroy() in input_free_device() so that force
feedback devices on unregistered input devices are torn down synchronously
instead of waiting for input_dev_release().

> diff --git a/drivers/input/input.c b/drivers/input/input.c
> index 4e732519d0578..f1c4ad2370fc9 100644
> --- a/drivers/input/input.c
> +++ b/drivers/input/input.c
> @@ -2079,6 +2079,8 @@ EXPORT_SYMBOL(devm_input_allocate_device);
>  void input_free_device(struct input_dev *dev)
>  {
>  	if (dev) {
> +		input_ff_destroy(dev);
> +
>  		if (dev->devres_managed)
>  			WARN_ON(devres_destroy(dev->dev.parent,
>  						devm_input_device_release,

[Severity: Medium]
Does devm_input_device_release() also need to call input_ff_destroy()?

Drivers using devm_input_allocate_device(), such as pwm_vibrator_probe(),
do not call input_free_device() on probe failure.  If probe fails after
input_ff_create_memless() and before input_register_device() succeeds,
devm_input_device_release() calls input_put_device() directly.

Under CONFIG_DEBUG_KOBJECT_RELEASE, input_dev_release() is deferred until
after devres_release_all() frees earlier managed resources and the driver
or modular ff-memless can be unloaded, letting ff->destroy() trigger a
use-after-free or jump into unmapped module text.

Calling input_ff_destroy(input) before input_put_device(input) in
devm_input_device_release() makes teardown synchronous for managed
unregistered devices too, while remaining a no-op when
devm_input_device_unregister() already ran.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-haptic=
-kmod-v8-0-5cdd4ade6c42@rong.moe?part=3D1
