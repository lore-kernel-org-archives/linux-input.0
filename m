Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741680;
	b=jVXO/2BaLcFPW92xqZ8LZSm3Gn3jFAjkdO9XsRxHwhdUqTIpRsVx0ZB+hCEr2oZn/guK
	 EDITs560O3YYDw3/2p+k7ubek8Z9TM2/GwpA3H//x4kgpi+x/ExbOAWIIViNjbAJ5onDf
	 lrQ5LglzP+pRxN7HGuV816hr+Qf4TIDbDIxLfbkRlgkYNn3Fk/uj97NPSaFJ3t5i96dz+
	 IG2LpZI2YIN/IRfcItFxyrVdgj4X4keOyvU8F2Aw5Z3dgkV7S3Ss/wjjkr6Xefg//Gg73
	 24rViT4Os0yxhA8lSswxYa5lHWENBE8nkU2bebz0LN8gprlQYhjjo4l4rNvGf7hm70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
	b=I4yIQ3FWilRxCIu1r5Hv5FxlGtDYUcqeKIEetvla4MI0ce5fr50CetVAfopjsnPp0v/9
	 0lSnSakcsMgyQJV89JEUDLZKgZXxh01WrPr0Zsz/y1rGxiv4psPac3GC85Wtde8sS8jUy
	 LU5n0y3cayhP1t4yaM4rO8DPS3Gc7DiRmOz8/0WQfxcBfu6zMU2dpWBDz9XTRrYxV50m5
	 YtBesXZIOFxQ+xPvv/lxm7ui/LzMHkRDuWWyPlTn6E+YH2mYNC5mAZYooAKQH1mE6v4uH
	 uwjfcNrsXunMtvIw69Gez0XGhwLiThIF5+yOorvQd2pHL4ps9+lwvwbKjiZoWarkUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGb8Dngq;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0FF606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 04:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGb8Dngq
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2897003c88.1
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 20:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797741679; x=1798346479; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
        b=xGb8DngqWMps2PbI1YXN33rv8zJ8A4773Q1ct4DU8CdQcW1tebNu2+hiNebwzH5MV2
         1doBok7RHwDlT9IDPaY860Z6mHd8UIM2QI3Q4O01AHVENr+XJV/zRoInvg0BtvCAlPxP
         ZoH32doSQGUjCYalL5e+KgUp9e2Vp3xROmQzMZjY7OyQrCuzmqKWIKg+BMxxVE7FoEh1
         xa2Ztuw5fr5eYPtouptARFkJW4NBoEVOzoA4T5KKgDL0dpERQd+ptZ7pK0MdNx6zcK8n
         Rut/XGAxkzNenWFHI/aVHKQ1qfwPhnApbHhQ9kYILNBh1KQ1rLJbPOsSKRFejhXxLdOg
         HDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741679; x=1798346479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
        b=qqIJbMguXhp/dO43UGvBwBsY/52HFB5MHxClJQpKlAptAgLrnuH3Q0o8/HjqJ3yb1R
         2s0dXZcWrFK0N4vi4UW+HV+5JPkUdYljOPNUFEkFXS3l90dV5aeiZD9tTbHOt1wi5iZz
         caLmgASw7xyqsDE9DhShJeaGxhbl2DeL3kDMmFXLml5xTwtTEc32Xusld/hSA3Qsrzu1
         xyW5Zn3Km5oLBIgYRYuO1chBQRS8UlLJWhiWLekEnJrqYDJxidi9ekEEsemInD+Llur3
         TjZJ6J/bbOkawK68VlcoaAy+UFSok3/0X+74Wr8QxUzYDo3YU4mwLBGJjuzLn+hczi+5
         eUIw==
X-Forwarded-Encrypted: i=1; AL+hErFkMsHdvQ/YKAGCpZM+d2OG1UmCm/O8SUYBRws/yuvhMBVx+MBsmNV2I4xT3cbQBUulJ8Ij3astn3/PPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uESu85Hn1q8LNd0flp8umpIkCYvRzZILhFVPrSi2U6zO24+iJl9
	UqnhYIL2/+PHkcJYXjZ2BJSn5CKCTdHENN3oOI3Gh9BX4CKw/Xh6cKVS
X-Gm-Gg: AZFdTZe8gW1qe7GhKU50g2OGWrfQfRqRJzYVY2IhibDN9K9w860qT7+M+Ieh5ri383I
	HOk3PygDKAriZCZ9LBlS13atCZ66oXgMGRxC+qwMofsmfNx39tScwJnqitv3jNUwksBri3AvJKK
	Ejyzz2YzPt4DdfaPvyQA2DHBOVPzIZXy/wxDJKLFfc0gWVG1LNH7eDsY+8ir5UbWQlAKxyGvzCR
	nEDmZcml304mAwl+yn1RClD37WqQ+wtXO+z0j4EQcE2mfeQaspJ6y6259orEGY7+/opOKTBetrV
	aS1E1L50hi/PjKqflgdV3GmULw6XaBTqLtdHolyrtyTSwPW0WeWaigPpjCeBypF1G9G+UABjGh7
	DYgY/6a7rVyTLzIK+5FOb4uiKwONSLVMjA8RYWpFBIwnSvUNQ7cG/83aLVKfpsWkMRfIRnMezOd
	nc5OPsI2OuRi+NSZsBWacpDSx9DpHttyHfAzgrR3lbOLb7tzteNB3HfmL8PEXKCD3JveM75ofo5
	hyUHjV7TNWrI+0j0Bd8d9VKb08/xVF3Ou5Do3RIoGnPcVc5CA1RHCzEcuM/mA9tVCAyCnJS2Iem
	ZkNIgK2m+cmxjrGAwHrGWLaOeWu5CKhcqXrdZcR3RyEUzHexh5WW2dT0inFkIBH+0R4lsMqOzqi
	cUvSwVoKC84zWIePDUv3Rl3YdzOsPA3YpD4y10XU=
X-Received: by 2002:a05:7023:c9c7:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1c1512497b1mr3336067c88.29.1797741678683;
        Sat, 19 Dec 2026 20:41:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm12694674c88.10.2026.12.19.20.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:41:18 -0800 (PST)
Date: Sat, 19 Dec 2026 20:41:15 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: jiangtianyou189@gmail.com
Cc: stephan@gerhold.net, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] Input: tm2-touchkey - add support for
 cypress,zeroflte-touchkey
Message-ID: <aydcTASrDyNKrKms@google.com>
References: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
 <20261218-input-tm2-touchkey-zeroflte-v2-2-3fd597b5c092@gmail.com>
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
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v2-2-3fd597b5c092@gmail.com>

Hi Jiang,

On Fri, Dec 18, 2026 at 03:48:33PM +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
> 
> Samsung Galaxy S6 (zeroflte) boards use a Cypress capacitive touchkey
> controller that shares the same I2C keycode register (0x03), regulator
> power-up sequencing, and keycode mapping as the TM2 touchkey controller,
> but encodes events in register 0x03 as a two-bit status field per key:
> 
>   0b00 - no event
>   0b01 - key pressed
>   0b10 - key released
> 
> It also does not implement the TM2 I2C LED control protocol.
> 
> Extend struct touchkey_variant with bitmask_events and no_led flags,
> track per-key pressed state (releasing any held keys on suspend), and

Doesn't input core already do that?

Thanks.

-- 
Dmitry
