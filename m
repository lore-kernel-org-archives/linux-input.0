Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764202;
	b=EeQe2UcltoJlPG3duM7Q24Wl8imgBjMzJ9sCD1bwCBf2pwPVwIJVAlJPvQa0ISLXMq4f
	 XSiMBwcXcaJ9Op4ikdpYB4ioYI6twiW2b6XeUt8DmfGS83nDdxfpu5so0kVyEn5wKMpmb
	 Kyr5jzcsARh+FAkz1NGmgftmHXZJyB5bkQ05bDWrWVYaTUNQMPq9dInWDcPzCPPdt1kXR
	 kJv/EO9SEG0ua1e9xU02Z9x0+tr97vUHoDN/010oEUTg4aWenQl+6lp6YerqYZ+78zLYR
	 ToSZewmfA+8LTApIJgJ0nLOq6vmIEFI4od0NNKOo1btceip2Rvlmqq5Wa+5QAPDF5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AshEEsNcOWToWMk7ah/A/Wl15PjB7BVrDXC0hsewgxA=;
	b=0m8Cu4+ElS9o3j398w9Fclwy0gq6NbJJCHBW1C15AdJ9v0dMzfeeWg64SKHL/LBcvVPn
	 +jJAbHlJzeTAy98Mxk4J2N/L7ubI0496Wf4TfDoTw/1illG/trWiBg2ob+idEWxyJCict
	 l31wwJ5Axx9edrbBSuK+AhYgFLa/82U7jVf9CRotQQR9NhS6+9u66hGNdrjZGUlwHmgZY
	 8bPqBmboRg02mgrh/BL9eQV0w8fN4ETwBd9WZD3qRrmWMmlaNWj/BIhOo6ngBz9FsdyX3
	 dR5045qkWQ8BE/IvrqSb0FK2OLcIeWvriWr32XD8YqtJ/Dy40qX3LS9H+TnSqQtAp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6Ce4qpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D622606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 00:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6Ce4qpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD6C1F000D0;
	Fri,  1 Jan 2027 00:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764201;
	bh=AshEEsNcOWToWMk7ah/A/Wl15PjB7BVrDXC0hsewgxA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g6Ce4qpwq5P5uGr91uFgjsqeVetWvUw+LPUxHbyvLh3yUx0kJzQ7+avh5MWo2dsSB
	 hS7Ne8rr4nKlYCR4zaTTMM6ePAQ+F2zjSk341vczze0832cwdGIOQrpmf2xz+WzZos
	 vhqIfs/h3U8gMPAq4yPsnaWHS9Z3FmBuAmNNK03HuZPvTqrkcMRHn7CO+WUbmHEVW5
	 XZ+WbohMMk7I4q5enlDP2/2wqTV4FWG8fH8Zf3Y+g3iNEPFPWSYp6LJAWv91MCIF/Y
	 Zw/cYHQMqTu4ZM8M0Ro3fyc4GdCHzLhIWkW6Z10DG4yy2NcDKgarsjNXih/oURmx/J
	 aEC2IZEb3DvBw==
Message-ID: <sashiko-outbox-294400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: asus: Don't take a runtime PM reference in the
 reset_resume handshake
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101-hid-asus-reset-resume-v1-1-6f38fd933980@gmail.com>
References: <20270101-hid-asus-reset-resume-v1-1-6f38fd933980@gmail.com>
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
Date: Fri, 01 Jan 2027 00:43:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: asus_probe() initializes reports after hid_hw_power()
  failure
--

commit b4ad1f431e8b8b2396ce378aef62e7359c658adf
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

HID: asus: Don't take a runtime PM reference in the reset_resume handshake

This commit splits asus_kbd_set_report() so the handshake helper
asus_kbd_init() assumes the device is already active instead of taking a
runtime PM reference during ->reset_resume().  It moves the
hid_hw_power() reference around asus_initialize_reports() in
asus_probe().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df54003..5d1fc9b0b6399 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1702,8 +1714,14 @@ static int asus_probe(struct hid_device *hdev, con=
st struct hid_device_id *id)
>  		return ret;
>  	}
> =20
> -	if (!drvdata->tp)
> +	if (!drvdata->tp) {
> +		/* The device may be autosuspended if hid-asus was bound late */
> +		int pm =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +
>  		asus_initialize_reports(hdev);
> +		if (pm >=3D 0)
> +			hid_hw_power(hdev, PM_HINT_NORMAL);
> +	}

[Severity: Low]
Should asus_initialize_reports() be skipped when hid_hw_power() fails?

If usb_autopm_get_interface() fails to resume the interface during late
binding, the device may still be suspended, violating
asus_kbd_set_report_active()'s precondition.  Continuing anyway sends
doomed control transfers and logs misleading handshake errors.

Gating asus_initialize_reports() on pm >=3D 0 and warning on failure would
avoid that and match the previous behavior in asus_kbd_set_report().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-hid-asus-r=
eset-resume-v1-1-6f38fd933980@gmail.com?part=3D1
