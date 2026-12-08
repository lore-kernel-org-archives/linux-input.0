Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690864;
	b=AEm9o3VSgiYbxQj4ZjpuZ+9UWNbRmiJ6BcyoYGcqprXUPvk2b/vh0CJR5yw2HhMBFUSs
	 D92gmhCUgONTpJpqpJCwp7n8nlCm9vhXTdLq0LjYndingEBf7ndVrNchdTypUB/Sur8oF
	 /eMlLX+r2kPD+NWtxXZKdyUoR+naHWDr8EIDT4iwsZ9m3aejkNZneJhj3cklexyV67VBp
	 ZAEFOFUs3ZuOekaYf4ZVxZfW4cOkAr/KIYqDQvqzZmijt1Xtw8MaObCIbcW3qmCaFVn90
	 y47lpEGLkFeobjjV0ULFU8UaocR+u3MG1FXiuxAlCXyn7eGLWD327XsDd9WJ/8r3Hrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0WauYnUiQuJzEBH+4djktKJQhj8+IpV/a81DA9umm8o=;
	b=ldv2q/q17HNfH6KpOXMqjM9XSQTCLM3L7483/ht0ciQEY1D9uiZnAt5hAq0t46wg0mlr
	 iVPjXD78E/Pr7EhgUBpWx1hCHJgspB/KhoMN94cWWnOwtAAdRXQJgt5PJ9imBq3mULtkg
	 h1RamaCWfm0Uafw37ICtIX3UX5vtE+RFzHEhp5c5sz76zlqsmfqRwZ69eKqE0rOKYys9w
	 gnjPtJ/0JG7QTPF/82YHjB2CEQngrlRr8KH2ybZYkcDHxGxjkWg+ueAFYhqovcoJzblkh
	 VeXfKq2hhZrBB3MWrRRv59SzpTEd+buJte1ioadE9cSwCLAir979MPM60yLAitBYocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYDIB+Is;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F053A606A31D;
	Tue,  8 Dec 2026 00:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYDIB+Is
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC261F0092B;
	Tue,  8 Dec 2026 00:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690863;
	bh=0WauYnUiQuJzEBH+4djktKJQhj8+IpV/a81DA9umm8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AYDIB+IsxPsqft5uRKkf6UGBVLozSctIiLFrSeooBWZHZdF/R6cKfD5DLtow3NlNs
	 QXlmKAK3COyEofsQszjuwvgaxMT76l3lRHWQpRcZcmdSUDymPVEOnKVIpspQaAkMNJ
	 ZpJ5zeD9ZgXwgw0/U9Lq0cs83B3a9I+FEoP3HvMvQTQzWfIkXJnf6vOvCyStoMTz2K
	 3UpqLB4iExs5nLrYOgz8y69wmjmMT+xZfXd6Nj+dxJeBF3faQP/DJH/b5AyIre5T8K
	 w59I7nCceBBEhrieAIu0PKcGxfRwzaSWSN94UiQot7DBGg3R2ygxZh5LFw4+Am/F33
	 h4YD9138GFqxQ==
Message-ID: <sashiko-outbox-255491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/6] Input: aw86927 - widen the AW86938 boost mode
 mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208003938.641444-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261208003938.641444-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:47:42 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: aw86927: unused boost mask change contradicts commit
  message
--

commit c87fe8253fc2fd4b05a5892b235e6276e8a84946
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> Input: aw86927 - widen the AW86938 boost mode mask
>
> The boost mode of the AW86938 and AW86937 is a two-bit field at bits 6:5
> of PLAYCFG1, but the mask is defined as GENMASK(5, 5).  When the driver
> selects bypass mode it only clears bit 5 and leaves bit 6 at whatever the
> bootloader left in the register, so the part may keep a boost mode that
> the driver did not ask for.  Widen the mask so that both bits are
> programmed.
>
> Fixes: df53055c540f ("Input: aw86927 - add support for Awinic AW86938")
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
>
> diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
> index 6d09e5e96b2a0..b9b7315a5dbe8 100644
> --- a/drivers/input/misc/aw86927.c
> +++ b/drivers/input/misc/aw86927.c
> @@ -44,7 +44,7 @@
>  #define AW86927_PLAYCFG1_BST_8500MV		0x50
> =20
>  #define AW86938_PLAYCFG1_REG			0x06
> -#define AW86938_PLAYCFG1_BST_MODE_MASK		GENMASK(5, 5)
> +#define AW86938_PLAYCFG1_BST_MODE_MASK		GENMASK(6, 5)
>  #define AW86938_PLAYCFG1_BST_MODE_BYPASS	0
>  #define AW86938_PLAYCFG1_BST_VOUT_VREFSET_MASK	GENMASK(4, 0)
>  #define AW86938_PLAYCFG1_BST_7000MV		0x09

[Severity: Medium]
Is AW86938_PLAYCFG1_BST_MODE_MASK used anywhere at this commit?

aw86927_play_mode() still selects bypass mode with
AW86927_PLAYCFG1_BST_MODE_MASK for all models, so widening
AW86938_PLAYCFG1_BST_MODE_MASK is a no-op here.

The macro is only wired into aw86927_play_mode() later in commit "Input:
aw86927 - handle the AW8693X play and boost register layout", which has no
Fixes: tag.  A standalone stable backport following this commit's Fixes: tag
would therefore leave AW86938 boost mode programming broken.

Also, aw86927_probe() runs both aw86927_hw_reset() and a software reset
(AW86927_RSTCFG_SOFTRST) before configuring PLAYCFG1, so unprogrammed bits
start from the chip's reset default rather than bootloader state.

Should this mask change be folded into the wiring patch with the Fixes: tag
and an updated commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208003938.6414=
44-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2
