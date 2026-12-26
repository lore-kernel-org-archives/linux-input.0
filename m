Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305512;
	b=WEUV6AS5e/YPtO7YVnT9Ta5e2fErGhZLb8eHfowxRr9KTmWFxRUgcoYEgCrn5nFGXQEs
	 AdaOWMf104JqMskPfjDhXcDu6/+yfSTYHM4L6s5MO31NOGnit5DrUTOZeq5amE0lDSM+g
	 0GFkmEGNIRrSWgL29PNn4zjy8KM11WnLFSNMVnZU+oPvEBLdZt6OEc2BSw4/E26e0Hvg5
	 E+7ItjfECh8lyTsOfeYmKk/+B3Xdd6VB4zAACP621Vwu2rFTvP4S74EIhzLmeakCTSFAp
	 XKIdNfGKA881dak9z6AdIA8uqe7eQcCnwz9g4jHGW5TZaR4bRvP30Ojv6F0WxS4s0Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hExjkWrOgmFAmc9VpJKMOHGlTrFDPBcN6vbld7E9QNU=;
	b=wG5WB/d+uA/lQEqn1LIb/2vq/LmT0mHHtHKk9lalEPltUKa3ZsYyDATnIYmZVz2LyZF4
	 R54xHoXIgaz5pXrbXOMoOqb/oqIBsyvto1vlo2BNesejsyE5wpKP0xRVhl/sD5cDlDdae
	 NSiV0NYL6MOoCKfawdyUJtgNhzdEoHU0OWukmKZnY3DTmohNEImnMpOKTFYgc4pTeyVke
	 z/7QrKsai70BF50tCDw3BcVwvlDmy4oGzMyI8KkCBkqMkG/JmjuSyyknC+L5Y8ka16RU7
	 BXYruewbt/0Phx7jEDc6ebrfyB+kTHLNigKWR9e+XCLMkqrduX7IeGZ0JskyLE8+CeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyqYctmQ;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000E9606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 17:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyqYctmQ
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so1454705e87.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 09:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305509; x=1798910309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hExjkWrOgmFAmc9VpJKMOHGlTrFDPBcN6vbld7E9QNU=;
        b=HyqYctmQ/mQ+0j2NjWbo/smYYv8Y6TMD1+cdrvCtuB5Y8IZYt7ca4UzYpO3GNS2yE/
         y0EEV1xbUQPBRLhDuH62CEwcCIF9c60DBOEJR6aih8rPDu2G2TMQWEK7C114iTOMHuy9
         HQry+Pr5yKEZUOn5RiiH2JlKwg/iSONpEl9D6/EDvVRQEcfLuqyVkNESRjRl0Z8xYGqC
         8S7W7yvrQOK92/7NE8cMmmZVIekn0ULudV5+9HzKod+OZYtWoRb2K42vN18OUNscjafI
         EfVb6NOeg6ktjgbHfxu9dBZdoKRdQgndqiCgxXWutyHy72a5fiDPZioinGWpf6oKCqCf
         88eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305509; x=1798910309;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hExjkWrOgmFAmc9VpJKMOHGlTrFDPBcN6vbld7E9QNU=;
        b=QO9QZn+htuLoBPWVDIK5BNVfzy1+0mAcWH/5JwpYfTfwcaWb00HeI6oCX20f/sNkiO
         Aqe+wRIJH22QdnsS6TirHIQZg5a8vS3KaJrpjSWyVrJLbkEkXiKoS6gedspbSo/7WtBa
         Jp6hm2NlFQa1U0pQWmXCHmGy+L5ODINtmGj8BqfsY5LM6mG0AX1D/O/qXgZJDQL0RBtY
         QAesA2qjnALM/rmZpJQOALcoWtqr6er2F3S0OWY9X2XcwsCiPQZyphnVJwOWGLWOk/4h
         qtC1gOoggsPkIOAUi8GWHQDBZY+dlXFokDxPSJ1N9D5UG88wWUpRMgpa7I9CQaOglAw/
         g+gw==
X-Forwarded-Encrypted: i=1; AL+hErFiBnN0cUHg0Biif3+1y5fsnariHljcbvfoQM6jemR+P+h2RVXmRHYlgBowvuIsCwq1+IlAq1Qn3im1Vw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXdLviPBk0dw6VD+v6yVFRTnHwPwkm29aOB/jRZk5P+yg2+WBf
	c9T/48S5Lq/9yZRAuoNTi7elvZClkyhW/HnyJSmOY4uLBcgDK0U3QyzeOxhaQg==
X-Gm-Gg: AZFdTZdrINr0Wwm/iNI1qGOgRe8QlVthAoNWVwfvKc0Td66/V2VRDOEL0Fpci35Npe0
	NuchhMf9fhS1X87teeNvFAwvWNKktlKlaZXY+k5SEBHq3UNljJuEdBKOOW8sYzFFTdpZ9PvQM8m
	+Y/PjGz2d8vpG/G2MkX6NTf1irI/FbHo9sSbSGD3vbF7o/IAmIvP6SeozYM4K5JpHBcScMxFGiE
	vcCjr8J9HOd49yWEsGeXLavbT5DbgU3eP7noBlrIGTp9ka7Tz4uUCBOiu1tG3k73K6SQS70kNRA
	GMxoyc0wkag7eei7hF67XxCl7bRXIj31lavXOx+OCOjjOAXH3qi3D45xB0XE9WQIke/aO7BtZ+K
	EgiIib8I4a1UnOR2Gr9Q7MwkjmDEkXN6/Yk5JZJpTp3TebGSVOi2hhLQ6A6Po2kluEr+RIzK7jS
	Y2de0weQRVE/hlzxeSOdWQ0Zkkh+9zIYxlkFSjvLkLb9eFHaRb7Yv653gWsqphCAVXqn3GnLmtb
	GmwP1dEHCdC+Bex11vRug0Bcg1lVkdc7HiHALI5rKVjCaso2PrbbnKDMpFyM70NQ2GqN9wRMtpa
	6RCJhAixwdQ0YmpTVk1tsWjiq4hHo1CwVmfiKSXu+goUXrojBGMCs+XbZ+g6n5rC/+P7SHsScMl
	gs/3MYbmw+ftHZ5ptVr9/VMjpU94ercOVf9c4pYMGW+32fdOXQhI=
X-Received: by 2002:a05:6512:3047:b0:5c5:80b8:cf1d with SMTP id 2adb3069b0e04-5c5a3d0eb7dmr3237837e87.37.1798305508815;
        Sat, 26 Dec 2026 09:18:28 -0800 (PST)
Received: from ehlo.thunderbird.net ([178.137.164.210])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8885sm4215184e87.24.2026.12.26.09.18.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 09:18:28 -0800 (PST)
Date: Sat, 26 Dec 2026 19:18:26 +0200
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>, dmitry.torokhov@gmail.com
CC: linusw@kernel.org, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_Input=3A_isa1200_-_only_?=
 =?US-ASCII?Q?look_up_the_PWM_when_there_is_no_clock?=
User-Agent: K-9 Mail for Android
In-Reply-To: <20261226123506.111265-1-luciano@lucianonery.dev>
References: <20261226123506.111265-1-luciano@lucianonery.dev>
Message-ID: <70BA6468-CB35-4C65-855B-7F988E021EB8@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

26 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80=2E 14:35:06 GMT=
+02:00, Luciano Nery <luciano@lucianonery=2Edev> =D0=BF=D0=B8=D1=88=D0=B5:
>The binding describes a chip that runs from either a clock and
>"imagis,period-ns" or a PWM=2E ste-ux500-samsung-janice=2Edts and
>ste-ux500-samsung-gavini=2Edts use a clock=2E The driver handles this cas=
e
>by treating -ENODEV and -EINVAL from devm_pwm_get() as "no PWM", but on
>a device tree node without "pwms" the PWM core returns -ENOENT, so probe
>fails whenever CONFIG_PWM is enabled:
>
>  isa1200 0-0049: error -2: getting PWM
>
>With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds=2E
>u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
>on=2E Neither enables this driver=2E
>
>Look up the PWM only when there is no clock, and treat every error from
>the lookup as fatal then=2E A clock board no longer depends on which erro=
r
>the PWM core returns and no longer logs a message about the missing
>property, and a real lookup error is reported as it is=2E
>
>If a node has a clock, "imagis,period-ns" and also a PWM, which the
>binding does not allow, the chip now runs from the clock and the PWM is
>not touched=2E Before, it was put in PWM input mode=2E
>
>The bug was found with the help of an AI coding assistant, which also
>helped write the fix=2E More exactly, I used an Opus 5=2E6 orchestrator w=
ith
>Sonnet 5=2E6 subagents=2E
>
>Tested in QEMU with i2c-stub, a fake PWM chip and five device tree
>nodes=2E The node with a clock fails to probe without this change, and
>binds and plays an effect with it=2E The node with a PWM works before and
>after=2E A node with both runs from the clock with this change, and from =
the
>PWM without it=2E A node with neither, and a node whose PWM has no driver=
,
>do not bind before or after=2E Not tested on real hardware=2E
>
>Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
>Suggested-by: Dmitry Torokhov <dmitry=2Etorokhov@gmail=2Ecom>
>Signed-off-by: Luciano Nery <luciano@lucianonery=2Edev>
>---
>v3: Look up the PWM only when there is no clock, instead of accepting
>    -ENOENT, and drop the "clock or PWM are required" check (Dmitry
>    Torokhov, also reported by the Sashiko bot)=2E The subject changed
>    with it=2E I did not carry over the Reviewed-by tags from Linus
>    Walleij and Svyatoslav Ryhel, because the code is different now=2E
>v2: https://lore=2Ekernel=2Eorg/r/20261225173501=2E3334027-1-luciano@luci=
anonery=2Edev/
>v1: https://lore=2Ekernel=2Eorg/r/20261224102310=2E1983759-1-luciano@luci=
anonery=2Edev/
>
> drivers/input/misc/isa1200=2Ec | 16 +++++-----------
> 1 file changed, 5 insertions(+), 11 deletions(-)
>
>diff --git a/drivers/input/misc/isa1200=2Ec b/drivers/input/misc/isa1200=
=2Ec
>index 8885c13c57d5=2E=2Ec2042edc87f9 100644
>--- a/drivers/input/misc/isa1200=2Ec
>+++ b/drivers/input/misc/isa1200=2Ec
>@@ -311,19 +311,13 @@ static int isa1200_of_probe(struct i2c_client *clie=
nt)
> 		return dev_err_probe(dev, PTR_ERR(isa->clk),
> 				     "failed to get clock\n");
>=20
>-	isa->pwm =3D devm_pwm_get(dev, NULL);
>-	if (IS_ERR(isa->pwm)) {
>-		err =3D PTR_ERR(isa->pwm);
>-		if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
>-			isa->pwm =3D NULL;
>-		else
>-			return dev_err_probe(dev, err, "getting PWM\n");
>+	if (!isa->clk) {
>+		isa->pwm =3D devm_pwm_get(dev, NULL);
>+		if (IS_ERR(isa->pwm))
>+			return dev_err_probe(dev, PTR_ERR(isa->pwm),
>+					     "failed to get PWM\n");
> 	}
>=20
>-	if (!isa->clk && !isa->pwm)
>-		return dev_err_probe(dev, -EINVAL,
>-				     "clock or PWM are required, none were provided\n");
>-
> 	err =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(isa1200_supplies)=
,
> 					    isa1200_supplies, &isa->supplies);
> 	if (err)
>
>base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail=2Ecom>

