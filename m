Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797170522;
	b=0+5vTPRbUfC43V4ZnsujuTTIQFQ3dsA6a6jWRYG1KoMhhXWWRRQOpv5PU7TrKVu5gF1k
	 SXtck0nk8RumpKmvsZWxOsV9ap0M5t6IuUcnZdsWFdPLpDP3A4VoYPznBt4NrXkiXqqDz
	 oZjpH+86oOCkALLTFWnydBvjz7doY5Ce2Bx5GIpqEhQ0ImvZZGH6sjvJPJ6crDGtpFMZj
	 uGEDiOB62gcEcEM1fJXCx/0MdexQ3BoMqOk95IYlYmyXlEjqp3AkHSDeLC7GJtRAiRpzN
	 JNMlzNX+/0lLUh8AgJXTjeXxojCf3TAh990cTbEY+drn0/kx3xQap51ju7pqK+5Jlxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
	b=Rt+GMSEZTvSWLSu9d8N8YudhANQ6xJpFa6GRP/CZFdmwtka24OhcvFyoxZDHoYD6KF6a
	 uAhXqFsT/cBH6qXiEQAgDk1EjoaZWwUMI1hC0XGXnuzgBuJgcIX80HpaBsM6g+99ckGek
	 EODq614jPDpHczbFTulT2sJSDl9/xNledkfmbYGX5AA4iRE83Si2sE9dm84+1wcAfOfeC
	 A/hbfX1vcKlomG/AX563i3PXAshUFDqLZRkTMtcVNpqcHC8aOAbRiY0eBg3qd0bzlvilN
	 J33utZuRQI/wj/mRAwZfuFThbKeIPEA2OCpLryBuk3w5HUZ/qywExTkXx27dFWxLidQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTSuHnUF;
	arc=fail smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED86606A327
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 14:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED86606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTSuHnUF
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso365141466b.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797170521; cv=none;
        d=google.com; s=arc-20260327;
        b=NcKxgyBhksztrvzm+IlPDVVhlla9CC0aAEzrWDeulakOedxBvjx5yWkuenqmUKvI7C
         Z1vCCFCx4ICqshP909jNhTnvleJZ6PGKkZPlPBllO7OLI7TBT0ggBUxBlMtk3pmI6AQY
         4+gdgXWMu4yK06MnGgAu9SBInu9reo7ZUrvxy2jX3wtm+0pMYiJ6vrkoioO2cWcNQVLb
         zA4qFNnUwhTEjmxJcDaJHyy+00LBFQy8cLmrruR0WnHCDydBbn4KKRkV3/VNyORxT027
         nVzWB5/SEIn0zNr3IgZGtubrYwdQZ88if5UuLxtb47T66KZzu1iGxY/u89CYziYzRlSU
         M32g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        fh=iYptNu+bbzDHJO1JQZm55dGRcUtJ5qDkWG+ULK7Wceg=;
        b=I+9txQgoDwBjPUmps2bQHZAp2p6gUFiWDV9QXfxYWo1xflAYaqRWhbT91BpjsB+Wq+
         O4XPupSUClL3XNX0fWiawIZPZud7mYiOAzcI7M2CboEWfOT/xeaPZTCEsHRCozeLCr/M
         ku2pC7gGFH047p+jXCWKbAAa+faycm73kfUioDovaFfQYNOetrz3FLAYq4QCa6YSiGys
         ted6KCl8AiXZ13cNxrPGfoIDZ/8jRAl6bGD3vVHGDxkiU7rphyykDoovNGwIIPeNAEMh
         AOLe6Q72KC0LUYaerLRkKaX/yAQZ5b5RAia1TVRw+zdLxyqkWOzccpvjVmuI99BC/Hm2
         qzxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170521; x=1797775321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=bTSuHnUFL2Y8Np1BlB2i6940YZZl/Q+VzRRfbxlDXrx5djfB5Rm/0VwVM27745rCe4
         90Qq0TwCnjt/2P8zL2FsY5cuPFddEk2cckdfQ4cv2cyNlI8YeqxqUIynj9niPh+QnYnu
         PZFV+Tb95+C+k3DyvUn7oQwTd150/4Hr0d69QrJWvRhC2NhNs2kZ7DogY/ONbFStj13N
         E+DiiOmGo/88N1Ng+x6Ru8wXyPMjWurcfZ34DdZlIKWvBFu4geC7nd2ydPfPt9xiIJaq
         Ump/P+/HGF6kseE+lGw4knOX9QhFpMWIgdoxt7nUZUF7r74CZkLC5eAclaYD7XTNT2zK
         a3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170521; x=1797775321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=M+i9vZxMhweZ66FLv5bu9B2EKktV+J0tNS6BKbKbM4Sfx8X3PFnZK5tx3E84BSA7N9
         JKt0ZPqwSlPHnk1DNO5Xl7IH3VRQb363AcpUMIUvhtAi1OKdukYQ1pUZUqAm+L8kiNYJ
         iM7x8x4SNDwHJJlHqVSvZUMXSrDUI2YLlZFL/klFZAYemE/V8dJ5qVYdF1NOXtEDgSJl
         LqWM+hc5ExHa4aC66GniHONyaX8Bheaei9oKpKTRLRCZVO/wv3Glh85KenOY72PgY2OV
         MZOWAG/2o0jfa54R+FeaswL2h9ojPR7SFca8ttFZAg+Tt+jcY8EIucHYgR0fCt+a7KzV
         sIrw==
X-Forwarded-Encrypted: i=1; AL+hErG1sbJ/artv8KSRpHXIB0waJ/OAvcEPmOAfOeEmvNTubvhj0PTX3k4HoEjrO4ssbWkhvOfPEDVOdHbiIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9yqyqumQ4MphpkS4g9Iqq74JExkmgPrxrGiKMZIgVMW5IxZ4t
	ACAe1syJ+U8rFmZQNCGxUiz6fOKoucUUm25VsDCEW8G8NxJC9rfUkxl4lxYk1p8yEnIt6Qo5o0H
	YJr7wI0QMNCyMzl7IMSv9jBjpHwBON3Ee0BFR
X-Gm-Gg: AZFdTZcORgmmrTD8IjL09TcaJWwcEo/8EuOOSaAOIAp99VQb0hRKDundsxp+ZzD5EYB
	Imq/f6BGM1heOjn27l+p5GSzzCcl4fuKttOtRErOuY1VOb3Ev0kRHtHKdBBSBvtq64ayPRYgqP3
	1lKTdOGulOYE7O1C63jPru+Fy1nBnDnBdNZjt/PL8tmGRAPVjGwnklZ/FU/wUriEOPfDm+Yv0KO
	x4b8bHw+ToSsrVqKHhF02V5mNc88iOTFxO5f4d5yjfzv1soJwH9B8OxskjE6TGzlDi121xjYGAI
	rJ/mhfHQeIEp8s9kCwI5PGdx7NMs3w+DablCyeMp9PrJGqAZvnbQWkSNNA3av2Q7UibdAi3eVnE
	elXhkqgSR+doX4K2riabhV2qcgma67at7quR1Vvn6MJwImwPPpRgUSOJyH5ZwVxKfdk+/pcP1/W
	g8iDFvel+RjyBjED0=
X-Received: by 2002:a17:907:96a7:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c55ed9e576cmr225699066b.16.1797170520389; Sun, 13 Dec 2026
 06:02:00 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213133433.19460-1-dracen1111@gmail.com> <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
From: Dracen <dracen1111@gmail.com>
Date: Sun, 13 Dec 2026 22:01:47 +0800
X-Gm-Features: Aa3M54o22Ruaf6SP-HV8wEPCabKnTkdU48UqV5KB_mCF2FM1b5_yv7wZ9MhLMqA
Message-ID: <CABZ_COkLx73YuRe0hqfkbGxj4vGSA2VEZZ6C5HN-QRdV0+a+1g@mail.gmail.com>
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
To: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roman,

On Sun, Dec 13, 2026 at 9:39 PM, Roman Vivchar wrote:
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/

Good catch=E2=80=94sorry for the duplicate, I'll make sure to check lore.ke=
rnel.org
more carefully next time. Dropping this patch and I'll add my Tested-by on
the earlier thread instead.

Best regards,
Dracen


On Sun, Dec 13, 2026 at 9:39=E2=80=AFPM Roman Vivchar <rva333@protonmail.co=
m> wrote:
>
> Hi,
>
> On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com=
> wrote:
>
> > On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x=
14c)
> > differ from MT6397:
> >   - RG_HOMEKEY_RST_EN is BIT(8)
> >   - RG_PWRKEY_RST_EN  is BIT(9)
> >   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
> >
> > mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6=
),
> > GENMASK(9, 8)). As a result, programming the default timeout (0) into
> > GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> > and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> > long-press reset even when mediatek,long-press-mode was enabled.
> >
> > Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
> >
> > Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dracen W <dracen1111@gmail.com>
>
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/
>
> Best regards,
> Roman
