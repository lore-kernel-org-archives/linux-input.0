Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114013;
	b=5pzP9DgS8yYFTJGfABR0kQ+vCQCc5lq/CfKsh2n1kuj2mb0+aXSX3y07eOyhlOy/fgZT
	 mqTAasX7gGziAFyUXR5SEmxAIFkqAaiAmU8YzCv2zsssIxz02ll5v30dsnszOozgPIZzt
	 Z5wdO8jcryxpeZun2Rj1NtS5m075xGjlCwGDvM2ZFq5MUuhy63uMAf5+vMvsdOKpz46Ku
	 +U6uDDNaOXDc/yCDXyOdk2gXmjndYbYmF5/IQmRc6ecgOeeCAFNPfPv7uXRaRpCwk+MSs
	 uR5QsFCWRwr9dOBxjoVAq4BvEA9lXkDhC5qxtBjxC9y/puKiF+rk03ZX0VX9Q55Eocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V4CoXj+VQ5vUrByAPJK05S679U2SdtDj2t2HueX9ma8=;
	b=aHdOBCD+5GL2K8agjHIpG93qesUzy7nXYjwOuMSk3EEDV2R4oK/p2953WrQlSyL74vfQ
	 0FRPGYHLmBDcq0XM6IkKTZ5u1PR1BivQyGHtSIOD27O4W0kbQA4lPtbARS/OOWJv4iXz2
	 pzszno0v6rJgmHteS4vE5UgYKFZT83X+yUPtAKtHqb+7QygKmHAw5mBfeLF7cuhewdAdH
	 w5xaXOgvqGk/rtDWz1SgC2k3/kEBD5ku53f6rXnKKun5OxY+eZMair8EcFqU597stst59
	 s13+wFLykfZ+SBy91h3xP0jtcAASwPDV7W8Dw4JPqdcxisvpCbXCnUDYqirA5q+70tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsP7HaDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8511606A31A;
	Sat, 12 Dec 2026 22:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsP7HaDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708341F00936;
	Sat, 12 Dec 2026 22:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114013;
	bh=V4CoXj+VQ5vUrByAPJK05S679U2SdtDj2t2HueX9ma8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hsP7HaDa3LzTs6aStPEqAu8815xSAOho4wZqob/4Cd+HjTdSobNiHwgdKNGXP2yZJ
	 X9Vsdd8SVsBirV3BdpDjdPe+/+Av/acto8n/dQ2ev7G4yEMtlhPB4J1GEpIHvtdipv
	 ecj6xxDCm0UyqHXMpGioBVuSYRs80mxWCVu6lom9kWjziCAG/w/vmgvNLLjrry/gP3
	 tkKlnlPKbaiWDC6NqZ1aEF12NdCOJqeO+GmW4tTGkkIIYjXvf9l92BXc3MfWMUrIEO
	 tBJ666MKdLZ3RHZjRIs/tS9I+pZS42YGfk4loFT79hXWXkra61z1HFYE/viuhCdaN0
	 XjbtquW8+q8Cg==
Message-ID: <sashiko-outbox-266080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/16] HID: ft260: i2c: abort in-flight transfers
 with STOP before reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-13-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-13-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:20:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: ft260: ft260_i2c_abort() resets on EP0 before Interrupt
  OUT STOP completes
- [Low] HID: ft260: missing Fixes trailers for reset-without-STOP bug
  fix
--

commit 946233de4902c2cc9ec4ad8d804cfefa5ec1bfb9
Author: Michael Zaidman <michael.zaidman@gmail.com>

> HID: ft260: i2c: abort in-flight transfers with STOP before reset
>
> A transfer that ends without STOP leaves the FT260 I2C controller
> with BUS_BUSY set. I2C reset (AN_394 section 4.4.15) restarts the
> master but, with the driver still bound, status stays 0x60
> (CTRL_IDLE | BUS_BUSY) even when SCL and SDA are pulled up. The
> next START then fails with 0x72 (arbitration lost + error) and
> further resets do not recover; only a USB replug did.
>
> Add ft260_i2c_abort(): a STOP-only write (flag 0x04, zero payload)
> then FT260_SET_I2C_RESET. Use it wherever the host tears down an
> open transaction:
>
>   - read wait timeout
>   - read status check failure after the HID report arrived
>   - write status poll failure after the report was sent
>   - SMBus block read with an invalid count (count phase has no STOP)
>
> Leave ft260_i2c_reset() alone for HID output failure (the request
> may never have reached the controller), sysfs i2c_reset, and probe.
>
> Tested on a UMFT260EV1A with a 24LC512 at 0x51. Five 1 ms read
> timeouts each followed by STOP+reset left bus_status 0x20; raising
> the timeout to 25 ms on the same loaded module then read 16 bytes
> successfully.
>
> This matters more with the 25/75 ms completion timeout from
> "HID: ft260: i2c: reduce driver module loading time", which makes
> read timeouts more likely than mainline's 5000 ms wait.
>
> Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

[Severity: Low]
This fixes a bug where resetting without STOP leaves BUS_BUSY stuck on
open transfer teardown.  Should this include:

  Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")
  Fixes: 2d68d67151eb ("HID: ft260: fix SMBus block read protocol handling")

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 8a623efee649e..597ab6fe21a57 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c
> @@ -593,6 +593,33 @@ static int ft260_i2c_reset(struct hid_device *hdev)
>  	return ret;
>  }
> =20
> +static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
> +				   size_t len);
> +
> +/*
> + * STOP with no START and no payload. Used by ft260_i2c_abort() when
> + * tearing down an in-flight transfer: I2C reset alone can leave
> + * BUS_BUSY set even when SCL/SDA are idle, and the next START then
> + * fails with arbitration lost.
> + */
> +static int ft260_i2c_stop(struct hid_device *hdev, u8 addr)
> +{
> +	u8 buf[4] =3D {
> +		FT260_I2C_REPORT_MIN,
> +		addr,
> +		FT260_FLAG_STOP,
> +		0,
> +	};
> +
> +	return ft260_hid_output_report(hdev, buf, sizeof(buf));
> +}
> +
> +static int ft260_i2c_abort(struct hid_device *hdev, u8 addr)
> +{
> +	ft260_i2c_stop(hdev, addr);
> +	return ft260_i2c_reset(hdev);
> +}

[Severity: Medium]
Can ft260_i2c_reset() execute before the STOP from ft260_i2c_stop()
finishes on the I2C bus?

ft260_i2c_stop() sends the 4-byte report on the USB Interrupt OUT pipe
(ft260_hid_output_report() -> usbhid_output_report()), which returns as
soon as the packet is ACKed rather than when STOP finishes on SCL/SDA.
ft260_i2c_reset() then sends FT260_SET_I2C_RESET on Control EP0.

On a read timeout while the controller is still clocking bytes or waiting
on clock stretching, the EP0 reset can beat STOP and leave BUS_BUSY set,
wedging subsequent transfers until USB replug.  Ignoring the return value
of ft260_i2c_stop() also proceeds to a bare reset if the report fails.

Later in the series, commit "HID: ft260: i2c: recover a bus held by a
slave" adds a post-reset i2c_recover_bus() fallback if BUS_BUSY stays set,
but still omits waiting for STOP, which can trigger unnecessary GPIO
recovery.  Polling ft260_xfer_status() before reset would order them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D12
