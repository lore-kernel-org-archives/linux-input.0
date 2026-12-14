Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212362;
	b=q4fjaZjLnL+zPpJ9dC6PKVFc65qSyEMp6CZqS3e0olHDjqcvczNvjR0F32a244TFhdiA
	 kL+1FroDXWigUI+arc9+S2X8cQ7kHPaNkX2Cy1bUw1LiJkJV4ZrJkz7awXpUyBSpQ3YbL
	 LRxeck++op4tWG7RyF1VGrE3WcZN9v8DFNzDKAscZJ0PCiV7fXyef7HnloNcwAOl8j0r4
	 tvTktTUKE/yW2tCK27h1YAJReD/TkQL3/jhqeM5kG8WC2pNIMXkmYCc7Bgd2p7oMICrIf
	 lcRhMcXmuMrWG4vTWBX/ojt1u/agKXdbe3kDw87qj2LXWHy7I+lVKtZw3YRv/QyRVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=WZWK3JQD+cpgorlXEPDxgG7uNjRV4hpXDPG2pKAKgkg=;
	b=5XgaFx06GAFzQEJiKzP3enFsiQntV2N+MxLom6/d8FR83lE9EXgVPC1ibKIVekK77oLw
	 xLW/hNt2XhkQ9QnV3y0HecBCOWj9MS0VNuAByphePxjyyN9htVnJ540zhqes+zTKsdtAq
	 VKsqrMvR0ReivTGwmHbsPJdL8nJyfTDP4AKJAHhgxYMBaoieBW13lWDAIHn8A+P7WBQ4u
	 vwFuCwoWh4/JjHUKCTQl5omn2cuphfgksRsDWxyNDn3vOoHAxjyfLxZE9PcU1aBNxaWLb
	 f7ikcla2ZxYmXzu7R8yDf4dt81x8o7aCppYHHyP+ixhYaTttgC7o72flMSYf/mijrkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJKGyIQ7;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524C0606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 01:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJKGyIQ7
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1731719c88.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 17:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797212361; x=1797817161; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WZWK3JQD+cpgorlXEPDxgG7uNjRV4hpXDPG2pKAKgkg=;
        b=QJKGyIQ7wYgqKU56y6YUV+VWu1c5M+eFxO6I02Kw+D1fG5Xd8ZvxgSh4E3voMZFyvX
         z6mz6Wwvl6BG0WzmL/gtNWHJYEL9o2v+N3sTq2AFdudIcx15+C02RyBRmhUCBCahGmBY
         MWRy9TUoTJWCSi30OTQVP9d4WpMCk+XK+czRX/v6u2AXzjtTSyyng9YDdjzh8GKC34uM
         JBHq+3jXXoIF9sOz9MoPNMqV8ke7qRQ9rdPET8nVFoxULIjOGB2+EHm76ZvdH0xXCWGr
         /Fd3H+URZCvCPTY81nRaRu3ZySWJEf/gdPkbgf01wVjd2bkWH1Aj9FiyGaUr91zTh7RV
         64eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212361; x=1797817161;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WZWK3JQD+cpgorlXEPDxgG7uNjRV4hpXDPG2pKAKgkg=;
        b=TBEeHyO0/rDf9F+vEKpejAoyYbWadRtDd2E1pxjB43vAw5ldzUSZCDwWluV+KvADhW
         geml0LzZo8tRrcKcPvMIsrVBFSreAoZ1St1y1uUzF/nsdBhp8s/FwswigjG5OxVHYVPT
         HKzYDhLFx6A372uveur4Um+ufWvxjvoalysBSLoL1N89uegiBW9NEL1/i3cAZa0Pgw2/
         JIHEibVgfhNDEB0ws79729B2qYMWu8XowQ0jqhOoIYDqFpyt/cUxe4hGlPXXHGP+O5RB
         EjrPnOBogw8v6fNWUBEVz1Z7fSGw4em1BtmH/IE5V2YCpV7zJRj5soBAnyW6OzPjTsY9
         ZcxQ==
X-Forwarded-Encrypted: i=1; AL+hErEmjduW3C91MNwD1hjr1S23ijvOxrjSLub9CL+YUPb2E/4N7gPM7OBzHjWpAwgUUmt4lOuKpPB/mT15Gg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzzoi8u8xq8b0M/J4/xu7bM7vVuCJxTDWe7oXya/O3NKoQEozf
	tJAMguJGrJMzIwgt3qiskOCqdGDsmDDta8EYCeEMAKYYJAwPtJti1OEy
X-Gm-Gg: AZFdTZey1pxrsxzuevC/b8bkAhu6BJOfwfkGgtP5G7lyLB2Z9v+eMfggtmk7HjIzFQ0
	LbP/r9OoYf5zb8TN6nvKSf40eolJ8ziAKoQU8xvthWkzVYEwvpQT5y1VWtk14v1GwZOsgrkflLd
	2IU11mYMF5fFbXMhGZV/LN660k1tpnXtbhn19/apo1GZfqYVnf1dau0LVs5iFQQkunI6GAaUhjN
	3KW7r/2/rNHdcFJF6P9QTWZcBfMzg0Sy9/wAdH2bM22tHade1d3MDyD+kWvCwQXO46WAG8a+w0F
	gRvu28qAdqYj1/+/ViaSrPvD3hU/I2FMr/JQFyMzZtaGpqZWWOKAA+OvQBetvHVmY1p+ClDcTRc
	zeFNiGIVWUBRGqxbQo7QdsGwl1kcvhdrFVaQbqAHHKd3UL+7HRajrIiNsc7od92ifpWRyWCGo32
	TIZHLmhIWJGeRYEyBu6zqNPZYg93HSOcuIf7BtDr4Jj5QK/jg+FyOVs2kRb3KI+2ZwWUzkQ9qa2
	vPU/+Wzf/doX5SLvuLnPFH+A7Ak8gfQMk3rBJLo2JahH10klbeV+hBxB0m8hbx2k/OsK1hgjikF
	vhs7rK3LgXSKbdwhwKF3QyIFvPdfeHn0lr4Fmfv33NrohLWOtIwcb2J07hUQKhOWMkcQAw==
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr6765146eec.17.1797212361285;
        Sun, 13 Dec 2026 17:39:21 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm18336308c88.15.2026.12.13.17.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:39:20 -0800 (PST)
Date: Sun, 13 Dec 2026 17:39:19 -0800
Message-ID: <1f216dd5f65171e22d76c3659a548885@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: liruijian <li.richking@gmail.com>
Cc: akpm@linux-foundation.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ian Rogers <irogers@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fixp-arith: Keep the 16-bit negative peak in range
In-Reply-To: <20261210144727.1265192-1-li.richking@gmail.com>
References: <20261210144727.1265192-1-li.richking@gmail.com>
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

Hi,

On Thu, Dec 10, 2026 at 10:47:27PM +0800, liruijian wrote:
> Limit the shifted sine to -32767 and use the same conversion for
> cosine. This preserves the existing rounding at all other integer
> angles. Cover both negative peaks, positive peaks, zeros and angles
> beside the negative sine peak with KUnit.

Please drop the KUnit test; adding a new Kconfig option and test module
for a one-line inline helper is overkill.

> Signed-off-by: liruijian <li.richking@gmail.com>

Could you please update your git config user.name to use standard
spacing and capitalization (such as "Li Ruijian") for From and
Signed-off-by? A single lowercase word is easy to mistake for a handle.

> diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
> index 4d4f4a7d4749..c42087698192 100644
> --- a/include/linux/fixp-arith.h
> +++ b/include/linux/fixp-arith.h
> @@ -86,8 +87,12 @@ static inline s32 fixp_sin32(int degrees)
>   * The returned value ranges from -0x7fff to 0x7fff
>   */
>  
> -#define fixp_sin16(v) (fixp_sin32(v) >> 16)
> -#define fixp_cos16(v) (fixp_cos32(v) >> 16)
> +static inline s32 fixp_sin16(int degrees)
> +{
> +	return max(fixp_sin32(degrees) >> 16, -0x7fff);
> +}
> +
> +#define fixp_cos16(v) fixp_sin16((v) + 90)

Arithmetic right shift rounds negative numbers toward negative infinity,
so it biases every negative angle by -1, not just the -90 degree peak.
Using signed division fixp_sin32(degrees) / 0x10000 instead keeps
fixp_sin16() symmetric within [-0x7fff, 0x7fff] and avoids pulling
<linux/minmax.h> into fixp-arith.h. Since the divisor is a constant
power of two, the compiler turns it into a shift-with-bias, so it is
just as cheap as clamping with max().

Thanks.

-- 
Dmitry
