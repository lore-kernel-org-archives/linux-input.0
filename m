Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501045;
	b=HcgWUPu2gWFhFWfi1rPbsoKducRP3he9ATgaTvlxMffQeTAGdQ6bKMX81TV/+ks9ieAP
	 h8bNsS3N0FmAL4XSpegvAerE1Fzv8aDYGMOuR6J064KNoVck1qRcuVGVgqOmZSMLiA4/X
	 EKq6efodKiFOF41WNWFtmTvJCIMwf8faXkJrZLpcKmUgNShNBOyjqtG3u4G7vjhpOQoWa
	 gVGsYWqoC1eO4HzZ1S8Bxxau0pmciQb7t7kqFjlZtuC+ytB2TvHYoUp4rGAoYQIded3H4
	 KTyJ6oSeEM2xZpq8IYkswq/WbN7XSMas486xNxeZKyn959v3UTZRFv+jkTZBOXUnIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501045;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=huf4Cl3HCayocnWM57Gd5eXKGs6wclYB1XXjmue1BFw=;
	b=Ngs5SUUnDXglCpuLav2SPoqFqqq8fG0Vp51rxYfGzJiJrPsYIABDECU4LLghEPrre6+J
	 VaQi2Vol+sYGWhHWFso1cclWHmy7FPnK/FbRJCv4yRWdf7Rp8Y+Yo04JLDIVfzHRoVeuY
	 SCYecfKOaMZdqgNvP+NIlY7omgS+Sj/UvSgr7qiZCHcYrFpE4StD5+wLz31ss7HSkgBQX
	 a7P9zrygH/ngL8wrtvWdPp2iJGXRDZPuGyAGCyMh34f31kNSEp8zUglaK8RWY0LxmEAQX
	 yeiCoODNZihYHuBZZy9dG54kHB9+wurpxeufGtSM2blFiAT6zodnjpvesxJoH5VG/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Np2YbSRL;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDF8606A31F;
	Mon, 28 Dec 2026 23:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Np2YbSRL
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 434BA1320410;
	Tue, 29 Dec 2026 00:37:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798501042;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=huf4Cl3HCayocnWM57Gd5eXKGs6wclYB1XXjmue1BFw=;
	b=Np2YbSRLYjjI2rmMsiw6GGzWsQ2yrWq9iRNWVpiklwEboB7o9sm2nlzlz2iPc6ADNtloBz
	+l1nHqNqTYS4+CqJ8qflGWdgHHtGfbshe5w/CMx3XHmXvspyX20My8mM4E0HZM3TcT0u80
	Wq+z0LF1tsL59og7leD6JTZiP7deYHGKBfbGFYuHIP0lryLKASf1lfYp0veD5SLyHZ+RPR
	38kCfhZAAJhU/rmRhVXDqEZdo541xbzm9s4kFON/TFbaIBbhx/xdQgsY67tIVxBjyS4Hkr
	+5450p/Nhp2jxQnyVbWihBqPco5SAJt6T4+9dfmdlrq1uqy0VaS8UGPqg+34hA==
From: Nikolas Koesling <nikolas@koesling.info>
To: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
 Natalia Laskowska <nat@nekopon.pl>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject:
 Re: [PATCH v2] HID: pulsar: add ATK A9 Mini+ and Compx 8K dongle support
Date: Tue, 29 Dec 2026 00:37:21 +0100
Message-ID: <_xUyrDoJTvmYdOAu34Y8nw@koesling.info>
In-Reply-To: <P9fGwXQ--F-9@nekopon.pl>
References: <P9fGwXQ--F-9@nekopon.pl>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

Reviewed-by: Nikolas Koesling <nikolas@koesling.info>

Thanks,
Nikolas



