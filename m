Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152391;
	b=snFCrcOeZmZPmAfexYghScbbo4kWyY6NWWSWhSoZPWb/ZHQWTBsFsbl0cTKGvGrjHtG8
	 NH1I99UT2m/N3hJCxRwAW1X+YCZrhR9rX4p9uP6MGMG9Hnuq+owLqzQbbsQE9p7POfFe7
	 U3etpT0ZSezrDF5kR9Br0I7IY5pFanXTm6V6JYSodjoB2qPS27tlDeHTXZZuMMTamM8jX
	 Egq1ft0c28WPgdbPb65OzVBUUEsbo5hQ6A2tTNkc/drDFd5hRRnnNtmpWBOx/tcEvbEZp
	 Cl8/W3Vuu6dal6ybCbPcn7e+sN27H5ASM5j4Ft6wRgmBFDYt1gKn3mHCU+u930WQezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TZNHrIUHdKNLSySkoBTl43CqHsV+6p20s8ljJ+/bzmg=;
	b=dEugFI9Gych9w6W822HmYHNzh3yXXhz/RMhrNN2FllVosIal0+7qTUe4xVSW8lElBbeM
	 uKrkFtzUdGWgTQIkEc2nNGmUz1AiHpoYMuwGqnA+1XgAfcxjiAJ2d8ZZTPiL8ukeqRHCl
	 h9T705UyjbmJfbLN+eeRSPlu3YSoCZ+8yTFiSGTLs9evSohZrQij5JIwae2un5vS7c3DE
	 b/t83tRXk1+4bjuXwAK5ruWb6VS+/bmkHxZ8rJIgeUd+KpYg60TuJm20AGzpyxUtBLVHR
	 AeDBk+wBAt6/KR+Y52nwPrH7ThQuYOHu82y4ZiAq1LKFgHtcXl1JSv9Tzq3YAFJ46OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASrvCjA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3D8606A327;
	Sun, 13 Dec 2026 08:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASrvCjA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5AC1F00936;
	Sun, 13 Dec 2026 08:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152390;
	bh=TZNHrIUHdKNLSySkoBTl43CqHsV+6p20s8ljJ+/bzmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ASrvCjA5KvfPSZ7sitM1bvFjA4XWDX3Hehp/UA4jUcfvXwPUDoQ1TTI5QlDMihSrF
	 lOtwatlt46xiKrdGKM/1vAsRkNC/P674ysyFK2euVxEXW5q2zByAgzxAlqRWe2Ctep
	 kzo15iaMllAPdPwMSfuXXTPWLJaCsOjipsILdLIWBTHDPN0CP/mHB9icVRmjWeF4WU
	 Ejan/uvkRZEKUNBQ3eKbXcIcT8H5eyACzkVIZkKqYHx7R0DRZnY9RquHq9kBtWdRwT
	 M1q20C5ClD/3VD9Laubo3MyytuNI7ToLHopsqDjYetdQ3TtgmcJCF9Vyxlt8RWMcal
	 F8+cOSB27HlQg==
Message-ID: <sashiko-outbox-266508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by
 the interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
 <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:59:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] input: mtk-pmic-keys: IRQ order inversion desyncs key state
- [Low] input: mtk-pmic-keys: missing Fixes trailer for commit
  994673dc6657
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] Input: mtk-pmic-keys: missing key_release_irq in mt6357_regs
  [1]
--

commit 9b2979936f90b57d8540011188f21563f35c7eb8
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

> Input: mtk-pmic-keys - Tell press from release by the interrupt
>
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

[Severity: Low]
This fixes a bug in handling separate press and release interrupts.
Should this include:

  Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")

> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keybo=
ard/mtk-pmic-keys.c
> index 6f14318f3b87c..401e7143185ea 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread=
(int irq, void *data)
>  	struct mtk_pmic_keys_info *info =3D data;
>  	u32 key_deb, pressed;
> =20
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &=3D info->regs->deb_mask;
> -
> -	pressed =3D !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed =3D irq =3D=3D info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &=3D info->regs->deb_mask;
> +		pressed =3D !key_deb;
> +	}
> =20
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

[Severity: Medium]
Can trusting irq =3D=3D info->irq leave the input key state stuck released
while the button is physically held?

On MT6358 and MT6359, press interrupts sit at lower bit positions than
release interrupts in PSC_TOP_INT_STATUS0, and mt6358_irq_sp_handler()
dispatches all latched bits in ascending bit order via __ffs(status)
before clearing them.

If a held key is released and quickly re-pressed before sta_reg is read,
both bits are latched.  The press handler runs first (dropped by
input_get_disposition() because dev->key is already set) and the release
handler runs second, reporting a release to userspace while the key
remains held.  Previously, reading deb_reg converged to the live button
state.

[Severity: High]
This problem wasn't introduced by this patch, but mt6357_regs omits
key_release_irq [1] even though the MT6357 PMIC uses separate
release interrupts ("powerkey_r" and "homekey_r", enabled via
intsel_mask 0x5 and 0xa).

Because mtk_pmic_keys_probe() skips fetching those interrupts and
mtk_pmic_key_setup() never registers handlers for them, the power and
home keys remain stuck in the pressed state once pressed.

[1] https://sashiko.dev/#/bug/linux-6e61819c-d4e0-418a-8f85-2415af3114a4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-keys=
-v1-0-1ba26a95e838@yahoo.com?part=3D2
