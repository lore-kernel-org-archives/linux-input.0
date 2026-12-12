Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113754;
	b=EvLK916ksc+Muu2A14dmjBUvVhQClKzGUclaipLhOWhUvLj6kuS9wZ61b0Z3+cilzjUs
	 hO6EnWZTCym/rRxjRd1cVIabQmgrJowddZoShFHA+Xnti6Im5Wy+BtSpZfSnl/vt5QnIQ
	 gTMogqW/YRsgOuDcIwW1trJNmhadQfnlXhyX54PoOV046Z0ga5jE2k4EBvKX6GbIeBrbz
	 vJPGc/4xUXLC/OU2WvJBAy8rqd4MLWl0mnw2Weg2GEFU+v98+amGQkaA4G3Le/x06IUWC
	 rgRdohFIp0icFGqCcT6TQE7ZwfJDlFTICCiP4/YfpHZ7IGnuLwUTz5Rw/aBZ8c1+ZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hswByJTfSh4b3Y8jpdgukmjjVmPa326HXiJo18W1ceg=;
	b=O9tVaDnUn8rUH/D54Sq7Wzpi+TJ4P31ABdnNNDpGWjInbxHezRjPmKSFGgqUIKTdxfjE
	 7yd9eFaGNPIFPiOBwKZ7d0upp1/i7lHBffhw6FPpq/84lmiJo4Aek8SCrtWnYwvgCoyCX
	 CzJcBo1qYESl+4pbMLEgiVf89r8StMIwT9SR6Dp5fYKwP6RHIigvA9y1JZanyiZ4GJO59
	 rLYKVMutDvPkqVqaiz2XiDcH7RPtv6cPNHj4LIjmtj3BeFFYoLAhsCew6JVLPkgoBJsqt
	 leaYb6peVSxkX9ezZQrDm8661KiaY96/AuTa7itFwdAaEQQCew36Wj8KeyQllYeZkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUNsAREX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A4C606A32D;
	Sat, 12 Dec 2026 22:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUNsAREX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6DC1F00936;
	Sat, 12 Dec 2026 22:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113754;
	bh=hswByJTfSh4b3Y8jpdgukmjjVmPa326HXiJo18W1ceg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OUNsAREX59DoXlZgetsr9/MbPqRScZc1RosAqcLgusrsoDuL1z4S115QHIyquD0CS
	 zQw2679Z0z5kgx3LTJvR6LNXHc+2tZ/sSDfcpxfnP4WD2YDzGn/18ktZ91fWef7AtT
	 YMSEZiiaoaXNxYVrmfcGbZldhua401OCZvNmj7EP6FIP5vdUbc5DVY8jWlXPVbmIr7
	 UKOnbQTcm6S/o76qRRHOu6n+RjMxzN3j/349qX0rwh9i+/6IsZ+ZjBTzwJZtMn4S+k
	 Kvn9MMMG7NVz7MY+d0u7NB4BufuYshaJPGuV8q5BfeymNzYjBsL1P+QiUGOK8YDtWr
	 pHwyMKUSvw7Jw==
Message-ID: <sashiko-outbox-266073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/16] HID: ft260: add serial driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-2-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-2-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:15:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: ft260: ft260_uart_change_speed() ignores CMSPAR without
  clearing it
- [Medium] HID: ft260: missing hid_hw_power() in UART paths breaks USB
  autosuspend
- [Low] HID: ft260: unconditional TTY dependency drops CONFIG_TTY=3Dn I2C
  support
--

commit 47358cce880875c9c0bf10ce640c563899017cb2
Author: Christina Quast <contact@christina-quast.de>

HID: ft260: add serial driver

This commit adds a TTY serial driver (/dev/ttyFTx) to the FT260 USB HID
driver, supporting UART configuration and data transfer alongside the
existing I2C host bridge.

> diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
> index 2481bc01c435b..670bce481c427 100644
> --- a/drivers/hid/Kconfig
> +++ b/drivers/hid/Kconfig
> @@ -386,12 +386,12 @@ config HID_EZKEY
>  	Support for Ezkey BTC 8193 keyboard.
> =20
>  config HID_FT260
> -	tristate "FTDI FT260 USB HID to I2C host support"
> -	depends on USB_HID && HIDRAW && I2C
> +	tristate "FTDI FT260 USB HID to I2C/UART host support"
> +	depends on USB_HID && HIDRAW && I2C && TTY

[Severity: Low]
Does adding an unconditional TTY dependency break existing CONFIG_TTY=3Dn
builds that only need the FT260 I2C host bridge?  Guarding the UART code
behind IS_ENABLED(CONFIG_TTY) or a separate Kconfig option would preserve
existing I2C-only configurations.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 64c9c940db46e..9f8ccb75f4faf 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> +static int ft260_uart_change_speed(struct ft260_device *port,
> +				   struct ktermios *termios,
> +				    struct ktermios *old)
> +{

[ ... ]

> +	if (termios->c_cflag & PARENB) {
> +		req.parity =3D (termios->c_cflag & PARODD) ?
> +			FT260_UART_CFG_PAR_ODD : FT260_UART_CFG_PAR_EVEN;
> +	} else {
> +		req.parity =3D FT260_UART_CFG_PAR_NO;
> +	}

[Severity: Medium]
Should ft260_uart_change_speed() handle CMSPAR or clear it from
termios->c_cflag?

When userspace requests mark or space parity with PARENB | CMSPAR, this
programs odd or even parity on the FT260 while leaving CMSPAR set in
tty->termios, violating the set_termios contract and causing a framing
mismatch.  The driver already defines FT260_UART_CFG_PAR_HIGH and
FT260_UART_CFG_PAR_LOW, so it could map CMSPAR to those or clear the bit.

[ ... ]

> +static void ft260_uart_shutdown(struct tty_port *tport)
> +{
> +	struct ft260_device *port =3D
> +		container_of(tport, struct ft260_device, port);
> +
> +	port->reschedule_work =3D false;
> +}
> +
> +static int ft260_uart_activate(struct tty_port *tport, struct tty_struct=
 *tty)
> +{
> +	struct ft260_device *port =3D
> +		container_of(tport, struct ft260_device, port);
> +
> +	/*
> +	 * Set the TTY IO error marker - we will only clear this
> +	 * once we have successfully opened the port.
> +	 */
> +	set_bit(TTY_IO_ERROR, &tty->flags);
> +
> +	spin_lock(&port->write_lock);
> +	kfifo_reset(&port->xmit_fifo);
> +	spin_unlock(&port->write_lock);
> +
> +	ft260_uart_change_speed(port, &tty->termios, NULL);
> +	clear_bit(TTY_IO_ERROR, &tty->flags);
> +
> +	if (port->reschedule_work) {
> +		mod_timer(&port->wakeup_timer, jiffies +
> +			  msecs_to_jiffies(FT260_WAKEUP_NEEDED_AFTER_MS));
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should ft260_uart_activate() acquire hid_hw_power(port->hdev,
PM_HINT_FULLON) and ft260_uart_shutdown() release it with PM_HINT_NORMAL?

usbhid_open() drops its autopm reference before returning, so when USB
runtime autosuspend is enabled the interface can suspend while the port is
open or idle.  hid_suspend() then stops the interrupt IN URB (dropping
incoming RX data) and usb_suspend_both() clears udev->can_submit, causing
later UART control and output transfers to fail with -EHOSTUNREACH.

The I2C and SMBus paths in ft260_i2c_xfer() and ft260_smbus_xfer() already
use hid_hw_power() to keep the interface awake across transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D1
