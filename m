Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253714;
	b=Ig6cirSQiYXmm7vcpeV3kTffUwcQdZsEGlNpdLSyBKU651lp7Pr3GK6zptgCLswdesIj
	 bRkCud5ofuRbjCLUEU/yTD6HslNhbYAGGhg9A9xGj/R2TysI16GJ+lDGJ4uXapv5HY2t4
	 N2csoXEQUTkhiQDdLPfA+Js/93fADGQs1Uh/2w6T/CKucL8Cl+zIV3smmNgZRzMFVKwlm
	 6dmSsJUx3ddOzt5LI88sKu3jHFSn2J558ycaxq/RYVSJqklAYDA6zMC1uo2HGxPflumwK
	 hCXD+0LUgY3JNnz8ambwRHwE3UYVI/P1e+o+NfTjgPfhjydgbY7ycuxgI1zmkPUx4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
	b=M5/jFNfP1UIB0Mk09rBsd+5NDdtgSigfkFw1qHSeMu7PShn3gbIb2iKB8zI0lMZ/MnAf
	 p6Qqt7odFvtCUnswZlRyqpqqfEHtveA+0lz2WNRdya908T3zc7htf4rCOXphfhp1gkdyk
	 TCHEj0kJm9YZNZwdkJi6kACdo43muoXeDKegj7Ncqm7Dwl9/9P8xD1bHRqZ95vdjimMPw
	 Ked8eFW6Zvkf37ANeLKdHAvylQvLC/NdZAIxPgz68PE+wL/Yp/2wIMEWS+r3yu7rcLiEh
	 hJWLCmNxHeAp9O8Eiv02ZZMbQ3EA80SsOD1fSgcIHin5ntth/qPrt1L3JrPR49dqd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APKhxTrY;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CC0C8606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APKhxTrY
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3632367c88.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253713; x=1798858513; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
        b=APKhxTrY0nEFNPenHxrJVrY1tZRagiz3nrprKX4SXYqJ1xe0M0phc+TH1m9pBbM/rt
         w9A4oMiE9Xu3Y3xuTyCoRVwkMjFGrMcph63S9NuAlIRIsia2DwfaJohs9KgKvv91H9xO
         8wClzSGsCGXqeSik5MA+sfdiubwndURfTbzEKWLygeMAsVLZwLziFMApoo9pgOzAcJGe
         5VmX6ZDFXr7dtpSsbelnK3oz4Wft/DBjdXvP3JTfKkbJEkHkRG3PLb35gCcbc0A+T9M+
         Kmjug5urQxGo5NUJQmgNbUqZ08gmx68HhaYsHrzk5SRoZuo58T9NF6LPxs5ucvdwsSo7
         iY5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253713; x=1798858513;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
        b=VsN6IZMc4aJaPV2Jx3iEMtcP8+7zfoipExyFSFJMrA10ggWJ8kaD24p16QYh9aiSF2
         pVTJyCYQhs0TqcKdfco7aLZJOuMO3gKgSS7ex2W+dmu2v3px0xFmR6ua05KGg4Z5mefD
         19/5MFbvdkjFDQFvGl/LeHB/w6aHR23LGUGCXB0NoWSz4tjvZRcbFFnzKV83VVcqxCWo
         LWsh2GoXI5Zbhkws4QusumatFTrrk9DNTayzraWgNzdtz9JDqn/8g26P+YJgKUJJuxBi
         7Yme8wGKNvxkOA2th7F3BdgKdKLmiofUNfayL0ZDOQ2KIe97ktS76+hWmpLFGSOjt2hW
         MP3A==
X-Forwarded-Encrypted: i=1; AL+hErEeRjWr5Y5K/Lmnppx4Iu8XeiLLA6FNKUlRWWr0iINPKmic+XPfUBFhXKMLWGpqwtXJkFk80aYeTM9HxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHphdCf+tf+WRN9XMsgRr09qd9XTY07JBj+DqyKSVR4y9+FAm5D
	IcSr4nvwxmR/dfbkTxcBuJsMfAN4jVZpHFvReoMB4xZM4pZHflCra8PJ
X-Gm-Gg: AZFdTZcIE9JQBJiz3u+7T4IUceOS21lMCsxfXgaa/nwjlf+0qn9vUMR0XJlSnh5j2/A
	2ofy2OKSpnj0ba0J6b1TO9fWqidvLlTQxIV47TgEATlb8JJ6i6/HTMHLgrbQAdcPZDTWgt09kG5
	pUYnJaLK+oY8cYvtQ7Ui1AVHR1NYm6yzsbZ8c391d36GnYBfW5GFbMsXnWZSmhti/A1vYI2MB+Y
	dnjuIEDH1F0arjjPclh6KLW9uy/qcVlOXWSWtYoC/nkeUdZdHDG+NJZ5MNqAO+9pxM1246rxZ3I
	JA9kmwYUUbp6J/m1p3ibrrJXDMU5wE7yR5GfRxpVLqy2WWJeR0fTxONBeI3y/tktiH76Akf8Dg5
	2WgNblE68086aTc12SkTerc+Mo4eoLEZpI4mZAFm1z4ojHQRRM576y7h2D9eq0ddDZ1yeolMiEK
	aPmq516le7R1W91ngtgqKlGtj9yCkGgRztDd6EUbbjtO+D0QFIIkwlyNISX4R/Pqu5ovoNVSX0o
	zoIIHlN+SoSl4QHs5Qk5UhNKW+Gj86RE6Xuu+qg3C3qDGpCjLnfkGc1X6xetN3GZ7uTUvcDPQq4
	FsBFFdoJw6NVnFmLV2njQNTQdoBjo91HSpm1niI/oCRMt0KlCffMmXejASmrKBw4TwxJXEb0DEy
	Hk6iX56DwHg2naA==
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12806819c88.5.1798253712783;
        Fri, 25 Dec 2026 18:55:12 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm52781237c88.2.2026.12.25.18.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:55:12 -0800 (PST)
Date: Fri, 25 Dec 2026 18:55:11 -0800
Message-ID: <eea0da343d0b5a05d964607c5bf80088@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/5] Input: hynitron-cst816x: release gesture keys
In-Reply-To: <5312d67200e3251b2be08aef0a726d50d94fadde.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <5312d67200e3251b2be08aef0a726d50d94fadde.1791233147.git.daniel@makrotopia.org>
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

Hi Daniel,

On Mon, Oct 05, 2026 at 10:11:45PM +0100, Daniel Golle wrote:
> The gesture key is reported with the value of the touch flag, so it
> stays pressed once the controller stops reporting the gesture code
> while the finger is still down. Report the press on its own and
> release the keys the input core still holds down on the first report
> that carries no gesture code. Report a key only for the gesture codes
> the binding names: the controller also sends codes such as single
> click, and the index fallback aliased those onto the long-press
> keycode. Keycodes above KEY_MAX are rejected, as that release looks
> the key state up in the input core's key bitmap.
>
> Fixes: c87a819bec86 ("Input: add driver for Hynitron CST816x series")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
...
> +	error = device_property_read_u32_array(dev, "linux,keycodes",
> +					       priv->keycode, count);
> +	if (error) {
> +		dev_err(dev, "failed to read keycodes: %d\n", error);
> +		return error;
> +	}
> +
> +	for (i = 0; i < count; i++) {
> +		if (priv->keycode[i] <= KEY_MAX)
> +			continue;
> +
> +		dev_err(dev, "keycode %u out of range\n", priv->keycode[i]);
> +		return -EINVAL;
>  	}
>  
> +	priv->keycodemax = count;

If validation fails here, priv->keycode[] stays populated while
cst816x_probe() ignores the error and cst816x_gest_keycode() does not
check priv->keycodemax. cst816x_probe() should fail on error instead,
since absent "linux,keycodes" already returns 0.

...
> +static void cst816x_release_keys(struct cst816x_priv *priv)
> +{
> +	unsigned int key;
> +	unsigned int i;
> +
> +	for (i = 0; i < priv->keycodemax; i++) {
> +		key = priv->keycode[i];
> +		if (!test_bit(key, priv->input->key))
> +			continue;
> +
> +		input_report_key(priv->input, key, 0);
> +	}
> +}

Why poke into priv->input->key without holding priv->input->event_lock?
input_report_key() already filters unpressed keys under event_lock and
input_sync() drops empty frames, so you can report 0 unconditionally or
track the active gesture key in priv.

...
> +	key = cst816x_gest_keycode(priv, tch.gest);
> +	if (key != KEY_RESERVED)
> +		input_report_key(priv->input, key, 1);
> +	else
> +		cst816x_release_keys(priv);

What happens if one gesture is followed by a different gesture without
an intervening report carrying no gesture code? The first key will stay
pressed because cst816x_release_keys() is only called in the else
branch.

Also, see my question on patch 4/5: do we need to keep gesture keys
held at all, or can we simply emit a press and immediate release for
one-shot gestures?

Thanks.

-- 
Dmitry
