Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113696;
	b=xa7r1vm0jZnzeMizFkcQFuw5XyE/mcxXSIOIMic+l77dM0kp1UT72TCujUG/zV0CWYwZ
	 l1uG+VZQH4M/WU2+inPs4yENcrJCmTucmE8FrTKdeVgV/OX+J025vNHcekVwcr7SqL+Oy
	 2xWixOxyotROmK+7ZemeIJp/9wZOYVwJsv5e3+MoE1vT0ddHARTZgpbn95g53XB0I83JA
	 Ml0CIRkZ/O4OJKz82mHVWm17iMPwMhwDYY/dRPAkCqKGbVdyODRQo0cKMdms1Biv9qX53
	 cWcwyNVnQAzKWWV1XfjOY9uZfBDjOuvtYqKohbuMzcN9jY+xR26HR4IOmBqQ+q85BCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KfSWSQPut0O7Jh+x/Ctd7Omx/Xf9Zi/Xmjdp1uu71HU=;
	b=Q1IQtR90MpsGlHMdYhTd2kw+Za1XGH++8ts/q8y5BbDPMd20WTQutCWMl46Z2rofSoRl
	 MCQtVLzLFQMwidu/yuX/oZ/LaE/IMqcdYIY4HsGhir1yfc56KLuebVdOuZsDKueziAeEr
	 txCvUNLiIfZuHpjMqB8dMZD4yQMt9x0Z7ftOW6eRHioaUIXD7I98+RiKB2RQB8SNciCAF
	 CCUvw0hxPyyboiY8WD67sBVPUdiDyJ5lSS7jYoosFnnZGiOJzfG77a3Yz5/jHEYFriMgF
	 h/IvFIK7MTnL5GuVPQ5kpcUA0qL46Y6C1BINiVJznrkVLLU0wlxrlh/tOfSkUzpcyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9FVmMSN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF1B606A31A;
	Sat, 12 Dec 2026 22:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9FVmMSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60061F00936;
	Sat, 12 Dec 2026 22:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113696;
	bh=KfSWSQPut0O7Jh+x/Ctd7Omx/Xf9Zi/Xmjdp1uu71HU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N9FVmMSNoCgif8TOpPGOz/GQTg0Yci24o+/1smtAhPkbB3CfF9GFdzsr0t42tB1w9
	 KgSQUYllyZBxQ3Gsyd8YgoK/npA78UBBSpi4tMu8gQLlQn5Af8EEaNhNnKu+eKGjix
	 LLWGeKJPG3Jepnm3MG5JWUGmeNtZri4lNvgsqXsRVOZ8eGtn/UjKuSFuvjPw/fadod
	 CcEiYU6C3mza6hmG33S1/m5hpi3Qr2LZ77B2+noOi/ofJBb+BrjN9BuFclZKZMwcP/
	 pXGRzN1SXiYY451kk7wePTmCS2GWERFDde/eBvDVV1/JX7Ptm200lS3h0Ahp9h/YeT
	 1ezlWoGosyqQg==
Message-ID: <sashiko-outbox-266071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/16] HID: ft260: uart: enable flow control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-8-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-8-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:14:55 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: ft260: ft260_uart_transmit_chars() drops TX FIFO on 5s
  flow-control pause
- [Medium] HID: ft260: ft260_uart_change_speed() mishandles
  IXON/IXOFF/IXANY flow control
- [Medium] HID: ft260: missing throttle/unthrottle drops RX data under
  flow control
- [Low] HID: ft260: ft260_uart_change_speed() omits
  FT260_SET_UART_XON_XOFF setup
- [Low] HID: ft260: CRTSCTS remuxes GPIO B/E without checking active
  GPIO consumers
- [Low] HID: ft260: ft260_uart_change_speed() mutates wakeup state
  before report set
--

commit e06fa7eaa2a07b30787737244fab8e79eb2446fb
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: uart: enable flow control

This commit removes the unconditional override to
FT260_UART_CFG_FLOW_CTRL_NONE in ft260_uart_change_speed() and configures
the FT260 UART for RTS/CTS or XON/XOFF flow control based on termios flags.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 7c3245a76b895..412efa4ca84b9 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c
> @@ -1860,8 +1860,12 @@ static int ft260_uart_change_speed(struct ft260_de=
vice *port,
> =20
>  	if (termios->c_cflag & CRTSCTS)
>  		req.flow_ctrl =3D FT260_UART_CFG_FLOW_CTRL_RTS_CTS;

[Severity: Low]
Can enabling CRTSCTS silently take over GPIO B (RTS) and GPIO E (CTS) while
they are actively requested by a GPIO consumer?

When FT260_UART_CFG_FLOW_CTRL_RTS_CTS is set, ft260_gpio_en_update() clears
FT260_GPIO_B and FT260_GPIO_E from dev->gpio_en without checking
gpiochip_is_requested().  Active gpiolib consumers on those pins then fail
with -EINVAL in ft260_gpio_set() or -EIO in ft260_gpio_direction_set().

> +	else if (termios->c_iflag & (IXON | IXOFF))
> +		req.flow_ctrl =3D FT260_UART_CFG_FLOW_CTRL_XON_XOFF;

[Severity: Medium]
Does enabling FT260_UART_CFG_FLOW_CTRL_XON_XOFF whenever either IXON or
IXOFF is set misbehave with default and unidirectional termios settings?

ft260_driver_init() copies init_termios from tty_std_termios, which has IXON
set and IXOFF clear.  Routine tcsetattr() calls (such as changing the baud
rate) therefore enable bidirectional hardware XON/XOFF, causing the FT260 to
inject XOFF/XON bytes onto TX when its RX FIFO fills with IXOFF disabled.

Similarly, setting IXOFF without IXON makes the hardware swallow incoming
0x11/0x13 bytes and halt TX.  Hardware XON/XOFF also cannot implement IXANY,
and when CRTSCTS takes precedence, the unsupported IXON/IXOFF bits remain
set in termios->c_iflag.

[Severity: Low]
Should this path also configure the XON/XOFF characters via
FT260_SET_UART_XON_XOFF (or restrict hardware mode to the default 0x11/0x13
bytes)?

FT260_SET_UART_XON_XOFF is defined in this driver but never sent, so custom
termios->c_cc[VSTART] and VSTOP values (or _POSIX_VDISABLE) are silently
ignored while the chip keeps using its previous or default characters.

[ ... ]

> @@ -1869,9 +1873,6 @@ static int ft260_uart_change_speed(struct ft260_dev=
ice *port,
>  		  req.data_bit, req.parity,
>  		  req.stop_bit, req.breaking);
> =20
> -	req.flow_ctrl =3D FT260_UART_CFG_FLOW_CTRL_NONE;
> -	req.breaking =3D FT260_UART_CFG_BREAKING_NO;

[Severity: High]
Will a flow-control pause longer than 5 seconds silently discard queued TX
data in ft260_uart_transmit_chars()?

When a peer holds CTS inactive or sends XOFF, the FT260 stops draining its
TX buffer and NAKs USB Interrupt-OUT transfers.  ft260_uart_transmit_chars()
calls ft260_hid_output_report() -> usbhid_output_report(), which runs
usb_interrupt_msg() with the hardcoded 5-second USB_CTRL_SET_TIMEOUT:

drivers/hid/hid-ft260.c:ft260_uart_transmit_chars() {
    ...
	ret =3D ft260_hid_output_report(hdev, (u8 *)rep, len + 2);
	if (ret < 0) {
		/* Nothing sends the rest, and tcdrain() waits */
		spin_lock_irqsave(&port->xmit_fifo_lock, flags);
		kfifo_reset(&port->port.xmit_fifo);
		spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
		break;
	}
    ...
}

After 5 seconds, -ETIMEDOUT drops both the popped 60-byte report and
everything remaining in port->port.xmit_fifo without reporting an error to
userspace, then calls tty_wakeup() so writers keep enqueueing data.

[Severity: Medium]
Can RX data still be dropped silently under RTS/CTS or XON/XOFF flow control
when userspace reads slower than the peer transmits?

ft260_uart_ops has no .throttle or .unthrottle callbacks, and hid_hw_open()
keeps usbhid polling the Interrupt-IN endpoint continuously.

When the TTY buffer fills, tty_throttle_safe() cannot pause USB polling, so
the FT260 RX FIFO keeps draining and never deasserts RTS or sends XOFF while
ft260_uart_receive_chars() drops bytes that fail tty_insert_flip_string().

> =20
>  	ret =3D ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
>  	if (ret < 0)
>  		hid_err(hdev, "failed to change termios: %d\n", ret);

[Severity: Low]
Does ft260_uart_change_speed() leave wakeup state and termios out of sync
with hardware if ft260_hid_feature_report_set() fails?

ft260_uart_wakeup_workaraund_enable() and mod_timer() run before the feature
report is sent and are never rolled back on error.  ft260_uart_set_termios()
also passes NULL instead of old_termios and discards the error, leaving
port->reschedule_work, wakeup_timer, and tty->termios out of sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D7
