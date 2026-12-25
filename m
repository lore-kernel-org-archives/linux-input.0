Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798196096;
	b=I9DoZRId0piLTwfrtCfhZX/6uJeMhgdwANOPn1jXThRy2usSK4aySCrp1o2Z480RZiEm
	 xwftryql9c8oAR9dDvL95tD0yS5rYCql4r4xzkI08Lll50CreRiOfsWnjKsZz8CHD/VuF
	 nlMqdXAqlI5gATcNU9l1BqXaMyjQJWeLMwRR3jKfPArD0pL33hAR0xDCgnlU1iOhVstWG
	 zAeHl+jH1oIWdRtDL/jxkYE96my3tgt8+f1R0noZU7WFixVfiZ1DgmoUvO+jB3kmtBZTR
	 GX2usUwsEb59I+vfZCMd4goR6ynBeX29K6A5nrYO7eamuMIYV7hSC8ipdtjXbkbQefg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
	b=Y9C4zQ0gN9SI9hORKwFZFrDyGGPim05fy+Su2XeFTW/pyPO8HBjvlOmlwT309mIpIU7Z
	 5qcnN96hEaZiXM86XiuMkrMBTUIxTL30hSjgE//L3exbDBALlSTQsJM6VnSiSapu81wSl
	 u95d52JmdvDiWOeqtKcw25xaaRwAG8DDp5wyUiIPAIxC2xX+UmiZm22DNyj4BXrcCSae6
	 WRzyK+doJI3YnG4r0zGqBVdxWEH48cT/JxQWRMa/RGBDAnfHNGNUFvoIT6lxYkTofAEuk
	 bpu/GI9rYjRM2OYX31z3dSDWnK9ED4SnZT+VG5Sd3UNLEqrmlgfGeCEN2M5UQ1cYkaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv6Gt8EC;
	arc=fail smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60241606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 10:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60241606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv6Gt8EC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso5679385eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 02:54:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196095; cv=none;
        d=google.com; s=arc-20260327;
        b=BPYWXdWaK+zu1nyMO3+HXStZgl0f6WqA64ZPZHhw8za2HMA9QMQMASfVkt1ksJf9HJ
         Z/yirmePnLq9U25Vr1xt+MvAL8Upzapt9Kd92afYzxJNI4gYYwjcFX8kqQq4LvbFL+gc
         iVOB6fgbRBLBD/+4grZB2fHlKix2eG/NEq8m2wJUPuOqefts237hAys6itedvgbMVvWA
         0MBsBZrV8+31+w3dAdjq9YGxi+k7a9rEA66PgHmnAbtQEekkwK9+xfuJS4WMeHu+GxbH
         yAgAG3mIrZfo6RANwYVJLYamfZje6mtCPw9MHORBIEokrubZOEvVQRIx9Nhxbxaj8p82
         WdXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        fh=m58u95ZONaQiZGmkxo5/LbW2f1ZajzV6glD1NWVnDuI=;
        b=cKqeHk/m3nSsBvXc8QOB3vthswcxaQUDodhuxW1gqf2u/86ANUFqRJzXF6eb2opeJn
         +0N1E+zwqp5NgP955Ei24VADL0XAiMwn9rilA0696UEsG6HIFHO6TvZMUCkp6jnz20An
         HAY9yeZ6msnGe8DkPAoTZyRAX5BxzrMWQfdo0cyJr6+GqpkRsuF1pmL1M7WeOdTd6Yv1
         l/D0wbJGraTqNUoTtVBpZRCGQBk56oRdqbpPnXSzfV775n75COc4w+Yws/robTqVStlA
         QUXSNnS5BVRXKZWK00z0jxwposoMwf9KIXFSqWdVOLuy+JxN0x6r0S2GS1hVCJfD62p3
         1wHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196095; x=1798800895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        b=Uv6Gt8EC+Hhaf4TmsgLgCUWeSCRY79VnzhS6IqcV6xpkpNbitzSWKEPHM8U2Jdkh+D
         zOqaYJhVWXHAJYRwl4vD9znU6liWra5aCmYrKpETJyDjrPDHzdzJDAzsjk+Kz0LfhEsR
         8DG5FsdRr65ClWOL33BhVK4NXu9+53yAToj9Po/gvtmr5GLLy3slHrjT/8Vetaty1/xC
         z1uThQwhfGobfzwUiufC3FNAr+L0AFR+ce1hYLKXaMchcBbdyyR5vL8Gv9KtiukT1Gc+
         Wi9VDbU5Zq81lfhNC21dWd/d1wss98ds2dKJaohWV3oVvd3BSLKbBxEI0UuQD1uz53uf
         VyfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196095; x=1798800895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        b=jhPwitaOcXvUnz5P/3E4yY3NxLrMJKSMNS4U3StZnbe0rqNroA4ASIRJ7DvCb+v68H
         /cUkeLSI13w4j9jrjO5eT4w86Thm++Ewa7Pqn0qN0IXCLug26LkjGqkiEqdsi5rh0pbw
         GxSfuHafhmP+tQcsRsy0Pz6LUX9cUq0it9VX1wY5CleI2rmilranjIt4yf5frK8XB9Db
         RrpqxSOUMna0zNeBjierRDv7eLj5YryovmPhEX6yRfsmYxalY0+pNBl9omVVnmInURMm
         01WP4ra+d1/nnO7GioJro2h15Ccbsd2ig3yewxuuXJQC9PCCm8wm9NnW8cMYRZvwE/LO
         gATA==
X-Forwarded-Encrypted: i=1; AL+hErHaQM88xbWsxbHt9SMmT2DcHGiVH7NHIxv5geZ66qtmYskTxyJDG+tikp4oKkEcWdeHrzS1TzkHnQorAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5fNqfr9sxBkVpqFaGGbH5fyDXmb8RWOO6o6NxuNPCrYeabk/m
	ijjT+EekX31JLw0uKcEpo97I+ffMWgHaBY9NdGKryBHugN0MsbKoxWzaYpiFd4PvbcKXRJsWO+E
	6xptLCZOSD03ElfR5lNpgbHyBbXnEw7A=
X-Gm-Gg: AZFdTZfvf6+HWMf4F34szrsSNHumYZmlHCMxzflnIeyd7OxrwcPzm+WXp//hONuL5ws
	0mjtJPodWCJpMJgwkRsWyauR6DP59+JZIOfS1dPyfOdIujaYaI0yLU62clvVnzl1cRSbCMzxXGQ
	0xhMv3VcFBd1qoXgU6gaDEQjVhT0N5gb5po52raQ0kCEGjfbbZSZw1P8XjzYfa4fq3KBqOA3uTw
	oecPe2uh/rRrazZ4xSccoZgbIqNXP0gN7ShpqXCrYnwNFoxyTk5HNK+AC6giCbB+/08YqN3Dkp/
	xFDdCl1kHrjDvuY3eq6109hbVKmzgKTeI9RbYzYlci820Ix14+IXGHFpIZympE5/wjnHWYDCUR+
	ti1LarL2q7sRtbxQeXwBdHzxGA6n34Da8g/07MCtc3szso8bNEp1xhDDaqpcWFdsCmRqAPcgNP1
	qzFGvRpEXZIFZutBwGuPT63sqSsY5y8Yv8gMKor6AjG+dwQxvDk3E=
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id
 5a478bee46e88-38b142e5dacmr17023553eec.0.1798196095449; Fri, 25 Dec 2026
 02:54:55 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102310.1983759-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102310.1983759-1-luciano@lucianonery.dev>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:54:44 +0200
X-Gm-Features: Aa3M54pumCjjgbu-58Mfho4v73ws0za3H-EHpnWRAdLIOa3znnPhxX-XvrV2Geg
Message-ID: <CAPVz0n3u-csFs8weieONaJn6ZQEOY1dRvBuDBCePS41U_DmASw@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
To: Luciano Nery <luciano@lucianonery.dev>
Cc: dmitry.torokhov@gmail.com, linusw@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 24 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 12:2=
3 Luciano Nery <luciano@lucianonery.dev> =D0=BF=D0=B8=D1=88=D0=B5:
>
> The binding allows a device that has a clock and "imagis,period-ns"
> instead of a PWM, and ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts describe the chip that way. The driver
> handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
> "no PWM", but on a device tree node without "pwms" the PWM core returns
> -ENOENT, so probe fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on.
>
> Treat -ENOENT as "no PWM" as well.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
>
> Tested in QEMU with i2c-stub and a device tree node that has a clock and
> no "pwms": the driver fails to probe without this change, and binds and
> registers its input device with it. Not tested on real hardware.
>
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---
> pls dont judge me for the AI, I already got another model, but I didn't
> want to throw away the limits we got for Christmas and already had
>

Hilarious, this made my day.

>  drivers/input/misc/isa1200.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
> index 8885c13c57d5..5d1477acdc60 100644
> --- a/drivers/input/misc/isa1200.c
> +++ b/drivers/input/misc/isa1200.c
> @@ -314,7 +314,7 @@ static int isa1200_of_probe(struct i2c_client *client=
)
>         isa->pwm =3D devm_pwm_get(dev, NULL);
>         if (IS_ERR(isa->pwm)) {
>                 err =3D PTR_ERR(isa->pwm);
> -               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=
=3D -ENOENT)

This seems to be valid, your model did good. Pls apply Linus's
comment, with that

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>

>                         isa->pwm =3D NULL;
>                 else
>                         return dev_err_probe(dev, err, "getting PWM\n");
>
> base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
> --
> 2.47.3
>
