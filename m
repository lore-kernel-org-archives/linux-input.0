Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872844;
	b=Ynzr735qDG5HI70JzyA4sLecF7boqnVd2JpkXO0X/gikX5QUEVIRJnPmmVjhHlNzFOyC
	 w1ieUT8E6qsEbxNqbSzgJGaB3et4ISwZaH8SBJXqK8sFHWBsGZDcUB51+smTVtYiqFn+m
	 rPOUa8Lp5oSY0+bnCD/Pri4Bg7AtaZBDCeDvBu2zdh4imTW19xz0ozPC3cmKhcHlI5em2
	 A458fCwK7CxBbHmaIbiZEjnOmj4GPaylZ1sBusHWAlCX0W42N2c91IWir7g1s9qg0cjQA
	 gvoP37lzLXRKokA6HK//S2JxUS+/5nrxeaTIzXO1lBvcS+O5mMMy2/WrzcwmPIWzdCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
	b=5QizUAGOIAHAmCKmJIXxhlWLU7dWxEVOwFi2WnouhsMyWj+qWLFlDvYfvmVAg8+lKsT3
	 mnd0NoRqTi9JZ+m0QAQUDvivtf0Jd1aHhpcB5nqCkbU2YT7ddUQI17kDvwV8fMYIAKI6a
	 yprvZsaNR6UYjri/a2SEMrT2Ins1b0vP47D6rwxVSScbc51866XBAWYn9dhQlOxx5tOPZ
	 b8fgwhoGCC9EesVkR+g5zTuzV5SKcWhL/EIejsFUSByU7k0CkvBlq0exqhqk9lZwgKb2O
	 XhuCOyqkgYcsU5xzeQBH+EYWzU4G42ckdrDugyF8l8HEFqOTrjSKBd/9P+k+j/7dtpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WlvgUWNo;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93222606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 03:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93222606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WlvgUWNo
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so970990b3a.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 19:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796872843; x=1797477643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=WlvgUWNoVtiPWJ93+PVD/JrBsYqZx8v+wZGX07eYfUyJUdXuazR02h2pmuPx17HjwU
         seazJU9EfWbE27Y3XC1Rx0UYD3cln9QR8f+ShetCg4UsxGesimvPV7xygf6OL0C+Ojr2
         kaOXDI25U9R5sEEBgSvUCNDCMRgDPUgJ7Jwkc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872843; x=1797477643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=KK/n/4H3v3UCLGu2qBKUWaTkYojz6FKAtDC5V8es1j1NKjqQfpVj7yzp9owIE1od3Q
         3eSarSG8a1bc8XSEON95T5y+ItLBeUl5XCW6bep0vtvx/4TzhabtIkzDwIfu4M75spMK
         r/5rcfDzsVyCDeS8t8RsFV6P8vPWtzhKLh39Y6QjmrxSGBn37wyj8lYM3W8qzTt2urrY
         yVW7mnciczEOZqfxTQjZ1XUQap525rY+lXfKwD1mLBsLwWDgddsAKF/ZOyCrAgqutbDF
         SETWoPdyE9hg1jp+i328qd4FkwofGHDmz5mWK7IL1DQcgJs1879U11EuaLQJlzyNYLCD
         O1aA==
X-Gm-Message-State: AB4q+uH9azVWwzFbdw1ywP12Ul9jmoEeh55cmToPBdT/b4vWQscaCLVh
	k2XPM0i/zXo+VlFGjrBrDgv0GV37OMKJ0ArL80Z8AKZpoaeDmVP45oaVcAZQRWilWmvaWy+KhZT
	iBys=
X-Gm-Gg: AZFdTZf1V7vq/8Gk4PPJwScwlhdBUU67Pf3fALK9HmdJ40HiQB6x0luZou4HBn4eoPs
	fKLeA02zDvXIUlU8lGnCfeYFPHwo4CqTx4fPGhegCJB3ae41FFibKwN/ECryEbj9M8h17hkhXtF
	WqArckG5JQ5eGHddEiMCbtglsJhYlUu8EN7tl11fSofx90TaHk+XnkJ5PN1CMfttSSLaGViZJJq
	P2/az8oVp5yqdG81FE0L1WW4fxDw+DunOJwo6Aef3z5EpAjOPU+RZ4e0Pw6CmxniXIWWaQphYnM
	hDACA97+3h0L7dKlAtusVfWMAhY4ofu4FL+v2w9LX2lvoctPtHFDg/wedWvFTMINOaNrwxsEONL
	fly1/58EXKum9YfEDOTzHh1zw0x50yKcke6I2R/FaRddCPipQ9wLXu1Gg2+FYCd+uhL8IVDrtND
	iRpgwObI1eXJFORv+ixJaZWG8737FmFZhC5EFnKSmk7NXvHtfQoaLZJova8emsT080uAbMyZRU7
	QEQ3dNRCCIMAkkegdE8NDYaaPd/eAJThnXfvLVnM/v6B+lES84y2zaHw+OfTfFTIBFJyUp1ElIQ
	7OjW96I9dLH+SOTZsd22v3UroMLgEoSW4vz9hMOcghxkKrryQqELz9CiX3W/546Uhxk=
X-Received: by 2002:a17:90b:17ce:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b86f6db270mr4415040a91.36.1796872842885;
        Wed, 09 Dec 2026 19:20:42 -0800 (PST)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com. [74.125.82.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357d62sm1736477a91.5.2026.12.09.19.20.41
        for <linux-input@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:20:42 -0800 (PST)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso2223279eec.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 19:20:41 -0800 (PST)
X-Received: by 2002:a05:7300:4718:b0:36a:15cb:30bf with SMTP id
 5a478bee46e88-389bc5aba63mr4807573eec.13.1796872840301; Wed, 09 Dec 2026
 19:20:40 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com> <20261210025628.3190701-3-liujianfeng1994@gmail.com>
In-Reply-To: <20261210025628.3190701-3-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 10 Dec 2026 11:20:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
X-Gm-Features: Aa3M54oEGl7hwe1ZXcprhQMso7n3-aW7Uw9CpgfgYJMFv3VE7Ch0j2HblhXSB9U
Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	lujianhua000@gmail.com, Alexey Charkov <alchark@flipper.net>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Matthias Kaehlcke <mka@chromium.org>, 
	Rudi Heitbaum <rudi@heitbaum.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:57=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> The Elish keyboard MCU (3206:3ffc) is hard-wired to the application
> processor and needs two supplies before it enumerates: the 3.3 V rail
> and the switched 1.8 V rail. It is not a hub.
>
> Register the device with onboard_usb_dev so both supplies are enabled
> at probe. The supply names are vddh for the 3.3 V rail and dvddh for
> the switched 1.8 V rail. Non-hub devices already remain powered across
> system sleep, which is the policy this MCU needs.
>
> Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
> ---
>
>  drivers/usb/misc/onboard_usb_dev.c | 2 ++
>  drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
>  2 files changed, 8 insertions(+)
>
> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboar=
d_usb_dev.c
> index c39b9c7de78d9..f8a993c058b68 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -591,6 +591,7 @@ static struct platform_driver onboard_dev_driver =3D =
{
>  #define VENDOR_ID_TI           0x0451
>  #define VENDOR_ID_USBEST       0x0457
>  #define VENDOR_ID_VIA          0x2109
> +#define VENDOR_ID_XIAOMI_PAD   0x3206

Use VENDOR_ID_XIAOMI instead.

Regards,
Fei
