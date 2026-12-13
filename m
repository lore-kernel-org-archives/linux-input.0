Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135462;
	b=PpUBYlHS91ImwqOxX4aztVR+GCiNeLSJY9vyTgMXoR+V3Zl0KmfoonC4LEI+3rOLbDkr
	 8f62ESFbn7jxaU/GUjTwLvLktbG3muxEPK9HEQUwIbv/7rYXgHkw60w362wT2IhI+HTcB
	 Pm/43UMntO2d7vcD9F5OwbuHt5GOx+bxMlCNDOxAfnoFiMVQAyPkyKQGYPIg0T1jA4UjR
	 GpLxx2Fv/7Icvg+VNiXhhHfKE33WDpmap5TZl5D0MFiSq8KLQ7jATE3nnCU9dVL3wYyeR
	 CwK7lG7E9ASqGsNz7dAuuPfi3XXigBs8XnJBI9TAZzhHAgqrJ9TbsyHpmKlegCePA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aNz/twOwkRtCMVt5d1xja9wi8fAuDCeQleOzjL8VDD8=;
	b=u6ekLtoakHZSuOqaiVRVydjy4icFKUixaRTxQOYPm+3t429WcNiGyuKfsKjAncOXSM4v
	 XrKTMNKxPV25lrSoYgoCzRfIcD6u9X9Rw1nKtgV29+YuoUlCiNWhWwIyOyLqE13AbQ6TN
	 8u76ohj9Tx2amEJkx9DweYEH/Xf8uEFztKkvCX9TKeLocmFmdQ1Xo9UwTXvJNePcLf8Pa
	 uJL7Xzcf9ZHRv5r+phzw5Agy5g2rXDTnjpeNzuMg63WxJvgiYIusQ5uUMcVJKC4BJaF7+
	 AjZUd37aqa0NHrWKw54KmrKxAVse1s9kB9fzIK8mXZkpkiOutrBPABmXoI+ON2oi6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZuZGbai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F6C60A262B
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 04:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZuZGbai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427321F01574;
	Sun, 13 Dec 2026 04:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135462;
	bh=aNz/twOwkRtCMVt5d1xja9wi8fAuDCeQleOzjL8VDD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZuZGbai0AjQ9lu3dJ+6RMiyQem5RtB+ZCWnn1tz5QAGjzSV2VIYqxAn6gHPNO7Rg
	 wQTvN9sEvrMePjadOWox2LZVYXyHg5XJv0q5IF5jPP5kjrULApdmBflCX04trb49K8
	 eG8VjDwbPag1BNaV/0+WrSu7pt5DqaIhxZMkhr8a8iMr/J+NgWz6negcprYVAOe2Rf
	 L1YV0AKaS2htJXGnGnZFpLOX73x6iVc4XDESXkRKnszEIV71MdoAD+DSu8uYvik7Xi
	 GoJpeDZIRUXnhxHmdedR81KMLKDVtN4WMd4fDHi3CD8HeqNeK26ZVWurApHewind62
	 Vv5z3WQHdn6BQ==
Message-ID: <sashiko-outbox-266269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: flydigi: add Apex 6
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mirian Shilakadze" <mirian@msh.ge>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213040946.80995-3-mirian@msh.ge>
References: <20261213040946.80995-1-mirian@msh.ge>
 <20261213040946.80995-3-mirian@msh.ge>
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
Date: Sun, 13 Dec 2026 04:17:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: flydigi: flydigi_request_work() submits URBs during USB
  suspend
--

commit 26288a64cc28e7b858a43cf2e57150a1d792c40f
Author: Mirian Shilakadze <mirian@msh.ge>

HID: flydigi: add Apex 6

This commit adds the USB device ID for the Flydigi Apex 6 controller to
hid-flydigi and updates the Kconfig help text accordingly.

> diff --git a/drivers/hid/hid-flydigi.c b/drivers/hid/hid-flydigi.c
> index 687170ff4c286..5e812cd7d0a30 100644
> --- a/drivers/hid/hid-flydigi.c
> +++ b/drivers/hid/hid-flydigi.c
> @@ -535,6 +535,7 @@ static void flydigi_remove(struct hid_device *hdev)
> =20
>  static const struct hid_device_id flydigi_devices[] =3D {
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX5) },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX6) },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(hid, flydigi_devices);

[Severity: Medium]
Can flydigi_request_work() keep submitting interrupt URBs for Apex 6 devices
during and after USB suspend?

flydigi_driver (commit "HID: flydigi: add driver for Apex 5") has no
.suspend, .resume, or .reset_resume callbacks, so drvdata->work stays active
on system_dfl_wq across USB suspend.  Because usbhid_output_report() calls
usb_interrupt_msg() without a runtime PM reference, hid_suspend() misses it.

During suspend, flydigi_request_work() can submit URBs after
usb_suspend_interface() runs and before usb_suspend_both() clears
udev->can_submit.  While autosuspended, it keeps firing every 1.5s or 30s,
allocating report buffers that fail with -EHOSTUNREACH.

Adding .suspend to pause drvdata->work with disable_delayed_work_sync(), and
.resume/.reset_resume to restart it with enable_delayed_work() and
queue_delayed_work(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213040946.8099=
5-1-mirian@msh.ge?part=3D2
