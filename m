Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344472;
	b=W8I1EnSdwNjFP9+4w/2BuAkb3qLOqFZRgBNo5Fq9wrUM7ePldCe926Bu8cyH4Chhb5br
	 c3iZ5u23XJKBFSoAcMZRdrefFYfshHZjI4UWtFzR/t77nzCN+0YouKoSuq1BX7dBxCuKR
	 Uzghi/rXnN+K5iFcUOM1QFM1zJ/LqvY/kJDupu9sosFzEHAZD1ovJhXvQgonZvqKFjwpi
	 G9c7AUnOiFhnfnMO7uN5ZIuikyLoqUUwiVntjbA4Ahbu8TTua1rSkBA7CFhjCGjmSSqzR
	 91Qred6FsToCnjkx0k6KNUDPLg/Pae9kYjlmyl1pct7orKtW2s1jMRJ2QvcoZxAUj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xyTwKgXuH9gkAwgqcq+LPLQ7D1WdObR+bEpFYU79B2o=;
	b=h2Hv6Cssi+cFVVaGHt4NiSWM6nzi3BY2pIMSR0Lp7S/CvTgXw8pLBuxd9ksoJZ5gF4aJ
	 R2vBwCSqjwzMh87RDXQi4FJLVyXtvrn6SuBVfyst1wAQGtvqSGwDGCagOxDSUsDJePn++
	 GVWmy9PeTdxGVsJLasejkn84SBZNuMrveg9DMTnVz4Bdltw2NJz+hilvqg4Hbqab3z0/h
	 fDbEOm/t3lsVeX1SrARKnM7flvwe3VSuyoFbSuGPZYMfqv5eOdRdxTChaJ1k6ek2PXTU+
	 kZEMVo/sChG1uO8hiGAgUJ4uuOUB4nLzSRdRoa0w3kgQn1UxWf18Ae1axg80vqTDJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rky4yhqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57CA606A322;
	Sun, 27 Dec 2026 04:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rky4yhqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59861F000DB;
	Sun, 27 Dec 2026 04:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344472;
	bh=xyTwKgXuH9gkAwgqcq+LPLQ7D1WdObR+bEpFYU79B2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rky4yhqhwsd3It84pZjTwdVqIvJzIFU3eRx0oDP3JcpEDBBpvG89TatIVNWsgjxIX
	 aITRXhBsOY9/fUbcXZSd8MXAd19qu0qfa/c6DN/LNm91og8q4Yogu19UodQ8DZ/Yvw
	 0gXs9qcgss3vEBRc4Ro2PDmUoQ0i7VAnwNbolY9pEPNvpOknrLmHAyccFYeEfn190u
	 Vw8jER5r1DGLWSxslYrWchn6O7MJ2PP7MNURiAG3H5zh1j0jMDrOAY1iD7bubc640M
	 nQtkUvKjNNLFCNQuU1z+kht3FJbXUhCe6t3urx8gMYa2lC8dZXtsl0xviNsfybDVcu
	 3SYTd8I0P41cw==
Message-ID: <sashiko-outbox-289358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 26/48] leds: rgb: leds-qcom-lpg: Support SDAM
 described by the NVMEM cells
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-26-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-26-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:07:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] leds: qcom-lpg: out-of-bounds SDAM write in lpg_sdam_write()
--

commit 742f6da4dfb97d751c8cfc2bceec6192345a5e66
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

leds: rgb: leds-qcom-lpg: Support SDAM described by the NVMEM cells

This commit adds support for obtaining LPG SDAM modules via NVMEM cells
when nvmem-cells is present, translating register writes by the cell offset
and using qcom_sdam_set_pbs_trigger() for PBS triggers.

> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qco=
m-lpg.c
> index 2d85a8d33a4ce..6186fdd5f44f3 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c

[ ... ]

> @@ -260,12 +265,23 @@ struct lpg_data {
> =20
>  static int lpg_sdam_write(struct lpg_sdam *sdam, unsigned int reg, u8 va=
l)
>  {
> +	if (sdam->cell)
> +		reg +=3D sdam->offset - SDAM_START_BASE;
> +
>  	return nvmem_device_write(sdam->nvmem, reg, 1, &val);
>  }

[Severity: Medium]
Can lpg_sdam_write() write into the preceding SDAM page when reg is below
SDAM_START_BASE?

pm8350c_pwm_data defines channel 4 with sdam_offset =3D=3D 0, yet lpg_add_l=
ed()
registers pattern_set and pattern_clear whenever lpg->chan_sdam.nvmem is
set.  On that channel, lpg_sdam_configure_triggers() and
lpg_sdam_apply_lut_control() pass offsets 0x0..0x9 to lpg_sdam_write().

Per-module sdam_write() previously rejected offsets below 0x40 with -EINVAL.
With a paged NVMEM cell at sdam->offset >=3D 0x80, subtracting SDAM_START_B=
ASE
lands at page_offset 0x40..0x49 of the preceding SDAM page, which
sdam_paged_write() accepts and writes to the previous SDAM hardware module.

Rejecting reg < SDAM_START_BASE (and checking the cell's upper bound) in
lpg_sdam_write() would prevent out-of-bounds writes into adjacent SDAM
modules.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D26
