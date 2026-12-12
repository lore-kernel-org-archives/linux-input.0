Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113810;
	b=Nsmkw3ZFoh5KhlIiGgUaO+keCGZGyWrBT15fzHl1oeLW4PA77IFsqGWEvAZxvJQi/4kY
	 LX0K4S0jgUey7IMmWjxosv6jICQy3QjeaZCqC2Qs4Y7AZo08ZbBzyxU93ESxX6NsoTQxv
	 pxJCvE6IMa3cUAVO4fpRgARB1Ex92c+YCY1OeWYy/dda+x6ugx1j5+ZALTU2mzK/5l3pr
	 1JDPrftljjBDcRUKdAdr0H+xOEtRJzcfqUudnCiFS+pQ2XZvuh8cfwls8MnF+jHdXNF/w
	 OKH4k4MTpbJAeX3sRRc9HTR4UaphoqNiCE8hJU5+Z1lkk6xNEkrl+UgRufHrFk4HR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HoaZt4tXE6aE4CLJ+MUaZ/yeva0ug4owHKJSSV6eyis=;
	b=sVydr6aMZXI9kQvrwAfUKb8pdg7JUQ2MDPA+ZfPHZc/bzY2bZs1vWZ9CaHoyzaeN9DBX
	 /QmSvThM1aCXqTMWeAXqsERGLA9BxjummS63J8vDfIwc7Pi9gIdMgP5/v3lPaJbZ9hHcP
	 EShgskL5wi8NIelevPUnhg63LjJh+n4QXlwap/L1W0DoFsZBRt9v3C8i/FtV6/VnSDIvw
	 a0FGyJlQ0KGKyYX+LtJUTCfnt5Oz6mQeXiNt0q3JcTS3b93vGrO7Ox9ZZl/zgCk/hyIDk
	 M7soEqY+GbT4oiPWs1L6KFBOTW9rGEN/j/0+t9nz6tnmkVJNx8tQxfZbV84CthPo46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfHtZy2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BB2606A31D;
	Sat, 12 Dec 2026 22:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfHtZy2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE6F1F01564;
	Sat, 12 Dec 2026 22:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113809;
	bh=HoaZt4tXE6aE4CLJ+MUaZ/yeva0ug4owHKJSSV6eyis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AfHtZy2Rz2Zje5NEvXtm6z2tCONMnzyjnlsUuSQ3v/BLFHqDqlOEoNSg6pDEswR05
	 FTywemANQ2OnhYsnL4Tnyswatq/d66QqFHSg9dkYCgNVUgQnrtqeLZ0rjYz2p30bhC
	 nZoaEVOCTOk5qAoDtgbhZ9IZlfE2tHvm+suP5GZei3djpuDSgN+Fv7qk4fB+CbQFkV
	 dq1vKHlzshU54EIuCToKQIeVv/UcMZecce01I8Z0ky+Nv0ST2Qu9lYaEPzvpOXXPMD
	 swdnUu2BV0MTWlaKr3iFsCNBXDMRMsQWxz6V8vAp5qx+S+b4e29A36ehQAFB4eg+q+
	 smf5SroHj7kBg==
Message-ID: <sashiko-outbox-266074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/16] HID: ft260: i2c: reject an I2C clock outside
 the supported range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-14-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-14-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:16:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hid: ft260: missing Fixes trailer for commit 6a82582d9fa4
--

commit f1b5327e00a46127df4adf6bd41c2f2439fc30ee
Author: Michael Zaidman <michael.zaidman@gmail.com>

> HID: ft260: i2c: reject an I2C clock outside the supported range
>
> The clock sysfs attribute passes any 16-bit value to the chip. The chip
> accepts it, reports it back in the I2C status report that clock_show
> reads, and runs the bus at the 100 kHz default. A read of 2048 bytes
> takes the same 0.298 s after writing 50, 3500 or 65535 as it does after
> writing 100, while 60 and 3400 give 0.387 s and 0.058 s. Userspace has
> no way to see that the value was not applied.
>
> Refuse a value outside the 60-3400 kHz range named in the datasheet
> section 4.4.16. ft260_uart_change_speed() checks the baud rate against
> FT260_UART_CFG_BAUD_MIN and FT260_UART_CFG_BAUD_MAX, but termios has no
> error return, so it falls back to 9600. A sysfs store can return an
> error, so the clock store refuses the value.
>
> FT260_WORD_ATTR_STORE() takes the parse function as a parameter now, so
> a word attribute with no range of its own keeps passing kstrtou16.
>
> Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

[Severity: Low]
This fixes missing range validation on the clock sysfs store introduced
when the driver was added.  Should this include:

  Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D13
