Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219046;
	b=kCOQjiJV78I5lRt1SbzDOKCSoaQZpKskeeW/JSFBtMIM9JYnXtVNF93kcuT8z5ClMP9L
	 xCTeEzgJkgxxZ+MARA2nAZjj4+gx9KVGU8EDOXPtEZ8QTUc69rz9IrtF1UC7YM9BAmFuA
	 aZM3l8gioT7YuQvEYW5HCa5+DNfBV/U5/ykmDFeYQko/XG6U8GeKLM10JvAUF35I5ODRz
	 Gs5z5XhU44zL0gKGm7gjWsp0E9wBTWmp588LVEZiwGPBIkJEn+iqiG5JWXQtjFmyXseb0
	 JrAjRiK43giRIv3jtiwg2NLuZ3dmYDLNqtTsep7/F7kqw6xm/79uNrRe4HrltmYVtWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
	b=U3hpUMgdoVaWLQLTTuwvlRI4iuMowhcHuYGTxUngXv7BIqmKexk0wT+7bIUYDI27VrSk
	 iVDF9QyDpR+/eWRpUbxlePD8kxgiZFq6WsR/6WhbMQqgzBFGDbHVpOAOI4EN3eXYjPmdD
	 XYSD8nCWvDKnMav4IvpoqDGdi/8GwsZlJkx4PzOl8gcFaWex/ruDD1/NN3oEj5jET32hI
	 sYpns754CDwLXgVgmGBmM9o0qsScrJUzdJSv2LuX/Hd+PVu4r08IsUX2Lk74gINRpDLfV
	 vkri4sGiAnPDELjRKxcBz1PkqpzsqF4G2dtWsAiseCLyl8ffM82JysJKC+1HMXEeMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E60vUUc5;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C3C606A329
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 03:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C3C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E60vUUc5
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2295278c88.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 19:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219044; x=1797823844; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
        b=E60vUUc5vizFmmvYAMjVHZ8WvpdhLzuHqyoTqz0UVNcew+MMYFMvCKnFaiZTxE8w7Z
         KcAxFifm39sqBJdMvm9RINZZOFVQ9o4/XeRSHa4IYGJ8gCFdOgC6HdaQj9Y2OGvEatys
         N9bePTYZz8CMXIEM+EIiu9p+IGC48W7BnJ70kkW7EX0vZsDuERK9b4YmeqLQQyV/gI5I
         TldslyM6rwfHlELdZkZkljU5MEpZFLp8c7+kgU8Tk5YImIt/wClbtykU7Ct/bJ0XcNF7
         CAjCQctYufODLBDlAPzy98pXJZ3w+cq5CS/+YX155V+ALJKdp1mVtyzxssm+jwv2fGLj
         IvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219044; x=1797823844;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
        b=jAE/Wvs+XMddMOeITO2pfk64ZnrtK0D7BwM/EfOdiQB5s6ivGxXdnkFo778//KUKrp
         fg7W3H8GNfaupHmY5xzyfhP9i/ZgwqqJY98jATab09RiJ3PB3o2LrgRPsBET0lw2EJC0
         8yhVY9lNhcD2FLMiFW1/HQHZYDlnh0CqMVKA+/XeCEafQH7Ld5oALEVbUEGX1W121dur
         rPlD86MTi6jfMPSAbFLadqF4Ho1mMeGkhSznqX8tYENBwNsC9oyj0QLLKgMLoXh1h+KP
         aSBQBnfVIRqlrO/o0qpET2guxd3wrQXsx8BFfK6GzfPLhvn3v4OhmJ33TXm+bfRcVn9q
         +BtQ==
X-Forwarded-Encrypted: i=1; AL+hErGtogx/idzLtOmaXaqP0zaH4qhojAYRCVC674QN/6VS0VDjnoJbIlqnbk06sy41nalL41XCoCDZlT2Q3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9s892GZg83MYA+TJrzOlTlnhKa14AvpxuOYrSC906SxzijIz2P
	PL9ss1QUYPdVYpLuCvXp1fB8jFP5TWGOV9e69ezNFHbvytlRVML2vnIk
X-Gm-Gg: AZFdTZfXURw7r5g86QhyUub+vrHripg4gFg7Jbw8GHkAO9v/Q2S4U2V7zGzXvATwhJe
	q9h4fyOz8mod+Z/XaXYM7LUYGsXjzEdG5md+QgIQZ0APwg3z/x3qcrB7JdrXCxXmr+5LNdAXAo8
	h2s6BxVpe5x0fBXUuTEnTLQC/OOeAaxLuNPT24A1muh9NVqlHYppMQ2+5UrCJO1cNtcBiW3xrtf
	dU6VuQQSzpZt6IwBFNq/rkF+Gn0Lda7qPDD/7XSWuB37s5Ydvj1VsXvfiiff9kHRHGXhd1UU25m
	G1fiuJ/9RyB5wH7IPPtx4NbLoBkAg3TVc69om5/WMehrEiyIxzMNrrwCH0AiG96CYZIkiaytOc8
	rI/OQ4vH0p2jPgFqGXxM7Q6CNYoV8e3vtQCzE57cpXXmqpwtnaKjiiMOvwq7aPLti8axN4G1592
	uEfPTN+wfVe9G7qsdtOWJlv+PBcUrI8WyqxGnY6Miw06DHrUmkzRr38YHaWN6pDM+6ImSe//xg+
	XGAo3pQtXXfpEjO6ABQ4oBU8bxLlaW87yBqUNRaRGZISuVkN49VM4oHbzA36tSsPFxax3ywj8kO
	uN8aO4ryPUsXxRHinsx5rs4m54WctSb362HSY5rgcdf9VB3rd/Bmy1sncvCarP4WpTX4vVXWHuB
	hTIysMqqSKc92Hw==
X-Received: by 2002:a05:701a:6983:10b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1b75df6a91amr1802018c88.13.1797219044354;
        Sun, 13 Dec 2026 19:30:44 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm11315957c88.11.2026.12.13.19.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:43 -0800 (PST)
Date: Sun, 13 Dec 2026 19:30:42 -0800
Message-ID: <33d63567ffec9a60d59e5a9585f43267@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Henri Ommer <henri@ommer.net>
Cc: job@noorman.info,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] input: himax_hx83112b: Make reset optional
In-Reply-To: <20261201195456.12571-2-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net> <20261201195456.12571-2-henri@ommer.net>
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

Hi Henri,

On Tue, Dec 01, 2026 at 08:54:54PM +0100, Henri Ommer wrote:
> Some versions of Himax touchscreen chips do not have a reset GPIO. In the downstream driver these chips are only reset for firmware flashes.
> Since firmware flashes aren't implemented in this driver, resets can be skipped.

Please wrap commit descriptions at 72 columns (here and in patch 2).

>
> Signed-off-by: Henri Ommer <henri@ommer.net>
> ---
>  drivers/input/touchscreen/himax_hx83112b.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
> index 345ece27fe74..d9d57ebf5123 100644
> --- a/drivers/input/touchscreen/himax_hx83112b.c
> +++ b/drivers/input/touchscreen/himax_hx83112b.c
> @@ -132,6 +132,13 @@ static int himax_bus_read(struct himax_ts_data *ts, u32 address, void *dst,
>  
>  static void himax_reset(struct himax_ts_data *ts)
>  {
> +	/* 
> +	 * TODO: Replace with software reset when firmware updates are
> +	 * 		 implemented.
> +	 */

Let's drop this TODO comment, it is not needed.

Thanks.

-- 
Dmitry
