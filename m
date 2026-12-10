Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934597;
	b=E2UqAaNIqlHEOzTOyl7Le5e//5u9jHWggKMZUed545zFyp4HO0PmVCdsYkXnvOyWLd1R
	 MiLw4ZE5H45egun+s4uNn/34GIct+G85c4bEUYLD/hGctFWiFBsnXUYgvelWdA3XcAjHp
	 2asDRw6AkeENenEEjXnNCpV/1jQ7y5YC4SBO/NX4SiFK1GXlMF2NevnL3XltiAThXVYDn
	 DGTQOp0xgejNh5Lgu+2dY1bl4l8/4xlsqoQbnkEjx7Z+ryhy3HvBVvwZraYLV+FU/c8v3
	 KjYvQ6Pl9KKbmgf62MM+5X1+BN20C3WCUlRTMDHEfnM0aFGh7Zlcamgt/6eEzdwmiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BU3+4TPalnA/ybOz5eEsjthMdkqae2eFm7iZKHpDbCg=;
	b=BGnd0/p3IJOxz83Q68VEeLEgL6czkyeh55hrFdRT1LuNRc/plSW0RivPWhpkYGsGTwgC
	 ahiUVSSFiCb/hJeEUe2eLwIZIZfr6D9DZ6BTT+KT6sGuom+001qymYLWvqefPt2fRXMsG
	 Ku1Lurwe1/2y+srFcddDhVuAdA0hUAW5PrzhkroGZ7Uz/okW0hUa74gGU4et5jvPJyHjP
	 /XoO1cSvHxEFI42NRUKHBtuKNGVswTyymn43GGabsbYV+1IFC80G5diwO4Zr6rvpg9C3D
	 A4yej31kRWO2kAbzx1y0ZfrIZquucYmO9CS6ES/X5dKcjqZcPswn8hHs3OzScbJyvkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLeWirGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF0A606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 20:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLeWirGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42421F0092B;
	Thu, 10 Dec 2026 20:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934597;
	bh=BU3+4TPalnA/ybOz5eEsjthMdkqae2eFm7iZKHpDbCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLeWirGOVceNsTpK5z1C1I2zDNvrKYj2AUVZRCLut+CaL6K6CJ2ZUei0zBVv6n51J
	 fOiU4N24iBmNbfABCQOvB7tGmOAY9zxVvhDDkZs0T1BLQwbre9wFAEkX75UqOFbug8
	 0BmDDANwWl6t15r9Ld3yyKOkAHe95BhUcsHdBW3wFtFPU8qKU8nhcQRc7cczQ6FM3Y
	 Il5DIIk/2nHrWbPnGFR1E7Tj01pgktz8+tMOhMjv7e7mikSXUo8F1W1NB0XhaTPTZ0
	 WdSj/nFwP56e5Jm4puzZV1IR+MwsvqgLApvgTMtZjR/gUXJoGOGxDUZAcw/R4d6dAT
	 W3yECm3Nmj7Vw==
Message-ID: <sashiko-outbox-262029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 01/10] HID: core: Protect hid->inputs traversal in
 hid_check_keys_pressed()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261210201714.3623433-2-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
 <20261210201714.3623433-2-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:29:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: core: hid_check_keys_pressed() clears HID_KEYS_PRESSED
  on lock contention
--

commit d92705f3e1a4b273c64507af9e41a4624c8abb47
Author: Lee Jones <lee@kernel.org>

HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()

This commit guards hid_check_keys_pressed() with down_trylock() on
hid->driver_input_lock to prevent racing with hidinput_disconnect() during
driver unbind or device removal.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 4a47deb9d833f..87f0fc4c55142 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -3218,18 +3218,26 @@ EXPORT_SYMBOL_GPL(hid_unregister_driver);
>  int hid_check_keys_pressed(struct hid_device *hid)
>  {
>  	struct hid_input *hidinput;
> +	int ret =3D 0;
>  	int i;
> =20
> -	if (!(hid->claimed & HID_CLAIMED_INPUT))
> +	if (down_trylock(&hid->driver_input_lock))
>  		return 0;

[Severity: Medium]
Can returning 0 on down_trylock() failure falsely clear HID_KEYS_PRESSED
while a key is held down?

hid_irq_in() in drivers/hid/usbhid/hid-core.c clears HID_KEYS_PRESSED
whenever hid_check_keys_pressed() returns 0.  If hid->driver_input_lock is
contended (for example, held by hid_ctrl() or handed to a queued waiter
when hid_safe_input_report() calls up()), down_trylock() fails.

With HID_KEYS_PRESSED cleared while a key remains pressed, hid_suspend()
can autosuspend the USB keyboard and lose the key-release event, leaving
the key stuck repeating.

Returning -EBUSY on lock contention (matching __hid_input_report()) and
leaving HID_KEYS_PRESSED unchanged in hid_irq_in() on negative returns
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201714.3623=
433-1-lee@kernel.org?part=3D1
