Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113604;
	b=Oa0kWb+NUqtPQnjJ1E30jUSLloNyIXXRrxigfAyRbNLuOYuVZUtt1TwKk+IbFCuPHs0D
	 LbzaJKCSuEN9pSlYWJUtY0YiWHBb5Py78TxzGBbEUJy7BeSnvTC7eC1Kuqz53PCZmOzv+
	 CFPhsajvBVbKhO2FG0us0RcdA83svO5szBvFpqon52PzKLqtfq/ijSYUuaKQbxZnNBHLV
	 jk44UoikljN0nPt/i5jLbMpqwBuwj1cvCKNQPM0jcDyXLUtFDCxHUUWAhGD9VXDWhnlLD
	 xs0GHAFA4UcFHDTZreuJPVL0Vx2vB/wVxpx8+fYxotiVG8eo6p/IPz356AiLrhCifmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=65lLz3GGWZk3b0GnCJNABp9CSX4fvL/3jroLbk8wbsw=;
	b=P+taOyFCj1vVWhk3rC7VMg/EDhCk8K74x8BeRLE7CP5wS12bAU5KKri6wODd0gd7Efvj
	 aG56IH1iqRPd+3tUWHrGoCO0ZK4Lwonmy2qBNCle7z1JapmLN4MmGB7wBMs2TENT8gg3t
	 a2S9tc81iykcX95yWgM9ywKX4VMNDnXEstLByXcwshOUfK/ofsd6TP/tMkGoVcwkD0nMj
	 ZufvHoyi6WYxHdYbVyF7ZBhGWR3rNt2jnIDKGD4txONFi5PfSqnu4B/PFwD/20posPR6z
	 sMoLjw1RdWdhswj1h6bmLXk+cykXDyqnfWaUFzTVtASZBj0SGU2sSGGm9YkX8t/5vLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbb1dzT+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD24606A31A;
	Sat, 12 Dec 2026 22:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbb1dzT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230BD1F01562;
	Sat, 12 Dec 2026 22:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113604;
	bh=65lLz3GGWZk3b0GnCJNABp9CSX4fvL/3jroLbk8wbsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pbb1dzT+Rb9KpnTmAgzhnXsZE5KaAfoQjoZvsc5h72Vx5O2ATownoStmpdOzL8cVm
	 2wbUH+NQLRcI/xgTO3NJJaAF2Ngt6rxiDuh4shqI7pWgBfJnNJf9pKotaKhHYg522J
	 ybp9qRFpnNs2V9kd5GOcq8lzoP4QLm7JBrIFyAiBJMWO6awPTw0hBFXWcM3iE02kyh
	 MbTGG7/cHSg3L/TWOd2/omeH5EiFUNEZC85vS9TB1f3JeuJY+qWeIQUdByXj77aFet
	 Gcrf1BLX8Jx/MqQWXNNxYJZSmOHP6Hag0kyI8MFzZTmBivTjGz1pWooMLU1O4u6Ib4
	 Xvb19Kge3v86Q==
Message-ID: <sashiko-outbox-266070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/16] HID: ft260: i2c: reduce driver module loading
 time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-5-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-5-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:13:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: ft260: 25 ms read timeout in ft260_i2c_read() breaks clock
  stretching
- [Medium] HID: ft260: zero-length read computes zero timeout in
  ft260_i2c_read()
--

commit 93801844afb02cf3768bcc02a29be2a68f5d18aa
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: i2c: reduce driver module loading time

This commit replaces the fixed 5000 ms completion timeout in ft260_i2c_read=
()
with a per-chunk timeout scaled by 25 ms per 60-byte HID input report.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 0ee56a9605d92..b12ddf4f82bd9 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> +#define FT260_RD_ONE_REPORT_MAX 60
>  #define FT260_RD_DATA_MAX 180
> +
> +/* Time in ms to wait for a single HID input report at ONE_REPORT_MAX */
> +#define FT260_RD_ONE_REPORT_TO 25

[Severity: High]
Does a 25 ms per-report timeout break clock-stretching I2C and SMBus device=
s?

Every 1..60 byte read, including all SMBus byte, word and block reads and t=
he
first chunk of larger reads, now gets only 25 ms (which can expire after ~20
ms on CONFIG_HZ=3D100), and ft260_i2c_read() ignores dev->adap.timeout.

SMBus allows up to 25 ms of cumulative slave clock extension and I2C sets no
25 ms limit; in-tree hwmon drivers such as sht21 stretch SCL for up to 29-85
ms during i2c_smbus_read_word_swapped() Hold Master reads, so they will hit
-ETIMEDOUT and trigger a mid-transfer ft260_i2c_reset().

To keep fast probe failures without breaking clock stretching, could
ft260_i2c_read() check FT260_I2C_STATUS (where ft260_xfer_status() already
separates FT260_I2C_STATUS_ERROR from FT260_I2C_STATUS_CTRL_BUSY) while
honoring dev->adap.timeout?

[ ... ]

> @@ -730,6 +737,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u=
8 addr, u8 *data,
>  		} else {
>  			rd_len =3D rd_data_max;
>  		}
> +		timeout =3D FT260_RD_ONE_REPORT_TO *
> +			  DIV_ROUND_UP(rd_len, FT260_RD_ONE_REPORT_MAX);
>  		rd_data_max =3D FT260_RD_DATA_MAX;

[Severity: Medium]
Can a zero-length read compute a zero timeout here?

ft260_i2c_read() does not reject len =3D=3D 0 and ft260_i2c_quirks does not=
 set
I2C_AQ_NO_ZERO_LEN_READ, so a zero-length read (such as from userspace
I2C_RDWR or an emulated I2C_SMBUS_QUICK read) enters with rd_len =3D=3D 0.

DIV_ROUND_UP(0, FT260_RD_ONE_REPORT_MAX) evaluates to 0, so
wait_for_completion_timeout() is called with 0 jiffies, fails immediately
with -ETIMEDOUT, and triggers ft260_i2c_reset() right after sending the read
request.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D4
