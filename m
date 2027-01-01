Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771852;
	b=iC3BZ0AmhRfYjrmJHt+/wNqQrF1l+AmkyA+ir30TDWrsWyyU5tmBlFl6Jexx5Lw8kHoh
	 zL0sAQcnJ9gxvH3zPRxZOklJ980/iD9hrQVDL1lT+gL+NmgOZCuMQHW0acAQSxiGGK0Ro
	 m9D/tz9VXW2jNwMUm/A+gR5pEZIJ50wmn9l1g82PiptA1wVtyaIrCNVjtu5Je+Sq14Wkl
	 os5jWPw9H/rykemwB6HwWC4VbxX6dAlFDzHvlDiTr6YGQKzXd67Sl2Ko1RyT/x4GsAB/Y
	 0CK4gBZfeksaPLKiM6H5WXg23vN67kq3oWQkMxuqEqf2iJ6tk0eOu9Fn/1OZnf7q+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5oXe4ukiVNlNl/v35qwwnfg7FXKFDWZWNknaYJHsmUw=;
	b=cQnj/mSj3QMEIcs59grEqXftfYrJ0pZuY38Xzv3DL6DN65bN75zUjgRVMgAPrx7eeCLm
	 DdD5nFhwxegzr8GMjId7bbT/q0rR+X1hoyVzLuJuqWl+IibibHZQ9Jv4RQBWrPiVfkM9v
	 1gKashgPrrvCcX7EbnHYNpWOju7qvABEozXRMvnXbR7fcRiKBtVEbk+mRG7atklSNH/at
	 MqwLu3TopkMG27txhxQ1XYIEfZ6RMAL/tGoUyjZAPwxUjWefCgnXkP7115tLwqb1I4FqB
	 WOUt6hJCKAAOjYNl4a0/6u6ngumyCl1Fe42Z6IrRyFOmgB74Ije/dDQp0Afmfm1P9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/oUCeyV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38387606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 02:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/oUCeyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D0C1F000C4;
	Fri,  1 Jan 2027 02:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798771851;
	bh=5oXe4ukiVNlNl/v35qwwnfg7FXKFDWZWNknaYJHsmUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P/oUCeyVCIs18+E1IzQjflrEX6WPsbICiEUfvHxQ4k/Af3G/lGRJyl4Ci3tQdNU4T
	 SNVQyD2VEndkp0vt2Kc2uwYyQwqE+/nr4+gNruMbUVjuIknp+w2dVocs94tmgOBTPA
	 x24vhxZ+U/M3ftTgHYtTEHFPUVLkdFkUCNQmdXcD84gncnbUxKcX2Cr2a14v6BG2bG
	 yyIggDSNsPC33ZiJbLRhe1wM/7wGoYtE4kS2kU2O2QRK+T1a19whUCP1YSbYNFQInr
	 zmK0/AKgsk2rimXVfIxuMlt5hgWgzkxA+FMIFmvXMHHCV1ngB7wwQ2IFNLzYRs+d0v
	 ofclMHX/a8H2w==
Message-ID: <sashiko-outbox-294479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: logitech-hidpp: Add USB ID for the Logitech G304
 Wireless Mouse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Li" <limiao870622@163.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101024358.31174-1-limiao870622@163.com>
References: <20270101024358.31174-1-limiao870622@163.com>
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
Date: Fri, 01 Jan 2027 02:50:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: logitech-hidpp: dead direct USB entry using wireless
  WPID 0x4074
--

commit ee0a5da43296843d349bb76a44c64a968dd52a10
Author: Miao Li <limiao@kylinos.cn>

HID: logitech-hidpp: Add USB ID for the Logitech G304 Wireless Mouse

This commit adds a HID_USB_DEVICE() entry for Logitech product ID 0x4074
to hidpp_devices[] in drivers/hid/hid-logitech-hidpp.c.

> diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-=
hidpp.c
> index 573ba7055a0c9..04402615ab5cf 100644
> --- a/drivers/hid/hid-logitech-hidpp.c
> +++ b/drivers/hid/hid-logitech-hidpp.c
> @@ -4931,6 +4931,8 @@ static const struct hid_device_id hidpp_devices[] =
=3D {
> =20
>  	{ L27MHZ_DEVICE(HID_ANY_ID) },
> =20
> +	{ /* Logitech G304 Wireless Gaming Mouse over USB */
> +	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, 0x4074) },

[Severity: Medium]
Can this HID_USB_DEVICE() entry for 0x4074 ever match?

The Logitech G304 is a wireless-only mouse and 0x4074 is its eQUAD
wireless product ID, not a direct USB PID.  When connected through its
Lightspeed receiver, logi_dj_recv_add_djhid_device() creates the child
hid_device with HID_GROUP_LOGITECH_DJ_DEVICE.

Because hid_match_id() scans hidpp_devices[] linearly, that child device
already matches the earlier LDJ_DEVICE(HID_ANY_ID) entry.  This new entry
is unreachable and only adds a spurious direct-USB modalias for 046d:4074.

If an unsupported Lightspeed receiver variant needs support, its receiver
USB PID belongs in logi_dj_receivers[] in drivers/hid/hid-logitech-dj.c;
if G304-specific quirks are needed, an LDJ_DEVICE(0x4074) entry with
driver_data would need to be placed before LDJ_DEVICE(HID_ANY_ID).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101024358.3117=
4-1-limiao870622@163.com?part=3D1
