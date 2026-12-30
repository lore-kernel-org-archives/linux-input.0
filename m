Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646204;
	b=ZC0yY9BlwrCIOqtn0dREZZi7N9lbUG9d/tm7cFXjiUDCQ/OdMghkjbj07gN24ZYZpXD4
	 3oyIFi56J3xRuxhfXvVRCeTu99k2bS4vyxPAnvxfJpmTDFanIG6bYud9c4dYT0aHAMQo8
	 M1bpf7Ta9PWry1SyOmAc27ztxcxQifCFv2kVl3Uzy87KwHK42Ti9npM+Cj5lkUb1H3m8V
	 fHXjwbqGHXGlqEhzMGet0tRTih+Tjck3gzQ2/L1606vo6XbjG0g2bEuOKA/xG9nnYm6OJ
	 dgAjdqlBnU5CvNX88BDmAwc0JKEI8oXCgKu32oZEIt76PKBKp7pDXGwV7v9LzucYMew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OUHdyRPQWtoyk/RCxWkx5UTQ1dbEvL0dEEBBOytIy00=;
	b=bG9k4Q/s922EpRgBqOyqfFll090rk4QDDOI+fy1rwcZr/SEpGaXKeXsDiqgk2PLOjv9P
	 UaHBMi1XaTd9Fe0WWUNCHnanMbUWO+2K/rdJV9m8m2rOiMQ7wAnzderBBt6gw5Bt+uTPQ
	 bnrnXXo93w4sUCCM3OdcdvoSd+S+Lk4zYPHWkp4S3uFVgHg+WXzAxtXOEX/6aZKIi0aFN
	 I8pJZDVVJNTKZPJVb9fDq6WDcEbFn1k5y4I/B/9BCwJ/UYo6NGaLGISpDoiP3MbaWeR7Z
	 rikRXYjy/1wI47wO4uXSFrVNtkcdd4Q+fKO76yAJJBd08AGhpLHORAm5DZ8JkbM6mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiaop7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D56606A683
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 15:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiaop7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EAC61F000D9;
	Wed, 30 Dec 2026 15:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646203;
	bh=OUHdyRPQWtoyk/RCxWkx5UTQ1dbEvL0dEEBBOytIy00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQiaop7qq8KcE6PF4ObbSKsi4hJAMjaIpO1N3OmJDPOVT5yi0F2pdR18zC//6vCDy
	 CIrB0RjRvvGclmS2vhvQxDWHyFYY32JsN6s/FXn5iJ3P6IZcFr1VY2JZcTEk5tU0ZW
	 lb+elGgYvnWQOZKjMz9zXce+jUQyQOUHn6OfGeFtC3dTPniIZsQyrJkWGmNOtS5yek
	 viw4WN6XWLcNTqa9VUxdP9anjdT1DPk/jkagf48poljKAnRFJKx1I+tP2V+aWQOcwz
	 mUbxsvQ4yoY/a8i6paYSgGp/Y8bm7NcK6/jNaf/Kbqb/wKejIBMw2a6FdQSh57Lnya
	 04Tw1G6gun4iA==
Message-ID: <sashiko-outbox-293036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: i2c-hid: add ELAN2514 quirk and salvage
 misaligned input reports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nitya Naman" <me@ciderboi.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230154726.15998-1-me@ciderboi.xyz>
References: <20261228113017.14200-1-me@ciderboi.xyz>
 <20261230154726.15998-1-me@ciderboi.xyz>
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
Date: Wed, 30 Dec 2026 15:56:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: i2c-hid: UAF/race on report_enum in
  i2c_hid_input_report_valid()
- [Medium] HID: i2c-hid: ELAN2514 salvage quirk duplicates ACPI
  IRQ-routing fix
--

commit d985cbfb4ef0b9978f96e199c93f8cf9104c12e3
Author: Nitya Naman <me@ciderboi.xyz>

HID: i2c-hid: add ELAN2514 quirk and salvage misaligned input reports

This commit adds I2C_HID_QUIRK_SALVAGE_MISALIGNED for ELAN 04F3:4428 and
04F3:442A touchscreens to scan past leading 0xff filler bytes in input
transfers and relocate reports that match an input report descriptor length.

> diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c=
-hid-core.c
> index bf54c610281ff..2242166093e17 100644
> --- a/drivers/hid/i2c-hid/i2c-hid-core.c
> +++ b/drivers/hid/i2c-hid/i2c-hid-core.c

[ ... ]

> @@ -153,6 +154,22 @@ static const struct i2c_hid_quirks {
>  	{ USB_VENDOR_ID_ELAN, HID_ANY_ID,
>  		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
>  		 I2C_HID_QUIRK_BOGUS_IRQ },
> +	/*
> +	 * ELAN2514 touchscreen / MPP pen digitizer on HP OmniBook X Flip 14
> +	 * (04F3:4428) and sibling 04F3:442A: the device raises its level IRQ
> +	 * before report data is ready, so the read clocks out 0xff filler
> +	 * with the real report starting at a non-zero offset. Salvage those
> +	 * reports instead of dropping them. These must follow the generic
> +	 * ELAN entry above so the more specific entries take precedence.
> +	 */
> +	{ USB_VENDOR_ID_ELAN, 0x4428,
> +		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
> +		 I2C_HID_QUIRK_BOGUS_IRQ |
> +		 I2C_HID_QUIRK_SALVAGE_MISALIGNED },
> +	{ USB_VENDOR_ID_ELAN, 0x442A,
> +		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
> +		 I2C_HID_QUIRK_BOGUS_IRQ |
> +		 I2C_HID_QUIRK_SALVAGE_MISALIGNED },
>  	{ I2C_VENDOR_ID_GOODIX, I2C_DEVICE_ID_GOODIX_0D42,
>  		 I2C_HID_QUIRK_DELAY_WAKEUP_AFTER_RESUME },
>  	{ I2C_VENDOR_ID_BLTP, I2C_PRODUCT_ID_BLTP7853,

[Severity: Medium]
Is this salvage quirk still needed now that commit ebe5e0101995
("HID: i2c-hid-acpi: restore touchscreen IRQ routing on HP OmniBook Flip
laptops") is in the tree?

That commit already covers ELAN2514 on the HP OmniBook X Flip 14 (board
8D9F) and sibling boards in drivers/hid/i2c-hid/i2c-hid-acpi.c.  The 0xffff
reads and shifted frames such as 0x1bff (7167) were caused by the firmware
PTPL._ON method clearing PADCFG0.GPIROUTIOXAPIC rather than the controller
raising its IRQ early, and restoring the routing before reset eliminates
the shifted frames.  Applying I2C_HID_QUIRK_SALVAGE_MISALIGNED globally to
04F3:4428 and 04F3:442A duplicates that fix and enables heuristic frame
rewriting on all boards carrying those IDs.

> @@ -529,6 +546,28 @@ static int i2c_hid_finish_hwreset(struct i2c_hid *ih=
id)
>  	return ret;
>  }
> =20
> +static int i2c_hid_get_report_length(struct hid_report *report);
> +
> +static bool i2c_hid_input_report_valid(struct i2c_hid *ihid, const u8 *b=
uf,
> +				       u16 len)
> +{
> +	struct hid_report_enum *renum =3D &ihid->hid->report_enum[HID_INPUT_REP=
ORT];
> +	struct hid_report *report;
> +	u8 report_id =3D 0;
> +
> +	if (len < sizeof(__le16) + renum->numbered)
> +		return false;
> +
> +	if (renum->numbered)
> +		report_id =3D buf[sizeof(__le16)];
> +
> +	report =3D renum->report_id_hash[report_id];
> +	if (!report)
> +		return false;
> +
> +	return len =3D=3D i2c_hid_get_report_length(report);
> +}
> +
>  static void i2c_hid_get_input(struct i2c_hid *ihid)
>  {

[ ... ]

> +	if ((ihid->quirks & I2C_HID_QUIRK_SALVAGE_MISALIGNED) &&
> +	    ihid->inbuf[0] =3D=3D 0xff &&
> +	    !(ret_size <=3D size &&
> +	      i2c_hid_input_report_valid(ihid, ihid->inbuf, ret_size))) {

[Severity: High]
Can i2c_hid_input_report_valid() hit a use-after-free on struct hid_report
by accessing ihid->hid->report_enum without holding driver_input_lock?

i2c_hid_core_register_hid() enables client->irq before hid_add_device(),
and neither i2c_hid_stop() nor i2c_hid_close() disables or synchronizes
the IRQ.  Previously, i2c_hid_get_input() only reached hid->report_enum
through hid_safe_input_report() -> __hid_input_report(), which takes
down_trylock(&hid->driver_input_lock) and checks hid->driver.

When a HID driver unbinds (or reprobes via HID-BPF), hid_close_report()
frees every struct hid_report before clearing report_enum with memset():

CPU0                                CPU1
hid_device_remove()                 i2c_hid_irq()
  down(&hdev->driver_input_lock)      i2c_hid_get_input()
  hid_close_report()                    i2c_hid_input_report_valid()
    hid_free_report(report)               report =3D report_id_hash[id]
      kfree(report)                       i2c_hid_get_report_length(...)
                                            report->size  <-- use-after-free
    memset(report_enum, 0, ...)

Concurrently with hid_open_report(), the double read of renum->numbered
can also observe 0 in the length check and 1 at buf[sizeof(__le16)],
reading 1 byte past ihid->inbuf when off =3D=3D size - 2 and len =3D=3D 2.
hid_register_report() also publishes report into report_id_hash[] with
report->size =3D=3D 0 and without a write barrier after setting report->dev=
ice,
risking unsigned underflow in i2c_hid_get_report_length() or a NULL pointer
dereference on weakly ordered architectures.

Guarding the salvage path with down_trylock(&ihid->hid->driver_input_lock)
(not blocking down(), since i2c_hid_start() calls disable_irq() while
holding driver_input_lock) and checking ihid->hid->driver would serialize
this with hid_open_report() and hid_close_report().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230154726.1599=
8-1-me@ciderboi.xyz?part=3D1
