Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105264;
	b=mxUE5/S64Xrno1XA0u7H/QzUF7Fa4Wkpewgy5SHQqjF7mOCAQQhOjseYnweISq9X61j9
	 8dDFXSMnDnOE/hWw+BwgphXFPQaTfnS2xS6h+SNhVePUZo5z2vzma8y3dO2kFpd97crib
	 /w/AZmMKF4qSzbNb7s+rQGWQc8J6hYS/Axt3fASS3I5vBMoNXn3eBnvJCm8I8n8Ys4PbX
	 THxBljVUhnkf/hA+h8QFkqAsYm7j4XQfn/4vwv4DLoqXvZ+TJ7qinwBsfisT9+Osa5Q0H
	 D3+5fXjv68RwX/Iji9nEQueDppRuL/yMN0IlYsJOfiy0GLwJMWS3vxcBh+yFht5E8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lKX80qtbP9CfTzWcjxBTFriI7C++ly+UhfBONZO3tUo=;
	b=YRx8mOwBf+BB+vI3oE6reoDo7DTWSEP0snvDtbNTRAP+xovzFR2LbK7Hm1nT7r5dBjIG
	 zNEQHS8Entlmzx/Ys1GilH1yDDLw1D7EbLQZGqGEbbRA5ARLka0iGx15svo0Yev9abnd2
	 HgJDngrAwU9NPfJu+fRJkcgQ1byak+Qj4YHvTYQLEziTlAS1Q2qCgEgN7XiJXhQf7jPes
	 6uc84Tmo0xt1LCo2zb+08MwPJ8BkxriYY5SlodWrUeyolN46s9GskWxjyh/t+eyDa3Cq8
	 PHWqpvWLH3KjlnkeGEolMOjn8WsrgJ4fZYaP/2em+XkdPASjfOoyr2NB5MM9P+edDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcQy6K0s;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A28E606A325
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 06:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A28E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcQy6K0s
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-14394530ec6so6739375c88.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 22:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105264; x=1796710064; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lKX80qtbP9CfTzWcjxBTFriI7C++ly+UhfBONZO3tUo=;
        b=HcQy6K0sOSSt8DFQxWFoFbwlEHLJivi2+d9tfYIGAUbo0/31pmp0JV5HzEBMTSyN4k
         5M2M6PbLavVTjNzNxj4s0ud7mKjdpZK6Be9A6Tsx6gzq23BO9LMtG7WAqcXv0hMMZDJ9
         9m6tMEGZbYACRUF1KM0GAKdMolvNNSyqto2UePI7zzLpneXBHxjF6GCaSIYYPyRdiFEE
         ABl/g+hc11W5oEYPEwgK6gEtXuVOVhWDX9yKETMfOuMi6Nr86qLwx0HVWl9tXq13342Y
         S7FumHh3aOGOAvxJsh5JzBShL8FeqFcwwmw7U2rP8dDEKCNhl35sSnkamKZlPmsrLfA7
         q87Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105264; x=1796710064;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lKX80qtbP9CfTzWcjxBTFriI7C++ly+UhfBONZO3tUo=;
        b=YZqKBeZARfjRbfVOrAAaHed4KP93uIGG5MfA3BQ89/ZhvPZFTHvD33Y1Eyqj8AlAKq
         ZPwx9GjxPal/YKMVmgqC9S8Vtq0kXKKuto09LNzZK2uvuJpwePiIf2khpAdweas4z4r8
         FrU5Tg5OsKrJQDVhzgsrEO5zU5yUC4ae6kqdRzgFil+uSR/T4F2gsK4reO8dcoXDFzof
         ilwSsxh4BKfJ3+lKev57VwJt42iMebswIu+RBQxfwbwT3n+FYMfzVH/5OpqccWniUZUg
         RgNZC7EVs7ubjporg8QLG86UtQO/X2iS6SgA68vCdGw6LhEQ5S+wttP/NaTP6JJY7nMx
         GI9Q==
X-Gm-Message-State: APuU4Z9luZrVXDbDlwuXI1X1Fi5NWTzrDnUwSncbWng08nwSrQTAqJOG
	JPop5zHTGx0ToYZs37jvat4izLC/7V00ghd47Hu1Nojma9nJehdT1xETIJdMIg==
X-Gm-Gg: AZFdTZeIgy+9ZBPhRrhMx/DVmWllsqhQmzw4aQxZpbgE3oqyhBfpOYe4fAIvQINIbD2
	+RLQdCXmtKb4BGy0bQriCRXj0NNQvFCBNHLUnu5/WrvyIT1diW9YKthrXnrPo+cxxpuYtvwO+Xq
	jSroZFFGnV5+dpuTX3vppcT1zABbGFjZbKVcPTXmrxrmBQ5bKnQORBxA3uoAPKBFm6DZ5ch0ntr
	q7zNZK0a4DXAK8Sd9TjcfzEFKoVjKPobwSBrWQ3RexpEutML53h4UFSQUS/wY/PgwFTZaUAUl2V
	XUqNZpxJLZUvT32xgw4hAS17V0GM00oVK8TLobNVMB6vH3QE8W/4PcICaMUK2WW3e5Rea51UEAk
	1EiKC/xGb+8sqX3ZuuxxUrNnZXVN+olIP7gxRmbO5bLGaIlnsF9Q3BqgvakAqBCN52EjSryL6lM
	emjCn/BviqwE2qpZEcDjgznBr+CZzF9eoq7QKybijacI7qXHneKk8/cAUiS8IFh8R4942JoEzJR
	z3HSYKpFyez9bOffzsLkzuED8dCd0Bm1U6EwpjA3uzP/3X8sjo0hmW1PqHXZQu8jV8ptBlXjZmr
	FlRUZT5liCLfNt/hWIQKKHJMCucGClz2+ab7K1jJdaja8ny0Hhb8VHJde2MWueWmD5zsGg==
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr31331266eec.0.1796105263580;
        Mon, 30 Nov 2026 22:07:43 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm117912985eec.21.2026.11.30.22.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:07:42 -0800 (PST)
Date: Mon, 30 Nov 2026 22:07:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: ili210x - widen the firmware address types
Message-ID: <aw5kJpOA_gXzX_QD@google.com>
References: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>

On Tue, Dec 01, 2026 at 11:52:12AM +0800, Aibing Chen wrote:
> The firmware write command carries a 3-byte address, but the address
> variables are all u16, so an address of 0x10000 is truncated to 0.  The
> firmware blob validation explicitly allows the last block to end at
> SZ_64K, so df_end can reach 0x10000 and the dataflash area is then never
> written.
> 
> Widen end, start, fw_addr, ac_end and df_end to u32, from the ihex parser
> down to ili210x_firmware_update(), so that the full 3-byte address range
> reaches the command.  Use put_unaligned_be24() for the address and for
> the CRC instead of the open-coded byte shifts; the CRC is 16 bit, so its
> upper byte is the constant zero.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
> Fixes: c6ac8f0b4ca9 ("Input: ili210x - add ili251x firmware update support")

Applied, thank you.

-- 
Dmitry
