Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532288;
	b=nuUcM0QQTC3bv4s9VS6PfR8TP7wjTCEScya4W+/bNpfXAs2Z+HMS5w+Lpybgopqv9WKj
	 iUhQ1vgEnNgoeWLT2pGXIrGDpwQyQPsg5yD4ut+0lFcvAw/7Wbkb4oQHyRC1/0JZngyHt
	 FrHmgiDyiJuxjmF/xDEekoQwfKvlUbgirjtdGDuNB3zVrpLAKLZWKv5b+mF2jxu4RRODO
	 wWJpBG/hYMgJKy0s8SDeZGR7JVSwYulFApRrRf/VijVZTj7wVkIHAPzsVvJr/W2ivdSGG
	 csVG+b3pL2vdvSfGq3Nfr8XJdeDrfUz6cE6YyV+nJc+QPENClhz6TYKaRmEv9/Zf3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
	b=qnTk08QIFAZ8WGyWfU5eaw3VYRfULbKf156uafn9XzYGTCiL4JghB7WFZ87InLDgPv9R
	 Dlj+8LClLti3p+Fr95qCtm+S7FcYV/jKxjw5G7LxKvYx/0bAEiOb5GfbjacPobVviRFBr
	 ElWVVBTDcqFLC6ytT8P/3gaRrUU1dC0h58CoQ5TEJwDlF4+/wgc2ktU2tRRYcExPTxpBy
	 C2fKXDRl5VckZ1VwdJzkY4GiVzYD/7UVVsQ7CfacZ9KmHvBCYnV83vWoprz9OQW+JkOJk
	 +3kI333fdL0c1sxRyjZj9eVPev3YEFxsd+BOlqN4POknF+BHj5dTYNZuJwzKk/Un2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17FC606A321
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17FC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso3291214eec.1
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532287; x=1797137087; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=GzDavPbaXPZ+iBsSma0C5l/r/CBm7TQ/fF9VgUUSuNguBy5AB4k6WluweGarrhGZzk
         IbUAvTYJ+CEoayUyH3WB1ijvw9xdXTSQn6npKJKpy9bTnSWv5foktXfARFBpEWEAUq3X
         jznOWRtXNxwBjjWxnXgekKLH7+53W1618WhYD62WLTySUxStG9gibjRClB2cPez4mcTY
         J/k1mahtgNIg5zX6VAikaO3YQUqlcow2OVdJhYKhYSrKvgB/CE4YIu2VkV1x00EkRfGq
         3qHEZw3b3pJziPnRoGqZ03zejONwHZgQFd5BhxTsOGuH62p1yilzhIiUgZgH84CM4ahk
         PqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532287; x=1797137087;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=yWtraNxkSx6OHibPxcpz3YdWSLL+jXCY0nGDJcTxjfy5WvEKSZtz3tt2QKyplR7QSX
         PGoh3smJ9Z5dKg+Q1R4KQMnvWPGIZCD/zD/1YePdMgMI3gCGuH8cAFm41OZR8ak+TVCw
         yv92AGTJEZrn4ML7Q9nMJ6+IUD7u7b6G6ZrAjkRt/V5c5xiP1l1WVlw9pFTqYsCKKi4c
         oU/1XGypMl0rRLxwpgo10kwhNoATPnViuo3vH8PCaGFWbmxbm8C+BXJbjaH7f4vccB5G
         jBwRtEwbEjqnidphPcCkXsH+PlRGrBTPrMxodU3HlMRfu2JPCah4Mg+4G7Y1clB64EFH
         QwUQ==
X-Forwarded-Encrypted: i=1; AL+hErEBdOEimnbVjxZls1U7T5tcFACJMZ3aT235UKDHJm2VnGAT8DKBw0RrkhgIGGEqFC5DI4m4U+xqP56Zvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2e7mI9jVuFmvBD0uDKC717TU7pGaC60D7QqhHq4PN1g6LtSm8
	7PKa4LA1FW1WxXUBLdvXffpvbkOtqZP5Kowgvmrb4gIVnL6GtNzcwzhp
X-Gm-Gg: AZFdTZcA2qByvn8NiNJoKnlWLQ9nP4hNu6QiMZ+p7KfGGY0chIJKW84zednNmUD4qnC
	5QHAlN2aGF+hwvufRE7Jxw+UYOnmUbJq/3/oOCtBo5d5g+7+BdsE37m1V0S0ncxRRexlmWbHek9
	naMvHGWlJHtONTkdoPVwodKWBdspotAkeUV/DhTuDIoFRF3aQlcM+u5noKr4vTA0JNbtIhSxgN/
	6hfWW3t2ZqIQn0I7CF8Myg6uh+jvpHyZyA8FALM4ysgtn4X7fxsKzOIS+yM1VlXo0MLV95sZX6i
	IIFatUFgITP4c/kCWXzn3xWeY/WZDiuSyjhA/AXurwYvo7Fa7Pz2bfmBEqAVCGDyobZ6ynfi6pT
	jdKN0D39ERJ5P7wJm58eobCO2lvWQAIrM7N6aOri7NEIvFUPWSPp9DAt2UctZaMQGPJ2pWldHyh
	es95HqADuGz4y7RCKUxrTPWN7xr6Jp02Vt3hBakH8vFO6CoMX6TnSsz/jyQCxnDSRPOqYis9KOC
	bvlG5wYckU77ZP3bPMLs9Y69YRf5z7m3L3ZugoWv+3odryM0qBkpaS9bhJSWTw5jpoOt6trlUDr
	pLi885q4SSS5cqd7Q+2JbADSnqVTQqSxYub28ZmsbzYWSt50x+uItFsEWeydQ7pqOFjYVg==
X-Received: by 2002:a05:7301:db83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-38752199254mr7383193eec.33.1796532286835;
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm26493058eec.13.2026.12.05.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Date: Sat, 5 Dec 2026 20:44:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
Message-ID: <axTnsH2GJSzR2I9C@google.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-8-0200fc77da53@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-axp192-v7-8-0200fc77da53@gmail.com>

On Sun, Dec 06, 2026 at 04:09:00AM +0100, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The AXP192 has no rising/falling edge interrupts for the power key.
> It only raises short-press and long-press events, after the key has
> been released. Add an axp192-pek variant that reports each of those as
> a complete press, so userspace sees a normal KEY_POWER press/release.
> 
> Set the variant info before the input device is registered, as the
> interrupt handler now uses it.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
> index a02cdabcf..739da57ca 100644
> --- a/drivers/input/misc/axp20x-pek.c
> +++ b/drivers/input/misc/axp20x-pek.c
> @@ -35,6 +35,11 @@ struct axp20x_info {
>  	unsigned int startup_mask;
>  	const struct axp20x_time *shutdown_time;
>  	unsigned int shutdown_mask;
> +	/*
> +	 * The PMIC only reports short and long presses after the button is
> +	 * released, not the edges, so each event is a complete press.
> +	 */
> +	bool press_events_only;

Does it still register 2 interrupts?

Thanks.

-- 
Dmitry
