Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047220;
	b=xr/VchKtvdD4vkd/Gz88FFmMboKzOzVArJ6iirF8tDjYQOL7U2qrjyXhYeKggBt0RLp2
	 ZPLeQ44YeBUBSJIANBVwrSQ8i7Rmmz+SnSY7lpPxzRuDRE8ubxCIcGLtiTWTSqVTs+MKP
	 oDt31MlDbH4VKyscTNx9VJD0QHAHEt7RPbL7/rkaSRbrVw9WALFX4zR7dhTWVoJlykzJk
	 BK/r3rbSfh+BmtSq64OtPKq9Mjlxb5r5ILuzrfFV/CYdFYwxnXuyYH9/rqy41xYlCqDpy
	 JVlggMlpyyDWgSGbNOHV6rYlr1Auu9Xw9VToTzslY4sCKO2ExoV/gKBuMVpea/E8RHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m1QG824knepqhhulvPfFpiqaLNlZltoB8S/My0OsfL0=;
	b=TxHUYJi4fx4ppPOt/UCuIchnUG97i9IT083qOLndfW+xAdQ8XwIV+JnPVPDA7BMHulNK
	 iVqDw2YEarCfXJBSGCWyN1p43Jr6Xkcr2AFL6nACUzUXuy1k8PvXAQnAfJIRfCSrddMSb
	 oYnDlL9JMvoM/LCH2iFBMrsXJTM/BJmiePDrq0wQXLRQmpuAC48AefGvDSUti81qdaM++
	 LkK/s0aMC/yWRHWcPMi3lQQVxFoGOU0DK0qkb1R3KyYIVSH5SrzXmOY4verYBeRRQCO4m
	 NBv+RhWhPUCr18XDAwafpOgEeURiR5sG+awN8Qn7hgmfeoZi7Kl9eVndflZj4b40ZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKOF6SkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6CC606A31A;
	Sat, 12 Dec 2026 03:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKOF6SkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2EA51F00936;
	Sat, 12 Dec 2026 03:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047219;
	bh=m1QG824knepqhhulvPfFpiqaLNlZltoB8S/My0OsfL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IKOF6SkRptyuq76ysovS3lbYhjoOFeaWUeSWmBI8mJ2shPn2T+TtdWn7YxTntHFRS
	 lYsJLIQEytOCChB9rZe9cCSwtBu/z5TV1cmJvpK0pCrzKAxr+y4EYXOsQLyR6NAZ+8
	 UzlWFtTJgfOUr4Zpy98vne+4YtnuAsd/XjdQ+kvb5SXbwYQEqe5u0yaLh9meu+E4mU
	 DtpjmI5+JBO09rccDXZ1oyc+4LXTuQNLYhkWtBGyUavqqKEjXJo0VltEOamU7QD0vh
	 ZufPS+g0VrKAtCvTa6yJo4Y3DKLZze+ScbiIt3DafT2ntnx8n7mxolKF0tZJBeitK/
	 MqfX1Q2EVXPgQ==
Message-ID: <sashiko-outbox-264952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/6] Input: touchscreen: add LG SW42902 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212033807.32422-6-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
 <20261212033807.32422-6-rofikcoga@gmail.com>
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
Date: Sat, 12 Dec 2026 03:46:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: sw42902: error holds transfer count in
  sw42902_read()/sw42902_write()
--

commit 0c3cb42afd7c43144ab98c10404f716fb00f16c7
Author: Abdur Rofik <rofikcoga@gmail.com>

Input: touchscreen: add LG SW42902 support

This commit adds a basic multitouch I2C driver for the LG SW42902
touchscreen controller using its existing flash firmware.

> diff --git a/drivers/input/touchscreen/sw42902.c b/drivers/input/touchscr=
een/sw42902.c
> new file mode 100644
> index 0000000000000..0724f8a9c0bc9
> --- /dev/null
> +++ b/drivers/input/touchscreen/sw42902.c

[ ... ]

> +static int sw42902_read(struct sw42902 *ts, u16 reg, void *data, u16 len)
> +{
> +	u8 command[] =3D { (reg >> 8) | (len > 4 ? 0x20 : 0), reg & 0xff };
> +	struct i2c_msg msgs[] =3D {
> +		{ .addr =3D ts->client->addr, .len =3D sizeof(command),
> +		  .buf =3D command },
> +		{ .addr =3D ts->client->addr, .flags =3D I2C_M_RD,
> +		  .len =3D len, .buf =3D data },
> +	};
> +	int error;
> +
> +	error =3D i2c_transfer(ts->client->adapter, msgs, ARRAY_SIZE(msgs));
> +	if (error < 0)
> +		return error;
> +	return error =3D=3D ARRAY_SIZE(msgs) ? 0 : -EIO;
> +}
> +
> +static int sw42902_write(struct sw42902 *ts, u16 reg, u32 value)
> +{
> +	u8 command[6] =3D { 0x40 | (reg >> 8), reg & 0xff };
> +	int error;
> +
> +	put_unaligned_le32(value, command + 2);
> +	error =3D i2c_master_send(ts->client, command, sizeof(command));
> +	if (error < 0)
> +		return error;
> +	return error =3D=3D sizeof(command) ? 0 : -EIO;
> +}

[Severity: Low]
In the input subsystem, variables named error are expected to hold only 0
or a negative errno, with an explicit return 0 on the success path.

In sw42902_read() and sw42902_write(), error holds the positive transfer
count from i2c_transfer() and i2c_master_send(), and both return via a
ternary expression.  Consider using ret for the transfer count, returning
-EIO on a short transfer, and ending with an explicit return 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212033807.3242=
2-1-rofikcoga@gmail.com?part=3D5
