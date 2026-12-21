Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883145;
	b=bHm+VUk1zB08aJaAcSzUzn0s3eVorkvDqSZixf95DtMO2acnUkEQEp2GxZLB/NTh795G
	 oF3noQFcH+D9O/hiMjUDGU7NYzaGBQ+sElZ2h5c/NS8E8cwV9f9ildcCPY5+mJM7SCWy6
	 1amOD792zj+apw6SEw2ZpXdEB9RNav0H6agPQASbnNr+Z0YY0oQOSTzRg6bPeMFueIW5Y
	 T52SQJRNntbBPBChHHtw/28PsixuAOb48n9JDPjdBPQIhr8Jd1qY91Ox+NXMccTAi14W8
	 6qDkq7E9JnM4InIxUy4iCZBP6PbLwc9lTVsi7BIi7VxjTRPF1WxYG+Gz3OG++Ti1dAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tAHF+TITZ35IGaejvm50PMqt3Yg/bRRKhoqQPSvCUwA=;
	b=b7Vhy3bZamlcPmUmwCpCPEY7bVnVARxOdXU96lMFd2AsD5VFQZjyz9dCQqBKe10ZwHtk
	 qVDOqfQKWJ9JIocSXHlGA7HAeq8JJJzX8SHB2ljhbnja55FDDZ2iHeh9wp0F1wm2+P0pD
	 RM95RCuU4Ah0ko4fBIRL9ZxIOGAfD52iVX05S1wlerZIj8TNrCdRpJcCB6OBikZn4v4fl
	 pVt3WNgPG6XaRkZp28xCB+9+U2DTc0En6n90fCwL9HXpl7L6i4m03FyHqh0B3RElsf3rX
	 W1VFdWdH2QOgStMjllcFHkHrSSSuqmJf34k0+Z+l2ZtwQt4ZQxOOckVbXxhiekDx/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee8XwZeh;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72D2606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 19:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee8XwZeh
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so13083a91.0
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 11:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797883144; x=1798487944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAHF+TITZ35IGaejvm50PMqt3Yg/bRRKhoqQPSvCUwA=;
        b=Ee8XwZehDcbKDP3MrD8Jc9GhaOcCo8cmA5846mmFfdwqLPACh2XHCFCcF9REANhYtJ
         9qotHyyoKmDquhcFQbpENq9zF7uOAnZ91zsKrdY6HNamm+0aOGc2ApIqDRUXoGBP8MAJ
         5kxqEQ06y2KLbL54VWHM0gZiMy1ISyN+5C0eYzrjigkldqna6Vhm2LelbLMpxIE9Rx5I
         MIusIXa9D432XgoSBw/vzcnPMwDrxPFWZIzP6Axj6ypsPCEQTdJ/ZqlKELw7YyhO9i6z
         Phi9EBt35/U+ZkGAXEedEIAoNfo7k+/t7Krbwptny7bMdY/NaWH6eatOikDQ2j0B93FL
         cW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883144; x=1798487944;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAHF+TITZ35IGaejvm50PMqt3Yg/bRRKhoqQPSvCUwA=;
        b=EDJUNrJ0Xk2B9jHjtcgCixg5yO4N48EejQja80mbdLwkEK0LseCWpkndgaRzoknfGm
         8FkbRy9GpbsJx64ciIqiCMq7+i3XipiMO+Dz7xYfStAsh9RTm7z196HLq/7e31PUgbqt
         5cf7G3YbrRjPz1QFwQAVa/1B4uwa2dK866YxwTmEFQhb7hIRgLV0lhNQ2ExGK6PNrMWx
         2gZ973ZooWLqoNipzanAQ+9VJx/HId+xQ8+zM6Rjoz/jnY6d3OgogJ/+attPDg+OlJwr
         iJbSMrNu4Axvy8qqTmAIjV2seNaw/0rDwqIzY+wXr9yh29J2xZV8cK9WtVMeAV8BBzJI
         yIFw==
X-Forwarded-Encrypted: i=1; AL+hErHaznzmadH0evpg4tLl/qFLBECUrdMbotO1s+Nq5Pr29S9zlAiPDeFDICzzBTB7KMYsr64Eml0q5HtroQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFb7g98Gd1dgst/Cye5LPs1JgzwY+8THqht7RQIIJIUa9C/raS5
	AYBcLFgxT6icU7rsqZwLWyenNSzBBvjkVTO4DXajFVgXYaQJZ61Uuzp29f5sCuV3a4w=
X-Gm-Gg: AZFdTZcZsWJkXnB89ebEun7yNZg8GqB4J7us0vKZPvd8AtnqaGS8o8L/PvOoSMuctpp
	FnuFTdS9zrWwKJ4aeRQBl+vvLD2PmheCuteZ8rWfu1UYwGdQ/0MDB20d3Z6+JU9IwLIwqooj6Ky
	YtjuTxG7rjVzmmG4NB3v+j6FvD8X4zfA8vuUd6nZPkUK9+Pg5u7Se9hSh9/nFJ1MY8T7lBSsvov
	kTaqFylnLxdu0Xvb13u4DC1mO9j0tLY2UpYJX0i1BqzxAym4TYGN4DpstzSVDo+J5wx+lCNXcfK
	cp8WkArinzZ/+T1tpYARHslimbB53mvW6ouIgYdIqqAPScR/grGKadjRu1YQRWTxC4LhHZw4taa
	mgY7YddgSUsfgvx4KYtmeiRm+y9wgWc5xOswKMbofBeei6eBmFSzdwGgOH2vNICPbTvJjy1C0EH
	nJmwrSlrI2fVbk7JrB2C9+vCTgvPnCb5SkRa+5/NtONej7yFd+NjNqnSm9n+v2dmAmUyJCTe14v
	Co9GXdbLpgKtAfQ7fPbNyRqQIJr5sveK73rihW/Rk7gsFISJZzZN62kA3hiMpQ3SEAYk6KIg1xC
	ntRV3QKmixZ85lE/zkRCP1F0iyPfe8xD3uoU3Abb2XTcRUPTEc6kn5tinRYgKCB3kg==
X-Received: by 2002:a17:90b:57c7:b0:3bb:7a8b:5374 with SMTP id 98e67ed59e1d1-3bb7a8b5544mr3821519a91.54.1797883144121;
        Mon, 21 Dec 2026 11:59:04 -0800 (PST)
Received: from [192.168.0.107] ([103.127.20.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm7612788a91.14.2026.12.21.11.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:59:03 -0800 (PST)
Message-ID: <5ebc32a7-88bf-41a1-8b62-f83b2971c33e@gmail.com>
Date: Tue, 22 Dec 2026 01:29:00 +0530
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] HID: add ALWAYS_POLL quirk for YJX-CHIP EWEADN wireless
 receivers
To: Liang Haowen <nbg2974@gmail.com>, linux-input@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org, linux-kernel@vger.kernel.org
References: <20261012154240.33221-1-nbg2974@gmail.com>
Content-Language: en-US
From: sudu <delicious.rice1234@gmail.com>
In-Reply-To: <20261012154240.33221-1-nbg2974@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello, Liang,

I came across your patch while investigating another issue with the same 
chip--YJX a8a5:2255 receiver. For me, it exposes three HID interfaces 
and one of them declares the vendor-defined HID usage page as 0xff01. On 
detecting this in drivers/hid/hid-input.c, the kernel seems to be 
mapping this device input which is meant for HP keyboards incorrectly to 
KEY_MICMUTE, KEY_BRIGHTNESSDOWN, KEY_BRIGHTNESSUP. When the device is 
initialized on my fedora KDE machine, the brightness goes up and stays 
locked. The microphone is also muted. This bug report by Vn Vx describes 
the exact same behavior: 
https://lore.kernel.org/all/CA+WLfv-aeXTO_AUot5jF+YOTv7ZxKowhmcWTrx=e+3CUFXFDzw@mail.gmail.com.

Now, I see that you have added a quirk for this chip separately in 
drivers/hid/hid-quirks.c related to a polling issue. I was wondering 
whether you encountered anything similar while investigating this 
receiver further. I'm trying to investigate whether an additional 
device-specific quirk could prevent these inappropiate mappings, 
potentially alongside your existing HID_QUIRK_ALWAYS_POLL quirk.

Regards,

sudu


P.S. I'm new in Kernel programming and mailing lists overall. This is my 
first post in the mailing list. Please excuse any errors that I may have 
made and guide me for the same. Thanks again.

On 10/12/26 9:12 PM, Liang Haowen wrote:
> The 2.4 GHz receiver in EWEADN G5 wireless mice (YJX-CHIP A8A5:2255)
> presents its mouse data on a standard interrupt IN endpoint. usbhid
> only submits read URBs for an input device while a userspace consumer
> holds it open, so on boot or replug the mouse pointer stays dead until
> something opens the node.
>
> The same receiver ships with a number of other EWEADN models (A6, A7,
> E7, E9, E11, G2SE A, GS02 Pro, S7, S9SE, X23), so the quirk covers
> the whole family.
>
> Cc: Jiri Kosina <jikos@kernel.org>
> Cc: Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
>
> Signed-off-by: Liang Haowen <nbg2974@gmail.com>
> ---
>   drivers/hid/hid-ids.h    | 3 +++
>   drivers/hid/hid-quirks.c | 2 ++
>   2 files changed, 5 insertions(+)
>
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index cb7f16d..1ccdfa5 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -1633,6 +1633,9 @@
>   #define USB_VENDOR_ID_YEALINK		0x6993
>   #define USB_DEVICE_ID_YEALINK_P1K_P4K_B2K	0xb001
>   
> +#define USB_VENDOR_ID_YJXCHIP		0xa8a5
> +#define USB_DEVICE_ID_YJXCHIP_MOUSE	0x2255
> +
>   #define USB_VENDOR_ID_ZEROPLUS		0x0c12
>   
>   #define USB_VENDOR_ID_ZYDACRON	0x13EC
> diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
> index 96a36c5..92bd84e 100644
> --- a/drivers/hid/hid-quirks.c
> +++ b/drivers/hid/hid-quirks.c
> @@ -222,6 +222,8 @@ static const struct hid_device_id hid_quirks[] = {
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_WISEGROUP_LTD2, USB_DEVICE_ID_SMARTJOY_DUAL_PLUS), HID_QUIRK_NOGET | HID_QUIRK_MULTI_INPUT },
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_WISEGROUP, USB_DEVICE_ID_QUAD_USB_JOYPAD), HID_QUIRK_NOGET | HID_QUIRK_MULTI_INPUT },
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_XIN_MO, USB_DEVICE_ID_XIN_MO_DUAL_ARCADE), HID_QUIRK_MULTI_INPUT },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_YJXCHIP, USB_DEVICE_ID_YJXCHIP_MOUSE),
> +		HID_QUIRK_ALWAYS_POLL },
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_GROUP_AUDIO), HID_QUIRK_NOGET },
>   
>   	{ 0 }
