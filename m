Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011984;
	b=cTgEiXWM7Wkh67lxLX7C+z6AROkHXm5Ggc/CmYIh2C2jgQwo/ZGSu2a4plCkbIzgiRiX
	 zA26JWwuaam3NJIBxFQnkhDBN5jCpug1aSr1/9/i90SKO0zI3Qyk3sHzvTsgJk1EfP/Om
	 lExGj+3KsgHbyxJgjGoP+urb+U0sZyKBcz77ZZadXWAARuHqNLZvpQI4dv6rKznoZIOzK
	 PFAGE7MwEWX0sP0IeFBXI/LhntDsqQ5XtmHVdogesg0z9Hls5wUWtZ+0Fzo2g3jSsUQu1
	 f6ElnXVyiFJklPt3FTVulocH2c/IKQdQ6Pfh9u+3BXjn6UgNYqniFhvljqiYKRXFN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
	b=iXtJK6IpKzQTQsp8kK964hdotNx2i9aXvVZv/upb2Dg46i26/ukLRtE1+qfqm2BOcyOs
	 nzJqUlEvSzRKNc5XIEw13b+BElhHOOt1DdGK0bsPGI4HBCfw1pqX/Qp7gmzLuQBskycM+
	 cfVmZ8MJru0K7JgE/RYjuksLUKXV911fldYXAo+dvv4RsTi7bijLQRaXesEZSBsuFjLnN
	 N3LvUqzIikljUlnhoVOPQTtFzZk4dJhink4zFLJyHo9Ax0UxYyD/suPp11hpKgtJGUdxs
	 38sCpRN+zQOGdZX2g6cyEmsj2NOjBzEas0+zBBCF7Z2zQKflMp4r2XovmXZF62rr7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848F5606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 04:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848F5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so16395661c88.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 20:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011984; x=1796616784; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=0sWCHI7YEm1wRD3jfX3vL09EW6BBMkgVsgeWxSacKTVWuDzuzODsp4SdKQKeGsFZFP
         Utm/cueS5eyQDs4GN0UWE+R4vTS9ThtrQoRLaAlAdZtpBetWkUr6HeLDP7vAj9uxebJi
         W/fhZpBjcP0fKZ31vpCX3bCQIA0UuzxF9342M6shH2lfabVyzLIvx4VryqiuB4hyVUva
         GS0scC8QcNAXZjQexQK3dkLwQWASPhnwzz4GmW5t8Y2+q7UERPbN776rNZ/iBpsUb/tP
         5TRxv1baC6wv0/ls+xfUjs1UgGUDPg3uie4a7hmGLROuh17hygtpvvRuzJVMmLOSrGfm
         7xFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011984; x=1796616784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=nFnX7ztSl+pMtf15Tw7kD2FbvLM588BBWHUnD2tGcy6u+zRP61HKqVmOZ9nnpx+pXz
         EiigZNdFu4/bVB+iH0I4hioeVzxDpTH315dstd0zIK4Xeo6oJX0Xu3orVwVea92T+iEH
         8knhUUfijIGhk0pBcgrywdxT+z+czy9C/6WSa69YvcVlQTykny/PXJnF7iuPX+rSbO2+
         dJz+65mUe6KBeWx0EiOM3WXyuC24QuUqJBmvzHtOJ+S6ZqA6s/Ot6uS3LONHQONPmmG7
         uZetPREZ//+DHhqVyYfXjPP0Wt079vS70zDhp7Pg5EeU/rIN2lkHSlm3FyJO0HYlxppw
         PR9Q==
X-Forwarded-Encrypted: i=1; AL+hErH0ep5Cjxyeu6BH45Dk3cKV+lrhxlvbiJP63csHmZiFjEvwd4t4aZjE5LcPCjL104wbwBQgRXSlV/JDag==@vger.kernel.org
X-Gm-Message-State: APuU4Z/REisxufDxaiL/tW25f8ncM5QB7V72GSYHxJcNFMoRVgOOSzVP
	d0/gnWyachxa9nUIffkk+2LOMrxhrASzxdJLbQigM1BmOp2euTviR6gg
X-Gm-Gg: AZFdTZemXxyTjtwDK6S2RamQvRC1wJcGCWwwdsQOEqCLyWaAxAtRUcDkrMxnGAUpd/t
	I/E7/qr3Lz2tZDwQoqXYeZOeMalPKDyFuMRqa+P6ia2kH0T2NyhmZdbQzlvuIQokFF/d6+vVmMB
	JJuut2SZhLo0UViYrd/zecJyG0Gnovt4IMgLCHiNi+Vc1q23KJ60ySR/YXS3AW/HWtsT4ZRuR3c
	cuj7NrjwAU4MgwiUd1zO/mM3J+oBgGguQN+Y/3FAbTL3X2dSbmr29dsGEyHa36kx8uZJ2g9ftPp
	6Ue8gmxNESShqdtacVIGG1RMy83TIipZwL48GCJIP4elU7EV82QErSL7FPpgQAoUUXJ8HZRTMsN
	vNqTMJf3JzQDvHDlYO1oj1RpKtx2JsmI8jq1/jmUkiu/wJq4UA7UD8o92OghXej9KFm5BsBrE78
	tsm0uOd81lreEFR6ogdMqnv2jawGKwWMSrG05ci7xgqdZ5LT58ajhc7K7rviG2c15JMW6X5DW1+
	XhNYr4cdomRPfb3kX302lFVixUclG9E2ae/l+/YJ7q7d17uwjqvJgjhHY+xYpWrLldJOhq4Hgvm
	muWP/znArhrfEEFA9XDS3s20y4oziGAOydd4KyEhQGmgTte0R9mcaDhHADMEqivBEcmsLg==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b556898c1bmr32085936c88.15.1796011983660;
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm72090659c88.15.2026.11.29.20.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Date: Sun, 29 Nov 2026 20:12:59 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
Message-ID: <awz3XATT4k0l4T0Z@google.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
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
Content-Disposition: inline
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>

Hi Lukas,

On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
>  struct s6sy761_data {
> -	struct i2c_client *client;
> +	struct device *dev;
> +	const struct s6sy761_bus_ops *bus_ops;

Would the driver benefit from using regmap instead of
hand-rolled transport accessors?

Thanks.

-- 
Dmitry
