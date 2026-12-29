Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503724;
	b=I1eNAAulN4XI7YtmbNqMk78kny8MphKLAQWCMHIKqbPNQXZ7LHIWtXYkZaF4xOxTNLQd
	 h+rnqgjgz0jhaQll2tlRF7xO5NWtL9CDyLpCxB0d1afUJI9RRYyQ4ThiRch90L2WHkDj5
	 KuL88Zu2hyTsmuEfTuRO2rIVZyTFOQyARd1Lqivau3CqsFcf33+e1XOf1sQ0yu9ClGpoj
	 ZXBOGeYKjLr+YaTZogDlJ8rpJsEdxxy4VAtsdzM61fdGyp702KvkLLBvXoK577DMViXd9
	 Wr4kwR71pStqKp5s9I35k2/G8nlicrI2eFr/5j31kpg6yz5FF2JJPne12WNnmv8fVhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
	b=LbVaB8LDuDnfwDo6KqOSskRa793JhFiFyC64rP+24hUFFPD1o784FhQIfDZXpiz/R29l
	 HftcqpZWo17imToqpecfmHepmoROAoqnwvcHI0+FzvGiHne/uiN19OmJtmxHqHclzt8Ng
	 LiFkH7xS5ztXhqScRC3yoyEidKmQF9ovncovYla5/caLvBOqKAfmlbVaGFDpPUEWHNeod
	 cHMc5tEQRFd4xHRjzxh4FtxrQzNygEkk2KErPKfbBbgsgFmg17jiBw+hzBSSU18IuLLOr
	 /tK91nRsxlja+LIZV+75vMsxvdx0Z3a/ngajF1dtuC1alEZYCZW5MtAgXGNbKpTR6dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2c+DLP0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42282606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 00:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42282606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2c+DLP0
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a3b4dc59b2so667012241.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 16:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503723; cv=none;
        d=google.com; s=arc-20260327;
        b=R7nG2X94gtcZ4GrycWHINhDl1UXmWQqzmluJe4LlbI3/1MXSKC9RvpBiwUp9gPa/7B
         8+MM6OPhFndfYZxqVCd5ygBlpCarnAMWlOuao2G/5Cm4OqqTa/U+IKeXTuBkbKeDm+HX
         F2vTxN4U127ucm7TfNvbaWh4Em0hgxrS6jkrrnikdh7wx5/KNlv5Wv1jHY8RWP3PKb2I
         PI2x+C6Nb79VP4bm7uWcGcmRCkpsrWA2L6O+2CUAS91YjSD3kwT+GZDTVLO+TF6zAQTJ
         rRwwc3JehEQkL+XkRMrVprT4837lXGrp0PhHOLZtKfxhPEE1LZ6aR2DbsnYwVW+n/cC4
         CrLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        fh=YbMnRpdGC/suFsHs4fbA1qGic0xdXisifGt3vGxc6hs=;
        b=sAGEJoqojx/nEH8RoKl4Yec35jfW8jFVFLbdP5VBKA924e1tRsIRRphmmaXTqzldGB
         VU8Twz2f0p7XxnJQiFTsewEh17Zy0P8WMK2jqQEHk4pgLbkWmphjfGc9l/g+8qnI1N1M
         VNcKT9XKxDfAsGzhsvk84mdG386mavm6hhVen41woHt+MKMyGvDXgq7w8FaAxrqGAs38
         2dBTv+M1m028ewEv1jmYN/KqjkCRItbbkNDcAhRwYaC0q+kYbHp7aQCC6DqAdXC9JYTH
         tSLJ4MJx6izvo57ruh8KGdUxuhcdXQSWzAJ2vrkxLYCcl9NzGeIf2FGjjjG1xx03OtYi
         VwAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503723; x=1799108523; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        b=Q2c+DLP0iGZ8BdxFPC4uFsMj5nsiAMFhxqbSBNMJNffG2h6SkbKUbboE5f1XGJ2Acj
         Bjk+p4Yhnhy+g8gYe58sZbOCLwTTCULFTZw+IN6y6A3mjP5P94KBlrO2zokpZ01fIk3S
         U6SV1GVcsXdGZOjAQRExYbVGZCNdP4U+qhc5n0vRUKzm3OTYfwZykm1fVCaSjVsXq+s/
         UEkTxtDwdUVGFFYEdJfwwZRVrRHR7hd7VgoP0kgACOL3nYaLhpntCIdz+todUMzCSa+a
         l+e7z38ORPQuhBVkuQPmZWQXnshiTKlAQy9YOKSbZIz1AOjEWmIsDTG4507EozMnIQeR
         grVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503723; x=1799108523;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        b=0+yDXlyvqOnHzP08M/kY1wx/WbvJATCBiJf4Tt5XFWL4ReNRzVzYvJm/Z4KsGXXzlA
         A7WFLi+lLQIBKoY4HUkz5t/A8mzbf6BqXjHpSA8VCOrFuIekEdc3nMN4/Fdi/LokKfye
         z3pPmbYgh0xVGXDb22V8ra/7xQkLCmyylaCKC4ifZWjRxndccOi5XzHhzRrHp0vokH2P
         bTzTw3YtAPMV64q/4jwmYuq5xNJ8oTERv41gIL1EA4267UAczbgTVIB5DPZPq26U64E4
         n0LbCMu/LXTYpauTkeYKYVWTYjeKwQcgO2Uu6d04RVM174sMnz3O2eol6jYwvflxbXLU
         GgbA==
X-Forwarded-Encrypted: i=1; AL+hErG/VT2y7kFojvYJD31lJfBHekgFDSpMBkUjIN04Rx5di3YcN2pUWUnsS8ZvNGoEVai8i2v14n/qV9dPaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6TDiGMBTaH6eu7pSc9cbT8PEo7wB0QbUIynCA3g0/QGRfL/Yi
	4XFkKjnIkQM8SYofuTQJGSrkj4QFJjPiL4krJtn7lZ/LLvlZ7cnZvfsylCocsVFBmaz+lTc4Grf
	vpSw2XsLCOfPj8nLXSeF2ZVxKHw+GqHs=
X-Gm-Gg: AZFdTZejIMOqIYU190dg/2V2HQMEInJD4nSKSSYFv8gJKcBX8FKhNPXr6RPG4MRx4Hb
	alycyBxhupJwSuq+bcn221kpmaPT5mSVdwwOb8SqS1b4a5SsHWOT6+LT9E+GF4vCdKLWxySANC6
	ElvZKi0vb1QPQZTLXhrlL4oj93e6caVdqQKiHcJ7T07xDhdjMs744h0D0hX/b8mxLkivnCyRYah
	bzj/vkR4z+a8aW4Od8cEF165K/K3QivqMJ+YZAh7ZwL69cyZbcR+Z4kvLsU+uSSEcxsYCRy2jy9
	UDLAJF8hBnwkRAKGgWd8XrJuSMADy8EOwRBwpgAGAtgY7OmPupuWuryGfzSsdfLllgD3LLVpSCU
	na3wp6gJqT7nydG0WMfkBjnJtu/wCUF6g6D1veDQd+mootD1Zr4xenMftML4bbLzW+XsyrPtBnx
	2rn/WDDYVQCaNWi+1U/Xnrx2X38x0G4PEYuh3g
X-Received: by 2002:a67:f0c6:0:b0:7df:9b79:60ce with SMTP id
 ada2fe7eead31-7df9b796bb1mr816268137.2.1798503722988; Mon, 28 Dec 2026
 16:22:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:02 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:36 -0500
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 15:15:32 -0500
In-Reply-To: <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-2-mauriziocasciano7@gmail.com> <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:02 -0500
X-Gm-Features: Aa3M54o9lMAn-5ZInC45k8KSVZbbZc8CYW6WzxvHlfFrgZssbZaBWkvBJZtoR1s
Message-ID: <CAO7O_xgowdyS2CNBkE6qqa+qULReF6-YzOzWjz9z__fDrNNmVg@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate
 optional GPIO IRQ clients
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> Likewise X86_ANDROID_TABLETS should always be 'm' and with that
> combination the problem this tries to fix simply does not exist.

Thanks for explaining. I'll drop this patch and look at the Kconfig
changes separately.

Best regards,
Maurizio
