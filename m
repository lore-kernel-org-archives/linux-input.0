Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150705;
	b=StxCZ50MRrO06V40XX+sBBc1GwLLHYx0iotoYnT9BO5nBgWTFlbAccHZskt77H45cARa
	 JiLeYfYPqbob8ldnM29JnCaeFhC5mGUfvbuoJcanz1Ghcp72gcxlM+tJMRKZFByz/l2j5
	 pbVmceIq1ExH80iaL3r9/pc0pi9YAGX4UA/GzzjuNULuCKWcsXsBbpCcZmoI/iaRHSswZ
	 vhhdzUIxXtC1rbDO3PYR7bAUK4PM6yoqzhDmDDhtR8Ft73OhlwK8trVnbEAx0eikYxk+3
	 v48rk01gbpxlv3pR2WlU9RvCJIutqiQamwuDxRiFfXZUbkfoFXCw53lJumNITyYmOjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M8hTyuyPWOgUaL7xatGrVmwckJGouNintIyRuIh3NvQ=;
	b=AdHZkB/4M43BGx2jTnQwPT+XBhFPT820+4qOeLM78cDmgPaBoYFORKn4PVbd7p/gczl4
	 +PkwTa30NEM6RcUxP8mOJcQTUKI+cFQv88AGcijWJUC30PxNfBYa4B3yxESeu22EQ0kVK
	 12Qk1j4RZeGQl6SN2Yz0thpwlf3260ESSxci8xX9xz/6PM9ktkS1WYxiMe6v0+UDOe1Yd
	 VZUeNmtR6NTCXxAaBBEMObnJ60v0NbE/XjoRb3WVck/gt0ridPmv91jTE0FXfWIWIPS3E
	 QVARTO4HnKg922zIfFiEH2c8ZEXaxq7X9Iia4A6AAqNA37agYhfaIG6fr6c1DrWg+3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+FTJpBu;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E49606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+FTJpBu
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03abeb440so15112971fa.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 00:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150703; x=1797755503; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M8hTyuyPWOgUaL7xatGrVmwckJGouNintIyRuIh3NvQ=;
        b=K+FTJpBuXbgJCC4mJ7g5cPc9GE7wUisS4irAZmH7kugRxYQC95l6vEEc9Hh+dPeFxX
         Vje8G4HFPJLDSaallpXxAbT/+69oKAW9KHrBwN5nFLXJPlI6d8tJcmd1eyRx2/fiRY9B
         E8O1fRX0ZiKxbNb/CITY6+OemayljgjFp8fCmupGXT9tBqXuLawRD4M3FWk+sGhdjbI1
         MNtiTPoe3oF8nF/HYFxBrlLL3ChXt4BtGi023+p5/nTks+gP1kGca16daRsAXRiW9/aw
         kTlbinHE4C0MZP8qZSfXMf1V8+iTVnMYT4H67f16l8P5JUfbcMfuDk1KY8vhPRdd8axV
         4t2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150703; x=1797755503;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8hTyuyPWOgUaL7xatGrVmwckJGouNintIyRuIh3NvQ=;
        b=GgCG+x5Wp/WAxLg/gYrgcqnQg5ooeJTMGP4s/4tt1IA2L5hTSfg+tL6+cu6p3MY33l
         nstFyDM/DohA+LvjV6VxU0KzM7r2Cy1O9BEiaSycDphYgFGepZZ4e8b7wjiG55j/Vbct
         MIGYvQpKrq/77TbjU7cqbnyZz+oGuNkUNnKEf2WgbqstAFzNbp0f0wv/glWq4mxjXv/S
         8x+mhBMnnec0OdILDIP23KSQpyWBS7GXUF/5kuHygtj5IM3AdSB5Pi9fA3nPOnfA2Wa4
         UDrSMYCAqlBxtZ4v/2XU8vq3NBva8WPlVLhgaevtxxQoRHsjx+4PseGMTEcDLIbPE/fa
         I6iA==
X-Gm-Message-State: AB4q+uGOHPTiOkKlwtKAAYPBZfxMdz/OFWvRf8JdDPDWG0bEVFRLi4EM
	yA8KwbCfFtKLc+3ixMmx1W/AkjlofeHuKQX4525HeRJLRnVywtGK3Be1Ahg2gWUf
X-Gm-Gg: AZFdTZdG+J5dfbKvBJlkBAvIx45CsKVVvtgXOHQMWL6wBeVhfOXuevu4BWiwDWbYlF8
	L3cm94dZf2coB8VfM/0oqvxh2qBC/vjTed+8gTRT3046OrlubBpMXq4U7rs+dUUETwFKbmdzmg4
	ipPSYZWYO/Qw3Tc2oRjCmViXDkr1crSVmmCisEuJSAvrLPKr90Sv1Lh1HHOmOcu4idgdDki1bhp
	IOL/iMh8hI6haEVSoK/t6b0dSY5Fwzq43uErK5NtLAeVL2kHpcIXJuu8224awKOvzldwrDEZiia
	pORI2sJpNHoqji1utkMk+DQmEJUjIeUzDJsD3EFno2D3wgEocuKCek/cYfUMP1cSgQXL6S55jig
	IRJ2O2e1fu09asd4T0sPL/ltqop5euX4cjmTXelbcGCcQo6IXCm1l24L725A/YcCRVti5s+aaMZ
	Tf2CNxJzKoYkoB2iZqUKzp7a3LPctKmylu3JltT1ztWpi1DB8Jo+xJ6Mft7au6m0qQB4+1OfGzN
	DGgpc/HNY2ePrdytfS3GNYU2MbcmnJRkHNdNrGjR4LPusbrXZr0M8c77gZaoqAYOeHkZCVBRqgu
	RJieL8LyRfFEfUh3D6FWBKIc3RAmf7PiJ/ijgIfC16HgGaGQrLd/9HPrUdFkw+4yazao2nQU4MC
	o
X-Received: by 2002:a05:6512:3b0e:b0:5c3:a7d4:392 with SMTP id 2adb3069b0e04-5c515f719aemr769616e87.51.1797150702767;
        Sun, 13 Dec 2026 00:31:42 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm554039e87.17.2026.12.13.00.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:31:42 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH v2] Input: sx8654 - quiesce SX8650 conversions on shutdown
In-Reply-To: <179693394406.3.11244947401481382094.almondplus-sx8650-warm-reboot@gmail.com>
References: <20261207-sx8650-quiesce-v2-1-cf14bdf64b3b@gmail.com> <179693394406.3.11244947401481382094.almondplus-sx8650-warm-reboot@gmail.com>
Date: Sun, 13 Dec 2026 11:30:39 +0300
Message-ID: <179715063903.5.18031036609549869716.sx8650-nirq@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Dmitry,

On four earlier boots the SX8650 acknowledged the software reset
and the CHANMASK write, then NACKed the address of the TOUCH1 write.
On another 22 boots the same sequence worked with similar timing.

I sampled NIRQ on the SoC and timestamped the three I2C transfers
in one diagnostic kernel. On initial probe and five rebinds, NIRQ
was high before the reset write, low on return and then high again.
The observed transitions were between 44.5 and 86.8 us after the adapter
completed the reset transfer. I kept at least 1 ms of quiet time
before writing CHANMASK during these measurements.

Without the delay, CHANMASK started 2 to 4 us after reset. The first
configuration write might therefore overlap the reset even though
the failure only shows up on the next transfer. I have no NIRQ
trace from a failing transfer or scope traces of VDD and NRST.

I tried usleep_range(1000, 2000) only after a successful software
reset on the SX8650, in both kernels on this board. All three setup
writes were acknowledged on 31 OpenWrt starts, one after power-on
and 30 warm starts in the same power cycle. After the last handoff
to Debian I also verified two presses, both axes and both releases.

Section 5.5 of the SX8650 data sheet describes the power-up delay.
Section 5.6 does not specify a delay after software reset. Would a
short sleep after the successful write be appropriate, or is there
a documented way to check readiness after software reset?

This would not recover a device that already NACKs the address of
the reset write itself.

Thanks,
Fil
