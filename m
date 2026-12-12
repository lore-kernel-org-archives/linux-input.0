Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071853;
	b=K9GwKK5pzTuaNOU6seugVOP/7mUsnt5Dzo6xWKhAcVazatnJtSv5hEBbFpG1Br314DzG
	 b/44orz3fCmNysvh+fllYfQrhHtlirL8HtPgMk6dDyUiD+VkrCMh2NbqsYn5Qw2whcDeH
	 j9chkJ8mRZaOsfs6H7oT6MnILXwmaz1rgEGaBJKOz44oWQ85dYGoiX41lCe+mXKxRcV7J
	 NjM+gXit2nM8WJkr+/A4pcsxzeG/jz8o1/x2mmrAMOxIIOPN9w8LuUA3y6BngaR/Nn9eP
	 ZL9T5KSaQ6S/aCvzdpH/F7wFWfPm6zk0J+y2D19jaEbt5JClIaWYgmWm4UjEYXvXLcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pnQM08LdiU5nhvwdAs1pXhgWtXaPwiN1kApmL5swGvQ=;
	b=NmVc3ruS6NcTguxnUu+c3WAnFJEISH0lzbUL+kWeV3Z4cwhhFeGaYI7uQGurT10hNvRQ
	 +b+34FpsDaeoAuk2L4JmMJ60ERFWN33qIiZvOwwTWm1M74QT0u/9sZ3oXsrcs6jq5WCGM
	 L0E9C4ackfsco9XcF52jXg69hiDu/GPyXlWVdZuoxupgRadwU835OmHHcA7TAR1EnDaoB
	 TH4CDwEd/VCGD031iMC1AIft1xiLH2ULpftNo3N3XAZIC3Z7+Y55AeAtIqbGhYP8koPxK
	 4ibY6ZXF6OZoas6J2IVBHu89XANDzIgTqCtj4nxphEzQw4+UGHfK9aLRyfCVj2/mvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsAWyleh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34D9606A31D;
	Sat, 12 Dec 2026 10:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsAWyleh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FFB31F00936;
	Sat, 12 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071853;
	bh=pnQM08LdiU5nhvwdAs1pXhgWtXaPwiN1kApmL5swGvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AsAWyleh00db3jbWOw7ySTTWFj6AMqkn8EdTbGPVPZ+EsaU6mrD9Z/RSoRvprqIVp
	 5NJaIYTN6YHFYxJ8ndoy4EFyWjyjL4HkvpPFwgzsbjhwSqRocA+QiO7SwkvPqBH2F2
	 azwg6jsO+xVACf2BXIcFEAaot8henCL/WisxpDjWM5L8vbC+umyLXZkJ7x+zVDxQ+j
	 43eBx6plqtGLTrEwXQU2GwwXK97aTXMNvhdW7fC05yu1ubKgN+wolxVBf6PlD8KhtL
	 djawru6WlK8Rz/2znnLAJgm8TuFygcw6a3AXNmfa3CLm6GLpiC2n2Wz931UQZudRoF
	 MQONC/6ms8eAA==
Message-ID: <sashiko-outbox-265406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/30] ALSA: azt3328: remove gameport support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-6-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-6-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:37:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: azt3328: probe drops gameport hardware disablement and
  6AH masking
- [Medium] ALSA: azt3328: snd_azf3328_interrupt() claims IRQ_GAMEPORT
  without acking it
--

commit 2f5f8ca1231868b98eb0403f5398de28fcd09bf3
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

ALSA: azt3328: remove gameport support

This commit removes gameport driver support from the azt3328 sound
driver along with its Kconfig and documentation references.

> diff --git a/sound/pci/azt3328.c b/sound/pci/azt3328.c
> index 8cf94c41a54cc..9dfc7da7a21be 100644
> --- a/sound/pci/azt3328.c
> +++ b/sound/pci/azt3328.c

[ ... ]

> @@ -1611,224 +1573,6 @@ snd_azf3328_pcm_pointer(struct snd_pcm_substream =
*substream

[ ... ]

> -	/* DISABLE legacy address: we don't need it! */
> -	snd_azf3328_gameport_legacy_address_enable(chip, 0);
> -
> -	snd_azf3328_gameport_set_counter_frequency(chip,
> -				GAME_HWCFG_ADC_COUNTER_FREQ_1_200);
> -	snd_azf3328_gameport_axis_circuit_enable(chip, 0);
> -
> -	gameport_register_port(chip->gameport);
> -
> -	return 0;
> -}
> -
> -static void
> -snd_azf3328_gameport_free(struct snd_azf3328 *chip)
> -{
> -	if (chip->gameport) {
> -		gameport_unregister_port(chip->gameport);
> -		chip->gameport =3D NULL;
> -	}
> -	snd_azf3328_gameport_irq_enable(chip, 0);
> -}

[Severity: Medium]
Does dropping snd_azf3328_gameport() and snd_azf3328_gameport_free()
leave the gameport hardware active?

Because IDX_IO_6AH is write-only and chip->shadow_reg_ctrl_6AH starts at
0, every snd_azf3328_ctrl_enable_codecs() call now writes
IO_6A_SOMETHING2_GAMEPORT as 0, keeping the unused gameport axis circuit
powered on (adding power draw and analog noise).

In addition, legacy port 0x200 decoding, the ADC counter frequency, and
GAME_HWCFG_IRQ_ENABLE in IDX_GAME_HWCONFIG are never cleared, and
suspend/resume still preserves chip->game_io across power cycles.

Quiescing IDX_GAME_HWCONFIG and masking IO_6A_SOMETHING2_GAMEPORT in
snd_azf3328_create() would keep the unused block disabled.

[ ... ]

> @@ -1914,7 +1658,7 @@ snd_azf3328_interrupt(int irq, void *dev_id)
>  		snd_azf3328_pcm_interrupt(chip, chip->codecs, status);
> =20
>  	if (status & IRQ_GAMEPORT)
> -		snd_azf3328_gameport_interrupt(chip);
> +		dev_warn(chip->card->dev, "huh, game port IRQ occurred!?\n");
> =20
>  	/* MPU401 has less critical IRQ requirements
>  	 * than timer and playback/recording, right? */

[Severity: Medium]
Can this cause an infinite interrupt storm if IRQ_GAMEPORT fires?

snd_azf3328_interrupt() still includes IRQ_GAMEPORT in its handled status
mask and returns IRQ_HANDLED, but no longer acknowledges the hardware by
reading IDX_GAME_AXIS_VALUE or clearing GAME_HWCFG_IRQ_ENABLE.

If a warm reboot leaves GAME_HWCFG_IRQ_ENABLE set, the level-triggered
PCI interrupt will stay asserted, flooding the log with unratelimited
warnings and preventing note_interrupt() from disabling the stuck IRQ
line.

Removing IRQ_GAMEPORT from the claimed mask so IRQ_NONE is returned (or
masking GAME_HWCFG_IRQ_ENABLE and acking IDX_GAME_AXIS_VALUE) would avoid
locking up the CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D5
