Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143500;
	b=jT0IWszbplNyPY8ENBQiiSsH9xGaVVclbCaR1ruQUzNwHce2lqSr506pz59KlVTT0J3C
	 b9V6maghLJmC14TST4RDi0g4Sys33WxAPRi7r29b4EqcLnDAa82QYsCUX2Av+9YwvYeWz
	 S8A3tMRTn+YhkZJuBYzyWRVRgMhzCxK6AqRRRzLX4PLWZ2kGj8SWn8DUBm6FcORUw1N3H
	 eohXaT3vu1/H7+WAwZ2TRY0sG0ya5DBQmQN2apzl8DSXngd8VeDbmBofVYggPHOX9ayp8
	 WN/3OvroPPZftnf61QETugoluDmREO/fa9TuaIXl4tDOpjYfooUUY0pxy2SI4V+N0wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eU5r+hgcW1R0HA61Ds322Zh1JAfiw+LLDuHKPRdjcp0=;
	b=rOj/xbEMA0/GSZWbJW+COUhYgryk1p8WAQVASFH9b/sZWtLYLm5ni1a339nfIYpbyGP7
	 8V6aOZ8+duoRKZtMgw+SmJJHD7fm7bl+dpLtSzRE1+WXN71c9P6h4NrpoSj0TJTT6s10b
	 9e3ROgQI5djB65GvF2USZVqM3H2uE0IlUzn3ZboMcsQnnShOZFZuf1rOpX2UbYzGGbYcY
	 iI8Cth5hpE+kQFpxbJ0VMHZL6rHzD0t3qcGDXlcdjLE8wAA7rJXLYhYq94544XL2OCOMa
	 q9BFJBcILN4txFxaG7PNd0hVi1JKpNK/iliaLEVeoOgnFhXhPQvaSfWe+2dzFdFBVww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKt8Ald7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86923606A327
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86923606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKt8Ald7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so4919471eec.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143500; x=1797748300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eU5r+hgcW1R0HA61Ds322Zh1JAfiw+LLDuHKPRdjcp0=;
        b=sKt8Ald74bDa9iqyHddk6yakWkuStFu/2O8STwlfWsA8T3gR6yYy71+XjVqZz0Q8qH
         6JOFvbgiun42wfzmyZbniDCtY5WXoQ7GW+nsdkHymcJRt9ai/pI8OWdA8e7ngsFsdpY4
         49m16wziRcC7le89Wox216TISwbx3oxf7QfRF+3WGOM1u9cVNy7XEOX9uHx4Rm9CkU3T
         VbNDevqZ/acqzwf/aym/amDcg4xC+muZbhtZ0fYKQRNA5YHgFIMpTZkSFICbjT0V+odP
         a04AOXN0RMlnkOYmnDuxm26VjPxPVyoUUvS4DFI51lTHQ9LdfGpMLp8LIba00QgjVW6o
         N8VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143500; x=1797748300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eU5r+hgcW1R0HA61Ds322Zh1JAfiw+LLDuHKPRdjcp0=;
        b=VaCQYjF2frggsoSWor6fshS5HJIZjGjN8RVRon4HLFNZWLL/7lJS/LF3kDAy+P8IpN
         UcMAHV0bJqXZak27qUhCFBWAJR25CzrYjORsXuIdJy2QJu7hVXYI8kzgopeErD4hokkV
         jUVF1P6WmysDzrzxQ87tL6oBzLJHTPspRJKIwulkxpdIaqV2PqdPj61OZYItCj0OpF54
         Q473/LAqhtFKR5/wDM6Aq2cCM5J1bAgewU6ZZ5P9Z6pwLDzD5840FQ3jHgzhTlrFCBM5
         sJx1GPp9BvQrJKtNgk8Wt+0muNP6vkzGB0DACvlhcByUPbe93AuU8//1huM/eWa+QZNb
         5Ckw==
X-Gm-Message-State: AB4q+uHPABOUlw2dA9I7T4J3q8ofUuGVSmR9n1smXQ4KHs/TB0hJJwDF
	zEv4aw37rS+ASWbVZtFgUDRBistv3ErvuW1SI9iyw84liv0L8ft1gG9F
X-Gm-Gg: AZFdTZc7/lVcBG6nJuKAixv3NZtOwNGCjGPvl4JqJRpW0MsZ3u9S3Mq3ZZgXBX7hPuN
	etNVmNSqCXK8zVq/EywvEGjzkbIG3hkl4DkZRJ9WD/iERpGzFUkVsoTc8OI8MVuxmYa6gIFZ+O4
	ALsEMhPJMuE82gZ42bcBKTqOcfn3w0tPuq0L1ROOQ4DWMG8xQyfuYnMsPqmQOTcabJsk5sJw4Fi
	cX7BV3Ethu/xWpRop19+LM/KvtTfbe4cRHy6LbjEFlPCSGc8YxwINSYv98GyCRfUA2Mw10HqRxe
	tfDfrBtod5YsftHvTh9B62ebbdXLrMTozadmiFRImx3PSWYW4EylyVkxFWZpbmYVIEPva+TRhWt
	SaAEgoNu/FCcf6PJ6jBD9h+1YXopvmFqrcGnWkgDHWoRuW/o7n7Zdk+1v4TrNaBTpWE7j0ZYmVP
	s0K6FL/DggLbZaQWr9B0nQpeAXBHazn36425YqA5EZeqc8Dz36ua0FFLfaaStOj3Y5QngDFfVCW
	z7Jw8MNE2Hg0C1TVTf+gdXpPp91h0pjTUweYKDUactKTbkw4tA+n8HD63zKTtYdOk0jYUkBPvIx
	9T0g7lPa/bXRIPZl1QM9jz0mDAbxZDxN0tgqA+skk3yZClZm0XYGCm+eMDZAvILGgOSewIU=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr4667091eec.38.1797143499515;
        Sat, 12 Dec 2026 22:31:39 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm16742472eec.25.2026.12.12.22.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:31:38 -0800 (PST)
Date: Sat, 12 Dec 2026 22:31:36 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Antoni Marzec <amarzec@outlook.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] Input: xpad - add 8BitDo Ultimate 3-mode PID 201b
Message-ID: <ax47TgE-kw_FiH0K@google.com>
References: <MI0P293MB04383ABCF65F9CF75E8C98C0BF572@MI0P293MB0438.ITAP293.PROD.OUTLOOK.COM>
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
In-Reply-To: <MI0P293MB04383ABCF65F9CF75E8C98C0BF572@MI0P293MB0438.ITAP293.PROD.OUTLOOK.COM>

On Mon, Dec 07, 2026 at 04:02:29PM +0100, Antoni Marzec wrote:
> The 8BitDo Ultimate 3-mode Controller for Xbox presents USB ID
> 2dc8:201b during normal 2.4 GHz operation.
> 
> There is currently no device-specific entry for this PID, so xpad
> falls back to the "Generic X-Box pad" entry without MAP_SHARE_BUTTON.
> As a result, pressing the Share button produces no evdev event.
> 
> The receiver transiently enumerates as 2dc8:200f while the wireless
> connection is being established or has been lost. This PID already
> has a device-specific xpad entry with MAP_SHARE_BUTTON. Once the
> controller connects, the device re-enumerates as 2dc8:201b.
> 
> Add a device entry for 2dc8:201b with MAP_SHARE_BUTTON to expose the
> Share button during normal operation.
> 
> Signed-off-by: Antoni Marzec <amarzec@outlook.com>

Applied, thank you.

-- 
Dmitry
