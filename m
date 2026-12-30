Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627693;
	b=LW4UIVyhplBFZX/k47ldP5wU8Wg2L8t4rFoDaaeuM/4tHdExTvhOYPcdz+XnXgIScN9I
	 JPkobzWeXJgIBO24fq0TOhoVeksIHBqkNU38TyTBxHLGidjolD67WGWw2gWfOny4mEuNM
	 b3sXu7k9ds6xV4M604zSzK8mGv4iN7j4fiWVQkTVX0gL+gZ7CB6cJ+UE7t3lzulJZtKY6
	 +Ghu4TTLq9RQyyXZSNp42dJTlFT/2KwlQd6P3+/P62KKEOO3GTAI9nrbpuOPt8szY576d
	 vUShfwZ6b0YXnyJiW9QtIMiQhPG4HgN4ii4r8hog7UY07diqfehhcSyGhITY5aZjlUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
	b=CcLxb0C1A/i5EiJtppw+hq2wDtGIt4aUWNq7Ow/LzZcPOvEQhNl1tSRXDlbur1+Sdac3
	 u+UfkarlSwfHF+SF3T2p462ylNnNTAOpltS5RwVHOMKktDryWdgJFer5VcdThgE6wt4w7
	 +U/meEFfT0OijC/1vHzMTZl0XfTnrhxKadlt3DRwy5At39ZPririjsRqAn68wVewQF3Jz
	 qHuCopcU9CQwZS6lm8gipWnCALFtcVgc3zlPM9X9QiTc3jN7ZKxXuJD8zAcRgSycxeXe9
	 jxyTdwosVyl5vqnabZgCmDek0BZaRcaclZKWhBBTVRgRjF/WUkxAsBsTh1oDl01XTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlMxkGuP;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA489606A682
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 10:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA489606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlMxkGuP
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso11877234eec.0
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627692; x=1799232492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=OlMxkGuPbUnz9XzHvuG/xTztTSCx4Iq2WorUJ50n8StMkHs7NGxsci7KMrgz3R+z+7
         Tqs7Thd26/QbYbD8YKLMIXQbfYQN6cLDi67foB913BbnXkVhXGONqBdfMhFS0vF84hiG
         9QYIOQOkmQCS6MkXbf+D0IrOgTYPZYODwYB9TfruS43SIfL4Nq2y0Jk0Ac0veU6HtLiW
         qjAteDqofIJa6pKDyMAvQcMY5CWSAuc75FARxglGDmSGte3RssQBpaOV4ohpqdYlcFF4
         hpW/X3FRfBtgq5EslutyuPG3RwCSal+QMTGTfUrAykCPtVnljY5WVqMk+1uwmVFPftB1
         uyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627692; x=1799232492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=XOWUUCW/5wKXD6i8LhLr+UPaJdvhjZmE17fO+ekPcFW06kz6hrFvJGEfxnwDRuAztM
         beshhiWahlVY/wap9fOx0H11UhsShLSJinrEy6iNNmhQC8XEyBGTGMUioFf9u238xb9y
         VB3VUf4DcmL3XjuodruVTiuoLEI5Y7pyxgY/YJEpiknpmAPnBmChUQuIkmZfMq9PWCAJ
         taXhpTpaSFBYSo3/Emr8pXl81skYir15pbsXB5zGeik3j0mBayLwc1xCy8/nxveYKK48
         ZWdP7rUcKOJuNvp5hNzf5ZAfdBDdyGEEFeECTUeWWD/hx3xi3/mACoCEl17hWCY7+Tbi
         E0Bg==
X-Forwarded-Encrypted: i=1; AL+hErEtJKqoUWfzDuPMnhYjwtLIulciJ7quTFsj7WniWWyRKLu+VKYPHrK0aC3UjCnpZ3FJQHXcOfm+wZshMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXHijZotXotUQfkbOXwv2W1hQrZly5zXoEA4rncd6Yaq4VtRFM
	HGWto9c+datfG5cmzLpf95erRLRWt6qz+iBLf8rGcEYMz+v3QufgeHBG
X-Gm-Gg: AZFdTZc9ss/JofbR68q+LLJnj6n5ENkoa1djRcoy+Frzs8QNiDKraDKx9ndu2A1lJx2
	YILluit4OhzJ0mOI33U4zL6CVizo7SSyY++Uh7Ag0jcqqTbJJaKZD+SsKNh/NA2ZAwaSuX/NkSK
	3GbZfKTW7GyDEoKJkEPKyCXFAAFKhpiQuws6pYW8bw4S0Nw2nkierJH92KM18Dx5PPUuRuatED3
	rhtpWCrLfHETxqX2pBgCyLV9+vvyWNR7sUD9Kq7Xc5VeR/HmD7PajmAKXFDBj8v8Zo5AFQah/k2
	86uIKfhZTBSdf88T0eq8ekpSF/8tLURD7RBMQaeyEn6vJ4NgbZnQOYHVT139R9pIsTdqP9FK3JF
	S2Qqntq0blN86HpsEfgHAOwazfx/5ab+2y2f7mXlb2n697tRbsZo/D49Ar8z9s2jC3xKML8gE+P
	LZZqwMzOswJjumhGPqfBIL9ALUmaxl2mtypBzrV9n0Iz4JEpsn3k1/ZFor2Xx3CodYyzlOX3zKs
	l+iAjNGfrFt8a3OznDhBTDAWTljj2BxMRemGU4B0gJ4pa+3IyRiN/ODYYZgMIFVAUNSd5+b0Ena
	TW+e8wpvFzEFSfllllWb+6ylLGt9GtsHXflvxQDiuF9q+5Krqc0C4e37cqA4xWo8N2XKaDRh4yU
	Ik9ftONGzxFgEUS+b
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr25453010c88.15.1798627691699;
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm97859539c88.7.2026.12.30.02.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jakob Unterwurzacher <jakobunt@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt during system suspend
Date: Wed, 30 Dec 2026 16:18:03 +0530
Message-ID: <20261230104757.11546e813e24-utsavbalar1231@gmail.com>
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de> <avUGEQhSKlko0Fm9@google.com> <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jakob,

On Fri, Nov 20, 2026 at 02:42:57PM +0100, Jakob Unterwurzacher wrote:
> With this, rk805-pwrkey can use dev_pm_set_wake_irq with no issues
> (tested on RK3588-Tiger).

Same here with the RK806 on I2C (PamirAI Lapis One, RK3576, v7.4 plus
board patches). I use what Dmitry suggested:

	err = devm_pm_set_wake_irq(&pdev->dev, fall_irq);

Without it the power key does not wake the board from s2idle, with it
two of two presses did. I have not tried deep sleep.

My tree also has IRQF_NO_SUSPEND on the i2c-rk3x interrupt, and I did not
test without that.

If v2 of the key patch still uses devm_pm_set_wake_irq(), feel free to add

Tested-by: Utsav Balar <utsavbalar1231@gmail.com> # RK3576, RK806 on I2C

Please keep me on Cc.

Thanks,
Utsav
