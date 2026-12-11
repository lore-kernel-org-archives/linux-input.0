Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958530;
	b=qNUISuY6ZmFNCTXOkGV87j+UevoiY5ldULI8L5mi73t4em3md+ZnxjXAEQ9mbwExl8Iq
	 I2wm+mpkmTzG2yU6k55Rlk4SI3a/dIn87hS+AqiC4peCD4FJWJSyLmtIPyXjhSx+7hg0X
	 VIVBE+3EgIH9cnOmD1bWxdnGPIDW9EbGidIXqdaPO6+laNSThqReWkR48O6tvSTet+pgm
	 UuJWlOyYL0KLkKDCz62cwJvPC9Pb6IBMwYF8Gc/P+AroEsEdO5wfC1GzPAxXWQpU0vmgi
	 73gINr6QT7XtHFiry3YnaXNfkO86FI3yRaWkMhg3t0aEbXOpPaRjEiPtAvUiI+WQ48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T6TpLInMitRYQEMNMYH33IV/b6yhU8mqFohibpdVbzU=;
	b=gE2Re5Vxe2zqdQt1VdbSOd3GuZMy3Bk+0aCVj6z+9ctKDnNYeo65sixWhTZ9e7psEfe8
	 6W5g9lPHPT4wHKaobwPwZm57drTGPE/nl0sYtjICRBBpNAH67NvxLumhLMONdy3cJ/xvZ
	 ttnjzSZOdGpXlKv3B31155q+g2yScbRco4/b2wnTK76rIBeU5q2m1b0lN67QuN9S09cX4
	 cE4hM5xB52vQVKURELTrM8d/9bw9hARwchLO165scwPpUs4ca9cQZ95BlRZ/c/ym+PoLY
	 fF5aLo0iXgl6dKXoypi1FxEVQRf8+KVw05Sfo5PvcGHXsTDMCFRrzcpalqOfQw58qTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISePoBgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4F4606A6A4
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISePoBgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D261F00A07;
	Fri, 11 Dec 2026 03:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958530;
	bh=T6TpLInMitRYQEMNMYH33IV/b6yhU8mqFohibpdVbzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ISePoBgycTOeIhN85+l/kBUGTosY03lRu4L/O/yThmInJ+u+O8s8b72h7nNAk7+G0
	 mmBFfC1jbezaoDz7sXLwc+5FvkhxSswyMDYXXlPLOlF/B/jW7IHQs0lSx0AG3nxRnd
	 l7znqeZ1Ae9qF32gv3esZ62KXYizY9jnMifYegaruyznhAwj1bAZyIe7iavJ71K5fP
	 jtMQ1gq3doZ5o3pobeed+rQps4C0KTuX4B34vvDtRwKzYafB7XleHNiBSEw179KtBY
	 rQv+szHoNcqswQbt8COXeeqGs8xnQsWS9PLmx2fnKUP6z7I0CEDHqfF8bdHYikqtd0
	 +ZW6STSEfnb3A==
Message-ID: <sashiko-outbox-262420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/44] HID: pidff: Use bool types instead of raw ints
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-12-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-12-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:08:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: pidff: missed 0-to-false conversion in pidff_init_fields()
--

commit 487c5f286c4de9ddb9b2fb7182af3f5ff47ad0a1
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Use bool types instead of raw ints

This commit converts boolean helper return values and parameters in
hid-pidff from int to bool and updates their call sites to pass true or
false.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index b25acdeb41ea3..fd0675d58acf0 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c

[ ... ]

> @@ -1472,13 +1471,13 @@ static int pidff_init_fields(struct pidff_device =
*pidff, struct input_dev *dev)
>  			hid_warn(pidff->hid, "unknown condition effect layout\n");
>  	}
> =20
> -	if (PIDFF_FIND_FIELDS(set_periodic, PID_SET_PERIODIC, 1) &&
> +	if (PIDFF_FIND_FIELDS(set_periodic, PID_SET_PERIODIC, true) &&
>  	    test_and_clear_bit(FF_PERIODIC, dev->ffbit))
>  		hid_warn(pidff->hid, "unknown periodic effect layout\n");
> =20
>  	PIDFF_FIND_FIELDS(pool, PID_POOL, 0);

[Severity: Low]
Should this PIDFF_FIND_FIELDS(pool, PID_POOL, 0) call also pass false to
match the bool strict parameter of pidff_find_fields() and the other
PIDFF_FIND_FIELDS() calls in pidff_init_fields()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D11
