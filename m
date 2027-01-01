Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829789;
	b=xrp58Fw1ruRRuwfZwp6RNeCyx9GIyoHWb0YjgMKtnDr0X+AKw04d6D7rjvigdYNUnHK1
	 mSzOh57PyElQzzdGpS39Fh3xHRIcvyTbeDnMO0iJt+eWu/hXoVjUssCyy23GIlEUxvE0T
	 tUwXjN9qM74OFhCanrDTX7wUgWzHlwHTrsDsZtunlLp1ZX4AWtzkho8EwJWRTPY68nF7P
	 6G3Yxi42avGppLPuLL5BN7+nvB/UFkCSVnI0L3XHGU7nBJmrA1WhdE4+9zcwW8He8YDyg
	 FjJ0WXVAOt+Sf+ps3vGUjIe9qo3kubwWmr9O4j68fanhl5NIngPJttAliGiQ6ZOh+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P2vn+AKoXvtSvoKEy0CApoVS2N0AXxFYbHQG8jlpmV8=;
	b=WQhKrlSZjdElXiYj34zL5PD0Wiq8uGU2Zb4fzeeG4kZbce8cpaYPKtoJt/L6Hksxj75n
	 Gmxva2YCYqLllbyFFLuV7/ZwWv0WOCwUEuiDN8b7yrxpbr6o/1Y0kn6FpUwyoOPg9oSX8
	 iZ/7lkR90G38njgW1HWKCa/uJiIwoX9rr3mPBHiRBtXwp7hkzg0Ovn0aqZP/7wBYGyIxk
	 E1pTz3aH7jkYvkJxksJ2kj4brkVUGY1FuxZ28pYDOXLmOrkDRvVtFuUqOIhdmlcBZvQvN
	 aW30JqVddZjukWhD27rcHJL/e27+wPo+a+WZ5e3fX2xdp5XLArpiJwk9wW125Pg/PGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkB7Qa2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29202606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkB7Qa2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 863CE1F000C4;
	Fri,  1 Jan 2027 18:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829788;
	bh=P2vn+AKoXvtSvoKEy0CApoVS2N0AXxFYbHQG8jlpmV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OkB7Qa2XaeiTzFAaCcy6nYIzZRFbRfu6IkOo8r0omND1I3Fb+Sza58Vh7YJFGLPgK
	 ODIPtBMHDMxbAglmvceSSP8Cg4j03nCx1MgVQ6EIk2QxJUe65HoGUF/0+BdxaMT6Tq
	 xUHLDw53yyyh7ZLoDXn+Iv42KnABitrHWJD9i/VriKWosD7quxiakU7uHyEhdLnG46
	 OO64F2OuWd6MutBF+sWw7m11beCoFscJvOyo2e4h+b5vJUuFzuWEcV6W6fAWbm9P+x
	 /AiwICGP+bIg4cpdM0BMwGL9ECKZyoI4WB6PmLfpA//QsGvPlwmEM8FkONNMz0zdfb
	 k+TwOyVg9W34g==
Message-ID: <sashiko-outbox-294938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/5] HID: logitech-hidpp: publish delayed input after
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Geels" <dmitriy.geels@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101183517.177324-4-dmitriy.geels@gmail.com>
References: <20270101183517.177324-1-dmitriy.geels@gmail.com>
 <20270101183517.177324-4-dmitriy.geels@gmail.com>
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
Date: Fri, 01 Jan 2027 18:56:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: logitech-hidpp: m560_raw_event() errors on early reports
--

commit 3bf85a811854349bfa873951c2d75507a3afe32e
Author: Dmitriy Geels <dmitriy.geels@gmail.com>

HID: logitech-hidpp: publish delayed input after registration

This commit defers publishing hidpp->input in hidpp_connect_event() until
input_register_device() succeeds, using smp_store_release() paired with
smp_load_acquire() in wtp_raw_event() and m560_raw_event().

> diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-=
hidpp.c
> index d911f431b514b..719a53e8d8bd6 100644
> --- a/drivers/hid/hid-logitech-hidpp.c
> +++ b/drivers/hid/hid-logitech-hidpp.c

[ ... ]

> @@ -3241,8 +3242,8 @@ static int m560_raw_event(struct hid_device *hdev, =
u8 *data, int size)
>  {
>  	struct hidpp_device *hidpp =3D hid_get_drvdata(hdev);
> =20
> -	/* sanity check */
> -	if (!hidpp->input) {
> +	/* Ignore reports until hidpp_connect_event() publishes the input. */
> +	if (!smp_load_acquire(&hidpp->input)) {
>  		hid_err(hdev, "error in parameter\n");
>  		return -EINVAL;
>  	}

[Severity: Low]
Should m560_raw_event() silently return 1 here to match wtp_raw_event() and
the new comment?

Now that hidpp->input stays NULL until input_register_device() finishes in
hidpp_connect_event(), early M560 reports during connection will hit this
branch and emit un-ratelimited "error in parameter" messages.  Returning
-EINVAL also causes __hid_input_report() to bail out before
hid_report_raw_event(), skipping hidraw delivery and propagating an error
back to the DJ transport.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101183517.1773=
24-1-dmitriy.geels@gmail.com?part=3D3
