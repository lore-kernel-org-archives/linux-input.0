Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169168;
	b=sLeCM7pmK4QppQ1UmrTwsTCIevjsV72ueE+1DjB7NPhWzP0MlcxOgvAwfq6qVTK90z5Z
	 LxHD1djXscp/Nw5hRc5YlaXDRINmvrcU7nHOzC0Epscnte5zaatgmT5GM7gPK95XOLG68
	 QrgG4aV+mhytZxzzDSxfSIulLfAVXiju00ChYUsj/zKzy/G55T00jh1bNSAgRnnzgtViP
	 7FINmpCsUj28SECbexhW2/VbY1H1H1jvxRnmQfY6V49RG40sgdnG6Nj9hmodLjwRFQL/+
	 9mx3amh50/MMZBJd2kFKZnwGIBORnm4itKKFdZ7ybXIwZGrEoRU9ql55BwIDUg9tKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169168;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zdYe2qXhrZJPIS6XMHIk5IBoxdJf8aKBH8Un0GMQ8HY=;
	b=pAtitwtyYLJOhNA3ciQMnM/8BcZ6wuh021yxkn1whCYfTnf95oF3At19rgM1Rq4t4U2L
	 KsJuS5CdGLbnkyjarWfL1rD88rQB344XmqSjjU6gdujzOK1WdvMjbAI/n0Bort2qfpQnG
	 kUGXxUnZQic2NCQBjMtAV/leCTfJaBo//hDJCK7H+Lf5pwAhHaGVnP2KQUVdWFWaVja9l
	 h1S5LDVGTkcaMcsC3piGKxqHh+gwtM7rZKXibrZ8zdFB9H6ab0NJ0BYy3wUpwbeZXydj9
	 nBTnHC/KJ3zvO3lrZfMTM4RLesxoJ5paY7di2ksvVFhsYKW1z4HI11makT5LY9XvaNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZvnHFY9C;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAEC606A327;
	Sun, 13 Dec 2026 13:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZvnHFY9C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797169165; x=1797428365;
	bh=zdYe2qXhrZJPIS6XMHIk5IBoxdJf8aKBH8Un0GMQ8HY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZvnHFY9CvZMtjibnkV0bYXI5BUtCwY48TIs0p2Ij1Ulo+KQ2qAP/uS/XQs25hbAC0
	 lURlaDbyIOD//9v+/DHag7OSBoNf5KY3vcz8ogo7xA0F7sHXl19G7LJLm/yI/Tv8fP
	 ScYhzWvidH7Q8zxbu5Xk9G5g8cuMzfsfWTtS8ZGA9ElAVaUmyG7bs/mRBMN5tKeEK3
	 omGnMoHCpAMlLmvpWSqdJDrBpnckAJjYL7AO3Ymi4272W2u9SaVE1+NQfDkEgsk9PT
	 O303aSTqYLOuLZyQpMV4HrfiAvHAFXy40gIFjzmx0z5HKBrEvCbEKOypP7lRXtJh1T
	 ouw2d1394SbDw==
Date: Sun, 13 Dec 2026 13:39:21 +0000
To: Dracen W <dracen1111@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Message-ID: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <20261213133433.19460-1-dracen1111@gmail.com>
References: <20261213133433.19460-1-dracen1111@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a7518c7ceb1e5bef1a14f2c38952f80475b8495a
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com> =
wrote:

> On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14=
c)
> differ from MT6397:
>   - RG_HOMEKEY_RST_EN is BIT(8)
>   - RG_PWRKEY_RST_EN  is BIT(9)
>   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
>=20
> mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
> GENMASK(9, 8)). As a result, programming the default timeout (0) into
> GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> long-press reset even when mediatek,long-press-mode was enabled.
>=20
> Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
>=20
> Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dracen W <dracen1111@gmail.com>

The same patch already exists [1] (correct me if I'm wrong). Please
make sure to check mailing list before sending patches.

[1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov@g=
mail.com/

Best regards,
Roman
