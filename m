Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715658;
	b=QwNVm1UwpK40Np98ReYeuIXb1Yl0UMoLD7GEzj+EhwO0TFvk6F7NkKHcIg2nP7T8c8J7
	 p3EciLgmKifty7HJUHD1rTbbvpwzxNQbOx7KnH9Rm9RQeF7JWhVEIpID4mi8fghGvY1D6
	 MX4nnKlJcFkgpz2wlQssRfiToZeTE9T1t8JY2XarIB80CkyRKkabB3pf9dbukPt0mQN8G
	 JObo4/6eVwNhwJ618K+I7IWkc4RIb9hYp9z0oC8Ox6kUWla7qbyeMmZfV2Jv9T1kUiynl
	 lNN08c1tTvQMrnVZMmxRAzaAFU0S+94MBMGYB9U6V3yxP7ZJqw4z/w0Vh3tjZXRNzaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
	b=hSvR6ErnZVkjElAtOcMz3D1vPTGNp2p6lbnyWuhFzu0fX/+Kf8+Hq8ez3oRiKKaIMJGW
	 5cB0f/DhNt+VPrXMYjUtpNfYC9Cn/3HFFZderXnLiExEGkx+Qa+XeWkfM2VIM2tb0+6fE
	 dKHRokRFMpS+tMcgANWI7EKJw43ym4N52p5QShgISRtCc467ezP75Z5H0ndOqodWMGQIy
	 btowXCwIdK3QtzAn+lrrFRAJ+LrTIjPvYLaFV0GBr8zkO9Bv5+iztaNhmuUyMHhEwyge7
	 zSDj96XPqEDNZIgZsUrbJKw4O6t2ozQ6NqyjuMFB3z053YaXEq4/wnjz4Zz6FYS0cHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/q3WCEq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A50606A33B
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 07:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A50606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/q3WCEq
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4cd576f2aso31625147b3.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 23:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715657; cv=none;
        d=google.com; s=arc-20260327;
        b=FzXSEPHQIEb8UyYi+odc8blhzgbveDUjthSfo4GL7payMnss+Q+KbMu87RUWCGC/n8
         Yod1pZEl2zDOkJVvxNWw6Wfr7LVzBA7rNf3YswrfNDf5i5GX1HPZKlaR7wOBtXOS5pYK
         3LJKJGA8XpbMeBxo/1STb6xXrw9Pyj9aY17lpLxo/0m+sOQbs34ny5IDxY/qs6fHQpKp
         vN3Pr+GIPsILhoy4owExdXnz94xrRT6fxfGOkEgFS6OHuhgRtFyjhDWNmWd4jMkBtHTx
         ivvfd+Z6hon/WFaQJVr53M/kgrWyj0w2gDN0eDMc40zPexSLerzBfl+CJ04FoR7rXzHZ
         J1eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        fh=v9lrSXLqPdFmNKW83Z+Q3Li1oX2wcsx6G82sxbgwT0E=;
        b=HZqzsSyExbvQCE1ZCPf0+nmlzupgLaW6zB3Ed2NNgGfqlqhZNTlwCEBCuDu8/+0iFL
         B1yU1+MXYh2sbiWzCbnyF+eL1ha4RDA+qmNXkng5hfNeLWmnHq/9T9U5NflFXWQ34vNk
         OdkILSjtRhPcG7WaphcFhxawdagcz1VaG7qrmq5MROzoATo2wrpwSgsQfo3vN9BSC3gF
         Rm/INcw9RhL84VIOThxbHkbRlYcquLv7GavZmkVq+6MA0rF3vTbPJ4+qirMy8Fopc5VX
         yv62uLbhMaltZCFhzHngtExGAi3NS/R4NfxWz0Zi3XM1MwDVS1lNfpxnbyrml2kRUZ+p
         /GYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715657; x=1797320457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=X/q3WCEqJ93XrSGBsUAgeFamTH3F6rRim2kEjGTet2ktMvUrkKho/dB6kBD43d5awX
         iZn1tgJrueB+KHvRqym+Qdtl24hZ2m4hLFJpf/tO/v5rrP8rUsNRR92fzmakA1Z/XQa1
         oSgzWZiErTBTJnetfz5S9i6CWelU2GFRZRqxjXAjih4F4jCXkP4nlpO2MvIV7/304B6y
         y72SWmJHeYxnww4qOAU6QyZ1waE+DgtONhYXIALmpD48Be13ybN9b6P1LzhrvMc+V/+T
         2AOBUpFDSCFYyMfoTMggxt06/PVeM/xJh1MUDD8FBaD+iuvL7J6zhQPnvta89JJCHWuF
         E9MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715657; x=1797320457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=eZIfxQpzCRxwcYnVjuuLu1gIykoMyIDNh/JyfLkvsTUImXX6L4ClvRB2/QR6oSo3Rb
         fIofVYJiMk2mUKWRgYYJ0fTb0U2z5Oj6QiUOMPoFO2etx72YlF48dDb87onyFN0i4FzI
         +foUG5rPKqr3+yYxOVXMOWvdfUL8tJgcAwS7GlMXOYUIEYr9iO865v4m1zwBiqZqkxff
         1MOwTYUIcDW8zcszlpekCVBKZ8j42y5X0qP0oPjfnxF/4nUrMN5R3c0121XYehf3C1ym
         IBTp+gO1wqI1lnnEGmgFPM9frhxeSOzBoKCp/ZqzKVfI8BcU4lnGKt8tAF67tH8Db4v4
         Z3Cw==
X-Forwarded-Encrypted: i=1; AL+hErHS7ViSwy2836LYrYifvQ4NTxO4uH0XBya3t+9xlQzFw3QbtatURikb4+4NN2w/FPJ/0jxYHG1JyL/evQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGR4WTv7ASKqX6S+jmcd49IpY7JES3TAMahaoIKtKTi70M6c+O9
	kN+ipfbQVEU9Bo47Qi8C474r6eHmXIcVp5X+qikt6GNQWGr78Wu2+YxK4WDgrmbXv9oG2T02M9v
	hP/WhU4c7/NnbgVs7eJJcJeDQEUa7TY0=
X-Gm-Gg: AZFdTZeFrcOHmqTO0tEe3G6cmkbKtIkRgZ51OCSxq5zNIlIlHw+Owopj3KXt9XqZryj
	tfJb19uNn+yQ+m2UhO1OdPkzM5X0oi1CK9GxadPTCiEBrTOArcxnMfPm1t2rLu+gJHVyEy4E1EJ
	wlY7WmdyF6RUoRXbWXgdtR9LfZuA8hjGjB3oKVOUtrHGhfyuEJKL/y2X06kNshmNRX2Bq3xM2Gi
	gfy+WDIMvED6kbEHxWIAc0XHrxjWUXyxTkCM4EU40IEE9d9DeNvpLFT9wugm041So0nMK7Xcveo
	Lqhd5E01p7zX4KZsABTLW0HRzfp9paXx+5OtHOwBkjIQPEpFfle4sxS6yoISAXAoPjPnmuwkN1Z
	jOgO8EnMdx3G/5qKHoc+OpNJ9ra1d/NHEEKe+dZc7lVl8FPYoCTBpR1L4qkBGS1lyrGRu2Xf0zg
	ZEq+ZuE4yUt3mK9xe/5j0k/19cMQ==
X-Received: by 2002:a05:690c:7205:b0:8b5:cc63:8114 with SMTP id
 00721157ae682-8b660d4bd4bmr61234157b3.32.1796715657076; Mon, 07 Dec 2026
 23:40:57 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com> <20261207-untrimmed-justice-525cc8fe8bed@spud>
In-Reply-To: <20261207-untrimmed-justice-525cc8fe8bed@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:40:45 +1100
X-Gm-Features: Aa3M54qKY9b2czTLNcpJFDyqnUoNm5o7WwSeyTsBO5B1cauj8yr8iNjH3lE_avM
Message-ID: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> I'm curious here, where is the actual variance seen here?
> e.g. what causes a, for example, t8122-dockchannel-hid to see both trackp=
ads
> with STM and without? Different SKUs of the laptop?

Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
has a haptic touch trackpad (exposes STM and found in MacBook Air,
MacBook Pro) or traditional trackpad (does not expose STM and found in
MacBook Neo).

So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
device external to the SoC and Apple could pair any SoC with any
trackpad depending on what they want to do.

Their current lineup pairs less performant SoCs with the "cheap"
(non-STM) trackpad and more performant SoCs with the haptic (STM)
trackpad for business reasons, but this is just a heuristic and not
reliable enough, as a discussed by me with Krzysztof [1] and Yureka
with Rob [2].

[1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2Hk=
kAtoSuL0Ow@mail.gmail.com/
[2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-30=
4c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea

Thanks,
Michael
