Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798339295;
	b=KZON6h2+CH8SAkZSi0lKcs0wnRTbn+G1ofRN5sWL/EqvnodeuniRwR/UwPoTQ1PGuEfn
	 etJwVTh5fjqO9VnJQoM3YeeAaCP4O3P0BA3JhyAtUsiBfLIb0XYlmf1z+jp4kMYmClAjD
	 2afUc/Tx9SI+5Rz3onrjNnr9JDw/SWhzm5JNJE94Eoh5iM6+0/uhcgPiuOwdXqAVWc2fP
	 SujAW6HUQ8Tz3VQ3uc4t9v6+NsZLlD0o1T2FwPBXv/dnbkZG8khdanX4jBcp7Wl8R4v2d
	 4KGSOJAKtADGPr6pMfGsLmk48YKeGb5WeCyJwCje4ZM1ZvWH7vcutJBIuB6EqaFh+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798339295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iNJVkpPCdesH0VN+W/kZPugZGgPTicBf2r08WSa7oqA=;
	b=xzvKvKVySOpkSrNsnkFHr+wH1+Cnr0DTVqmtiLDWdVTDRIOuu1TVS37CPuq7IHtqQOXr
	 5+/I3+7jYhzSQTzzcn5hNolYZPJ8bpqnlLVFzIad0VlpeJzuZYQudiLH5+wh0LLLrryc2
	 fPVhEfX8sSOrO8HPksBt93blA+xf9HCuhqEqsjuUK/pcszuWi5kD5R3MoUWB3rC+8TTF2
	 5K0BcBOangVtusX83UC79tF4W8AmGjYkgh2eqhOyWsDNBWhvCYXJCh/TKlQnkn84LU33e
	 dyuzKDz/2prOyyK6Qtkf17lfhggqmhpa6qig3mfec/u0o8N5Okr4WuVBxj25W8di+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdSOFkla;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D44606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 02:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdSOFkla
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72221F000D9;
	Sun, 27 Dec 2026 02:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798339295;
	bh=iNJVkpPCdesH0VN+W/kZPugZGgPTicBf2r08WSa7oqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bdSOFklah+Vuo1iE10HQvObGxIu5YajMu4KLbmO7+E3i58lh9HeVM7dSZazI9IwUk
	 nUe+7eqUS3UA/dPlAGyL5qcU2r+x7B6yKpaYqfxZqJHjXUCCp2ZMD5b2hTtZTUQKSI
	 pt1xptU8lgroetzHyQyem7Bs8Vv2LhOxSL6HnhpzFfqQFcT8tvc5wG4BOfGFExCJ26
	 6G9iCSVatoLbcxEU9U3+vYEMu2pyCSVyi5tE0QUG7ZEjTCoMTZKX/f1rHsTU89MU0p
	 4ZeWIMeRgf/syrz4JYViRpMs8VEbYep83FH233huGaj/b2gNEYJxXWD8zWJdziYtoP
	 xlomLfC6TWnZQ==
Message-ID: <sashiko-outbox-289336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: xpad - stop output URB on probe error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Murilo Scolari" <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
References: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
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
Date: Sun, 27 Dec 2026 02:41:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] Input: xpad: duplicate xpad_stop_output() call on XTYPE_XBOX360W
  probe error
- [Low] Input: xpad: commit message inaccurately cites
  xpad_start_input() failure
- [Low] Input: xpad: Fixes trailer cites wrong commit instead of
  4994cd8dadcf
--

commit cffb3ed409b8435c362d1795c54eed507873e322
Author: Murilo Scolari <murilo.v.scolari@gmail.com>

> Input: xpad - stop output URB on probe error path
>
> If xpad_init_input() fails after xpad_led_probe() has run (for instance,
> when input_register_device() or xpad_start_input() fails),
> xpad_led_probe() and xpad_led_disconnect() may have submitted
> xpad->irq_out to configure or turn off the controller LED.

[Severity: Low]
Does xpad_init_input() ever call xpad_start_input()?  After
xpad_led_probe(), input_register_device() is the only remaining fallible
step in xpad_init_input(), so mentioning xpad_start_input() here is
inaccurate.

> However, the err_deinit_output error path in xpad_probe() jumps directly
> to xpad_deinit_output() without calling xpad_stop_output() first, freeing
> xpad->irq_out, xpad->odata, and xpad while the output URB can still be in
> flight.
>
> Call xpad_stop_output(xpad) before xpad_deinit_output(xpad) in
> xpad_probe()'s error path, matching xpad_disconnect().
>
> Fixes: 4220f7db1e42 ("Input: xpad - workaround dead irq_out after suspend=
/ resume")
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>

[Severity: Low]
Should this Fixes tag point to 4994cd8dadcf ("Input: xpad - add support
for leds on xbox 360 pad") instead?

Commit 4220f7db1e42 ("Input: xpad - workaround dead irq_out after
suspend/ resume") did not introduce this bug; the earlier commit added
xpad_led_probe() and wired the input_register_device() failure path
directly to xpad_deinit_output().

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 13a584893c5e6..1c3d4192fd2e3 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -2233,6 +2233,7 @@ static int xpad_probe(struct usb_interface *intf, c=
onst struct usb_device_id *id
>  	return 0;
> =20
>  err_deinit_output:
> +	xpad_stop_output(xpad);
>  	xpad_deinit_output(xpad);
>  err_free_in_urb:
>  	usb_free_urb(xpad->irq_in);

[Severity: Low]
Can the xpad_stop_output(xpad) call in the XTYPE_XBOX360W error branch of
xpad_probe() be removed now?

drivers/input/joystick/xpad.c:xpad_probe() {
    ...
	if (xpad->xtype =3D=3D XTYPE_XBOX360W) {
		...
		error =3D xpad360w_start_input(xpad);
		if (error) {
			xpad_deinit_input(xpad);
			xpad_stop_output(xpad);
			goto err_deinit_output;
		}
    ...
}

With xpad_stop_output(xpad) added under err_deinit_output, that branch
now calls it twice back-to-back when xpad360w_start_input() fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227023030.2633=
89-1-murilo.v.scolari@gmail.com?part=3D1
