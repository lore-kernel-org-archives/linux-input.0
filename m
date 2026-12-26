Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321175;
	b=0tNYHa5fELMJoov7qwVO+SqWBtF5cSRj+bgL73bOqSsfw2EQoubK9Ls7fp3JLsNkSGh/
	 cBLJgkSBHU2uUEkALrDtd1Yn8D/48/+PmKZfpfmFYfMmlNbe9806iyHTh0rrdwOB1Ivwf
	 odhRKkfZR9kCSFOHbrhnk/bpF1HjKkxvBZ4SHc4RVxjoUIpj/jXgXyAJ/rccmndnnvemf
	 EYBdBEUOzD3ZtOn4a/r1T3w9xMRZ0V2BH1bc3CfNIUq+JXuDoyLVEDKtyvTgYSccK9KGe
	 LgEtSf1lCDz6tFsBblbDj5Tf71jufiI918NLDnNG9vX1ZOSqwsb/D6LZPo8hZw+uFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
	b=SLhHoqwJEGxoXZkKaHrJbbKXzhHE14Lwvhu0bMrnDHVESrJfSy4hsaM5LHw0FhMc0ADS
	 tT/tIFL1piWXqkaz9/p71tuq8TVwQk3k7yIYI9t0Z750mwFKgQYk3cVxiaHRXeda4gCGm
	 G9ZkkDQBRg4YQrR9bfKlE7iRYvX5KkAPwXIQChyT/LdZU0udqUWDQlhx+rrZt9JQh8xrn
	 BPfIAJ6C6tP4NWJP+cw76p/w8UAa/B9Sb3RyFixxGN72XFgEjyJsWTKrNvZ+gCeMlgP/R
	 HByTOGEpFK/osNLBBy3kDh83yH4maWhbstuQ7rvd9RqRBgyUBcADagTVPbU/k0rqCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UTDX/veo";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B99606A321
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B99606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTDX/veo
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so6676987eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 13:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321174; x=1798925974; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=UTDX/veogiYA6Zg0lT9fHIBxb0C/K9f6vrujJHqhjp4UUgWuEmLgfYeGruHoyVty2N
         GbmnE4AAf5IUsgrJUPZms2TpzoR+Ue7uaQH3xA5IDJnN5phiV+9v/VdkhHI1t7oJfdjN
         GPuF+9Xgu647OvHjoP+y6dEpMaudumRGiW6bbDLXH0PXb5T57+OX4AscO4kSxO0VGVfW
         nCk8kHMaoTqNySDiHAIz0qgfgo2jlKi7x+FzVCiKt96IssUEhjsfR+zYz8Rp4bFDF4fY
         BoVspXnybdUUJLpDYIPe1mcCX7B0sqxgmQCfwggb3DE9FpSDFk/6+u45eHsnRHOQcGDA
         glUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321174; x=1798925974;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=oxrsgLKtzhloGvekmveC7CW7oEorxa+u5N4iV0EES8yalC3AFOPB7nLXAk/8tEHguJ
         9Hw5klovEJ9h5o83FZL8hMw0mx6dWgC07lamHmNrwBN6A1E0kVNej6ixcf4YvBZQukfR
         EjcG3GJWZUQiTCZ/taKjFU+DsNiKdyQtmc6wW1eUTRymHGVUu6x8pXLxm0ftmw+MKGC4
         mkC6xheZr6ycI41x6EFRbuUzSafAViTptVf0PYd2oE0xsW/Ri2MbiSJdY5+5MtahdGva
         9CiJ0EJHuqUkUnVw3iP+UDu8HrGdh08guxSbmi5y/3UiPhv2PZ45o7sI2MT0u4Ri2W1n
         Ke0A==
X-Forwarded-Encrypted: i=1; AL+hErFhmf09zWyt6ithilKzvG9FvI7o/mGKccm52t7/FqKyOdETGzljh98Kk8DvBpiBkjEFgvvc/WqKt+YmJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzCmvGfMe5XmDQnnM6A4+5CcnGGz2nwC+7GwVST9j/0dXH+g3v
	NINJrrpsFj/TAdzefx7VoPrD/QY6FPr7159Iq+XWZxthRd1tSjvlITjpxq9zAw==
X-Gm-Gg: AZFdTZfQu834994TT1UrXibHEaTLh0iSFp/LGPrxR+3lJsUVw6sVRqnG6IO0TRbazlR
	3OXNUAE+1V+wdCoECxPnrQG+0DLSMeRrdHflWkkxBF+JjdbiXePgCWPowgip/ZkObUhsemTbVjk
	XkpF1E6/C2wjjG5i7rgR/uFyw/3cNSb7yTl06CHdiccwC6l8k2xEr+3/WOLad4TWpAnBcRTC+wJ
	ycP8mPRbMaMzl3WEySxSHBu7Ona71hIXwja9uLhAIjiSUdaOYvxC+GFX+apg1yyFQ1/wAEBz3Sn
	nmucrstNSX00L0CVv/UJMG1c+wWiuggxmVhpbrLa+M1plvB/Bn/IcXLav9z12mT1PIQ6MixCZae
	XoibMro+FTywZkcGmbESbOKbQYR4YKMWQXeYqIXTmmfn4i8U8IKQNcnbs1FLl1fN1/bKagorv3m
	AZ6Ot3zuhR7CTu1QrTP1+FHw/WxgT4FTEvdYrCUNtrJP4z2xEREgfyySnGWpTx6JTLA5mU/H0vw
	ECIM4MayyTg323u+hywaKcQKQFvPG/Vd4a+glGA4kwlmPrwSvn0l3+Ilmp20vnBnUmXV92eNMgc
	Q5SnsXWR4g2BpOEzPvSA/dBnajA/UyfCuAtXCind3Rr+BWJnsn45wHFWitNxYqvC99T+j6wfz1y
	Yx/cM9WFDnVUXQA==
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr21401290eec.9.1798321174181;
        Sat, 26 Dec 2026 13:39:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28498601eec.20.2026.12.26.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:39:33 -0800 (PST)
Date: Sat, 26 Dec 2026 13:39:33 -0800
Message-ID: <405e3f13529784cb852e5a11a01a1e1c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the interrupt
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:20PM +0530, Venkat Yadlapati wrote:
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 6f14318f3b87..401e7143185e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
>  	struct mtk_pmic_keys_info *info = data;
>  	u32 key_deb, pressed;
>  
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &= info->regs->deb_mask;
> -
> -	pressed = !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed = irq == info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &= info->regs->deb_mask;
> +		pressed = !key_deb;
> +	}
>  
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

Sashiko's concern about IRQ ordering seems valid. Both
mt6358_irq_sp_handler() and the SPMI PMIC IRQ handler dispatch latched
bits in ascending order, so a quick release and re-press can run press
before release and leave the key stuck released while held.

Did you hit missed presses on regular taps, or mainly on power key
wakeup from s2idle? If MT6363_TOPSTATUS reflects live debounced state,
we could report the edge from the interrupt and then check deb_reg to
reconcile if the key has already moved to the opposite state.

Thanks.

-- 
Dmitry
